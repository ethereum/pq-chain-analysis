---
id: multiownerlightaccount-d27a324a-signed-shortcut-lost
format: 2
title: Multi-owner LightAccount loses user operations if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign as a contract; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd27a324a6b07736b694c7ce756514c7842387317'
  name: MultiOwnerLightAccount
  code: verified
  code_url: https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code
  proxy_of: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly, or add another owner with updateOwners, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xd27a324a6b07736b694c7ce756514c7842387317'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - what
- id: ep
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the EntryPoint the wallet trusts is v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd27a324a6b07736b694c7ce756514c7842387317'
  - 0
  is: '4'
  says: the EntryPoint has run four user operations of this wallet
  for:
  - evidence-3
- id: owners
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  data: '0xaffe39c1'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000339b057121a01ce8856cdd78a062b4aafa6816d8'
  says: owners() returns one owner, 0x339b057121a01ce8856cdd78a062b4aafa6816d8
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: owner-code
  code: '0x339b057121a01ce8856cdd78a062b4aafa6816d8'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x339b057121a01ce8856cdd78a062b4aafa6816d8'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: validate
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 139
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte, which selects ECDSA (type EOA) or ERC-1271 from a named owner (type
    CONTRACT_WITH_ADDR)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 163
  - 164
  has: address recovered = digest.recover(signature);
  says: the EOA branch recovers by ECDSA and needs the recovered address in the owner set
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 178
  - 179
  has: SignatureChecker.isValidERC1271SignatureNow(contractOwner, digest, signature)
  says: the contract branch asks the named owner through ERC-1271
  for:
  - evidence-1
  - what
- id: gate
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 114
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself, or a direct call from an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isfromowner
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 221
  has: return _getStorage().owners.contains(msg.sender.toSetValue());
  says: a direct call needs only an owner's address as caller
  for:
  - action
  - evidence-2
  - what
- id: update-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 79
  - 85
  has: function updateOwners(address[] memory ownersToAdd, address[] memory ownersToRemove)
  says: updateOwners adds or removes owners, under the same gate as execute
  for:
  - action
  - evidence-2
- id: upg-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade uses the same gate as execute
  for:
  - evidence-2
- id: exec-owner
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x339b057121a01ce8856cdd78a062b4aafa6816d8'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x339b057121a01ce8856cdd78a062b4aafa6816d8'
  is: 0x
  says: the owner can add another owner directly with updateOwners
  for:
  - action
- id: init
  call: '0xd27a324a6b07736b694c7ce756514c7842387317'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the wallet is initialized; nobody can set new owners through initialize
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd27a324a6b07736b694c7ce756514c7842387317'
  is: '10771870168101'
  says: the wallet holds about 0.00001 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d27a324a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner''s ECDSA
    signature, but the owner (0x339b...16d8, no code, nonce 0) can still call execute and updateOwners directly
    (eth_call from the owner returns 0x), so it is signed-shortcut-lost (PQ-19): moved, following the confirmed
    card lightaccount-8cb02411. Four user operations ran; about 0.00001 ETH. INFORMATIONAL. Refuter agreed; no correction
    by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature, but the owner (0x339b...16d8, no code, nonce 0) can still call execute and updateOwners ..."
  claims: "3095838433d9868e9aeab6cc20e06731264acd409d52d81a29846f63b8d1f1fb"
related: []
---

## What happens

This wallet runs user operations signed by its one owner, a plain address, by ECDSA or as a named contract owner. If that owner's account takes real code that cannot sign as a contract, operations fail; an EIP-7702 delegation still works. The owner can still call execute directly, with no signature.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs either ECDSA or ERC-1271 from a listed owner.
- [execute and updateOwners](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) accept a direct call from an owner, with no signature; an owner can also upgrade the wallet.
- The [wallet](https://etherscan.io/address/0xd27a324a6b07736b694c7ce756514c7842387317) has one owner, holds almost no ETH, and the EntryPoint has run four of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9e (EntryPoint v0.7), initialized with one owner 0x339b0571, which has no code and nonce 0. _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and checks the recovered address is in the owner set (line 163); type CONTRACT_WITH_ADDR asks a named owner through ERC-1271 (line 178); other types revert. execute, executeBatch, withdrawDepositTo, updateOwners and the upgrade path are gated by _onlyAuthorized (BaseLightAccount.sol line 112), which accepts the EntryPoint, the account itself, or a direct call from an owner (_isFromOwner, line 221), with no signature. So an owner whose account takes real code loses only the ECDSA user-operation path; its direct calls keep every act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A wallet locked by a stored key (the row's old root issue): an owner keeps every act by direct call, and updateOwners can add another owner, so this is a lost signed shortcut, as for the confirmed LightAccount precedent.
- Ruled out: An unused copy: the EntryPoint nonce for this wallet (key 0) is 4, and owners() returns a non-zero owner; initialize reverts as already initialized.
- Ruled out: A break with nobody migrating: the recovery gets no fixed gas; it uses OpenZeppelin ECDSA.recover.
- Ruled out: A team name: the verified source has no @author or copyright line naming the team, so project is left empty.
- Ruled out: Other copies: the dossier lists none; this row is filed as its own wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
