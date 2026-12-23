---
id: multiownerlightaccount-8929e4f1-signed-shortcut-lost
format: 2
title: Wallet owner loses user operations if its account takes real code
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
  address: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  name: MultiOwnerLightAccount
  code: verified
  code_url: https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code
  proxy_of: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or add an owner that can sign with updateOwners, before the owner's account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - what
- id: ep
  call: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation of this wallet
  for:
  - evidence-3
- id: owners
  call: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  fn: owners()(address[])
  is:
  - '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  says: the wallet has one owner
  for:
  - admin
  - justification
  - what
  - whose
- id: owner-code
  code: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: recover
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 133
  - 155
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: 'a user operation reads a type byte: ECDSA (EOA) or ERC-1271 with the owner named (CONTRACT_WITH_ADDR);
    any other type reverts'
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
  says: the EOA branch needs ECDSA to recover an address in the owner set
  for:
  - evidence-1
  - what
- id: recover-1271
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 173
  - 180
  has: SignatureChecker.isValidERC1271SignatureNow(contractOwner, digest, signature)
  says: the contract branch asks a named owner through ERC-1271
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 115
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: gated functions accept the EntryPoint, the account itself, or a direct call from an owner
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
  says: a direct call needs only an owner as caller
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
  says: updateOwners, gated by onlyAuthorized, adds and removes owners
  for:
  - action
  - evidence-2
- id: upg-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade needs the EntryPoint, the account or an owner as caller
  for:
  - admin
- id: exec-owner
  call: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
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
- who: r-8929e4f1, the row's refuter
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
    signature, but the owner (no code, nonce 0) can still call execute, updateOwners and the upgrade directly, so
    it is signed-shortcut-lost (PQ-19), not rotate-signer: moved, following the confirmed card lightaccount-8cb02411.
    No ETH, no EntryPoint deposit; one user operation ran. INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature, but the owner (no code, nonce 0) can still call execute, updateOwners and the upgrade di..."
  claims: "b3efe62e40528ba91542036a248b70a2d6e62bd9b33bd3516b9f28234108a36f"
related: []
---

## What happens

This MultiOwnerLightAccount wallet runs user operations its one owner, a plain address, signs by ECDSA or as a contract. If the owner's account takes real code that cannot sign as a contract, they fail; a 7702 delegation still works. The owner can still call the wallet directly.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs ECDSA or ERC-1271 from an owner.
- [execute](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) and updateOwners accept a direct call from an owner, with no signature.
- The [wallet](https://etherscan.io/address/0x8929e4f1b9cadcd4c0c41b94ab283cae9875ec6f) holds no ETH, and the EntryPoint has run one of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (EntryPoint v0.7). _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA (0) recovers by ECDSA and checks the recovered address is in the owner set (line 163-164); type CONTRACT_WITH_ADDR (2) asks a named owner through ERC-1271 (lines 173-180). isValidSignature uses the same two types (lines 186-206). execute, executeBatch, withdrawDepositTo, updateOwners and the UUPS upgrade are gated by _onlyAuthorized (BaseLightAccount.sol lines 111-115), which accepts the EntryPoint, the account itself, or any owner calling directly (_isFromOwner, line 221). The owner set at the block is one address, 0xd88469672d4a6a39ef3f53568520c2e34aa185d2, with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet locked by its stored key (rotate-signer-before-migrating): every act the signature authorises is also open to the owner by a direct call, and updateOwners can add or replace owners, so only the signed shortcut is lost.
- Ruled out: an ERC-1271 route: there is one (type 2, owner named in the signature), but it answers only if the owner's new code implements isValidSignature; the action relies on the direct call.
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA through staticcall with all gas, no fixed amount.
- Ruled out: an unset or open owner set: owners() returns one non-zero address, and another caller's execute reverts.
- Ruled out: an unused copy: the EntryPoint's nonce for this wallet (key 0) is 1, so it has run a user operation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
