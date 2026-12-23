---
id: multiownerlightaccount-8e0672ea-signed-shortcut-lost
format: 2
title: Wallet owner loses signed user operations if its account takes real code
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
  address: '0x8e0672ea737f8a343d771180383c9e2514684469'
  name: MultiOwnerLightAccount
  code: verified
  code_url: https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code
  proxy_of: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute or updateOwners directly, or give the new code ERC-1271 support, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x8e0672ea737f8a343d771180383c9e2514684469'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - notes
- id: other-impl
  storage: '0x47d410faf718aba47aa39f36640045528b583305'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: another proxy runs the same implementation
  for:
  - notes
- id: impl-owners
  call: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  fn: owners()(address[])
  is: []
  says: the implementation itself has no owners
  for:
  - notes
- id: owners
  call: '0x8e0672ea737f8a343d771180383c9e2514684469'
  fn: owners()(address[])
  is:
  - '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  says: the wallet has one owner
  for:
  - admin
  - what
  - whose
- id: owner-code
  code: '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  is: empty
  says: the owner is a plain address
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x8e0672ea737f8a343d771180383c9e2514684469'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation of this wallet
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e0672ea737f8a343d771180383c9e2514684469'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: init
  call: '0x8e0672ea737f8a343d771180383c9e2514684469'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: initialize cannot set other owners
  for:
  - notes
- id: validate
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 133
  - 155
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte that selects ECDSA (EOA) or ERC-1271 against a named owner (CONTRACT_WITH_ADDR)
  for:
  - evidence-1
  - justification
  - what
- id: recover-eoa
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 162
  - 165
  has: address recovered = digest.recover(signature);
  says: the EOA branch needs ECDSA to recover a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: contract-sig
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 173
  - 180
  has: return SignatureChecker.isValidERC1271SignatureNow(contractOwner, digest, signature)
  says: the contract branch asks a stored owner through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: onlyauth
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 115
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself, or a direct call from an owner
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: isfromowner
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 221
  has: return _getStorage().owners.contains(msg.sender.toSetValue());
  says: a direct call needs only a stored owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 79
  - 85
  has: function updateOwners(address[] memory ownersToAdd, address[] memory ownersToRemove)
  says: updateOwners replaces owners, gated by onlyAuthorized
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
  - admin
- id: exec-owner
  call: '0x8e0672ea737f8a343d771180383c9e2514684469'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x8e0672ea737f8a343d771180383c9e2514684469'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0x8e0672ea737f8a343d771180383c9e2514684469'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  from: '0x1c5f0a25ab1e490cb2e740fa9d3938e0253b76bd'
  is: 0x
  says: the owner can replace itself with updateOwners by a direct call
  for:
  - action
  - evidence-2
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
- who: r-8e0672ea, the row's refuter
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
    signature (or ERC-1271 from a contract owner), but the owner can still call execute, updateOwners and upgradeToAndCall
    directly (direct calls succeed at the block, others revert), so it is signed-shortcut-lost (PQ-19), not rotate-signer:
    moved, following the confirmed card lightaccount-8cb02411 (older reader-39 rows that removed LightAccounts on
    the ERC-1271 path disagree; this follows the confirmed card). Owner has no code; wallet holds no ETH. INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature (or ERC-1271 from a contract owner), but the owner can still call execute, updateOwners a..."
  claims: "3a2a1f858e6d41113decef23b42e7c7429ab22a4a7f34f8adf995c0541286688"
related: []
---

## What happens

This multi-owner smart wallet has one owner, a plain address, and runs user operations it signs by ECDSA or as a contract. If that owner's account takes real code that cannot sign as a contract, its operations fail; it can still call the wallet directly. The wallet holds no ETH at the block.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs ECDSA or ERC-1271 from a stored owner.
- [execute and updateOwners](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) accept a direct call from an owner, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9e (EntryPoint v0.7), initialized (initialize reverts InvalidInitialization). owners() returns one address, 0x1c5f0a25, which has no code and nonce 0. _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and checks the owner set (line 163); type CONTRACT_WITH_ADDR asks a named owner through ERC-1271 (lines 173-180); other types revert. _isValidSignature (lines 186-206) for ERC-1271 callers works the same way. execute, executeBatch, updateOwners and the upgrade path are gated by _onlyAuthorized (BaseLightAccount.sol lines 111-115, 134), which accepts the EntryPoint, the account itself, or any stored owner calling directly (_isFromOwner, line 221). An eth_call of execute from the owner returns, and from another address reverts NotAuthorized; updateOwners from the owner returns. The EntryPoint nonce of this wallet (key 0) is 1: one user operation ran.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet locked by its stored key (rotate-signer-before-migrating, the row's old root issue): the owner keeps every act by direct call (execute, executeBatch, updateOwners, the upgrade), so only the signed user-operation shortcut is lost.
- Ruled out: an ERC-1271 route that covers it: there is one (type CONTRACT_WITH_ADDR), but it answers only if the owner's new code implements isValidSignature, so the action relies on the direct call.
- Ruled out: a break with nobody migrating: the recovery is ECDSA.recover with all gas forwarded; no fixed gas amount.
- Ruled out: an unset owner or unused address: owners() is non-empty, initialize reverts, and the EntryPoint nonce of this wallet (key 0) is 1.
- Ruled out: the implementation 0xd2c27f9e as the card's subject: its owners() is empty; this proxy is its own initialized wallet. Another proxy of the same implementation, 0x47d410fa (implementation slot 0xd2c27f9e), is a separate wallet with its own owner and its own row; the dossier lists no other copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
