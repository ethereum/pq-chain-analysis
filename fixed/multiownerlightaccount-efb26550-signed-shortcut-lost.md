---
id: multiownerlightaccount-efb26550-signed-shortcut-lost
format: 2
title: Multi-owner LightAccount owner loses user operations if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign by ERC-1271; a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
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
action: Call execute directly, add another owner with updateOwners, or upgrade, before the owner's account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - what
- id: ep
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the EntryPoint the wallet trusts is v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation of this wallet
  for:
  - evidence-3
- id: owners
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  fn: owners()(address[])
  is:
  - '0x5f8cb9b678388131971316f9f6d065ca72501e9f'
  says: the wallet has one owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x5f8cb9b678388131971316f9f6d065ca72501e9f'
  is: empty
  says: the owner is a plain address
  for:
  - what
- id: owner-nonce
  nonce: '0x5f8cb9b678388131971316f9f6d065ca72501e9f'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: typebyte
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation's type byte selects ECDSA against the owner set or ERC-1271 against a named owner; other
    types revert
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
  says: the EOA branch needs ECDSA to recover an address in the owner set
  for:
  - evidence-1
  - justification
  - what
- id: authz
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 114
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself, or a direct call from an owner, with no signature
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
  says: updateOwners adds or removes owners, behind onlyAuthorized
  for:
  - action
  - evidence-2
- id: upg-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade has the same gate as execute
  for:
  - action
  - what
- id: exec-owner
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f8cb9b678388131971316f9f6d065ca72501e9f'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f8cb9b678388131971316f9f6d065ca72501e9f'
  is: 0x
  says: the owner can add another owner with updateOwners directly
  for:
  - action
  - what
- id: init
  call: '0xefb2655034dc4f928b5acd190537ddd1dde5acca'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set other owners
  for:
  - notes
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
- who: r-efb26550, the row's refuter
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
    signature, but the owner can still call execute, updateOwners and the upgrade directly (owner calls succeed
    at the block), so it is signed-shortcut-lost (PQ-19), not rotate-signer: moved, following the confirmed card
    lightaccount-8cb02411. Owner has no code, nonce 0; wallet holds no ETH. The refuter noted the wallet''s own
    isValidSignature also uses the owner''s ECDSA path, a gap the direct call covers. INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature, but the owner can still call execute, updateOwners and the upgrade directly (owner calls..."
  claims: "e5b92c512313ebdf6a9fc017154ab0af7b6d282c3d0865e899c0f141713f6a5a"
related: []
---

## What happens

This MultiOwnerLightAccount wallet runs user operations its one owner, a plain address, signs by ECDSA or ERC-1271. If the owner's account takes real code that cannot answer ERC-1271, they fail; a 7702 delegation still works. The owner can still call execute or updateOwners directly, unsigned.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs ECDSA or ERC-1271 from a stored owner.
- [execute and updateOwners](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) accept a direct call from an owner, with no signature.
- The [wallet](https://etherscan.io/address/0xefb2655034dc4f928b5acd190537ddd1dde5acca) holds no ETH, and the EntryPoint has run one of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (EntryPoint v0.7), initialized (initialize reverts InvalidInitialization), with one owner, 0x5f8cb9b678388131971316f9f6d065ca72501e9f, no code and nonce 0. _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and requires the recovered address in the owner set (lines 162-165); type CONTRACT_WITH_ADDR asks the named owner through ERC-1271 (lines 173-180); other types revert. execute, executeBatch, withdrawDepositTo, updateOwners and _authorizeUpgrade are gated by _onlyAuthorized (BaseLightAccount.sol lines 111-115), which accepts the EntryPoint, the account itself, or any owner calling directly (_isFromOwner, line 221), with no signature. updateOwners (lines 79-85) adds or removes owners. The recovery uses OpenZeppelin ECDSA (ecrecover with all gas), so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet locked by a stored key (rotate-signer-before-migrating): the owner keeps every act by direct call (execute, updateOwners, the upgrade), so only the signed user-operation path is lost; the row's old root issue does not fit.
- Ruled out: an ERC-1271 route: there is one (type CONTRACT_WITH_ADDR, lines 148-152), but it works only if the owner's new code implements isValidSignature; the action relies on the direct call instead.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas (OpenZeppelin ECDSA).
- Ruled out: an unset or unused wallet: owners() returns one non-zero address, initialize reverts, and the EntryPoint's nonce for this wallet (key 0) is 1.
- Ruled out: other copies of this implementation: the dossier lists none, and this row is this proxy's own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
