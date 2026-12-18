---
id: multiownerlightaccount-98a83f2a-signed-shortcut-lost
format: 2
title: Multi-owner LightAccount owner loses user operations if it takes real code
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
  address: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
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
action: Use execute directly, or add another owner with updateOwners, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - notes
- id: owners
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  fn: owners()(address[])
  is:
  - '0x6c04e066679775938288773bbab2567296fd949e'
  says: the wallet has one owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x6c04e066679775938288773bbab2567296fd949e'
  is: empty
  says: the owner is a plain address
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x6c04e066679775938288773bbab2567296fd949e'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: ep
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - notes
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation of this wallet
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: sigtype
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation's type byte selects ECDSA against the owner set or ERC-1271 from a named owner; any other
    type reverts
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
  says: the EOA branch accepts the signature only if ECDSA recovers an owner
  for:
  - evidence-1
  - justification
  - what
- id: authz
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 112
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself or a direct call from an owner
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
  says: updateOwners adds and removes owners, gated by onlyAuthorized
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
  - evidence-2
- id: exec-owner
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6c04e066679775938288773bbab2567296fd949e'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6c04e066679775938288773bbab2567296fd949e'
  is: 0x
  says: the owner can add another owner directly with updateOwners
  for:
  - action
  - evidence-2
  - what
- id: init
  call: '0x98a83f2a1145841e4f95a0127b8ec1a79746f856'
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
- who: r-98a83f2a, the row's refuter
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
  claims: "11fa8693dc5ff9b862b7bcd63568e2df5cd5af3ae8a48b7a8f92994e99128304"
related: []
---

## What happens

This MultiOwnerLightAccount wallet runs user operations signed by an owner, by ECDSA or as a contract; its one owner is a plain address. If that owner's account takes real code that cannot sign as a contract, its operations fail; it can still call execute or updateOwners directly, no signature.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) reads a type byte and needs ECDSA or ERC-1271 from an owner.
- [execute and updateOwners](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) accept a direct call from an owner, with no signature; so does the upgrade path.
- The [wallet](https://etherscan.io/address/0x98a83f2a1145841e4f95a0127b8ec1a79746f856) holds no ETH at the block, and the EntryPoint has run one of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (EntryPoint v0.7), initialized with one owner, 0x6c04e066679775938288773bbab2567296fd949e, which has no code and nonce 0. _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and checks the owner set (lines 162-165); type CONTRACT_WITH_ADDR asks a named owner through ERC-1271 (lines 173-180). execute, executeBatch, withdrawDepositTo, updateOwners and the upgrade path are gated by onlyAuthorized (BaseLightAccount.sol lines 111-115, 134), which accepts the EntryPoint, the account itself or a direct call from any owner (_isFromOwner, line 221), with no signature. The signed path is open at the block: owners() is set, initialize reverts, the EntryPoint nonce is 1; no pause, window or cap guards it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key the wallet refuses until replaced (the row's old root issue): an owner keeps every act by direct call (execute, updateOwners, upgrade), so only the signed shortcut is lost, as on the confirmed LightAccount card for the single-owner code.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas; no fixed gas amount.
- Ruled out: an unset or replaceable-by-anyone owner set: owners() returns one non-zero address and initialize reverts with InvalidInitialization; a call to execute from another address reverts NotAuthorized.
- Ruled out: an unused address: the EntryPoint nonce for key 0 is 1, so it has run a user operation; the dossier lists no copies of this proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
