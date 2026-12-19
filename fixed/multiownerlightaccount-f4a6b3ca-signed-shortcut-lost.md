---
id: multiownerlightaccount-f4a6b3ca-signed-shortcut-lost
format: 2
title: Multi-owner LightAccount owner loses signed operations once it has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign via ERC-1271; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  name: MultiOwnerLightAccount
  label: 'created by Alchemy: Multi Owner Light Account Factory V2'
  code: verified
  code_url: https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code
  proxy_of: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  copies: 11
  family: 2a99983711abb55fda9cf8234a0635f6
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call execute directly, or replace the owner with updateOwners, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - notes
- id: owners
  call: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff31072ec7269b4482b0a7f90c44abe3365a3373'
  says: owners() returns one owner, 0xff31072ec7269b4482b0a7f90c44abe3365a3373
  data: '0xaffe39c1'
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xff31072ec7269b4482b0a7f90c44abe3365a3373'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xff31072ec7269b4482b0a7f90c44abe3365a3373'
  is: 0
  says: the owner has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  - 0
  is: '2'
  says: the EntryPoint has run two user operations of this wallet
  for:
  - evidence-3
  - what
- id: tx
  tx: '0xbdf22f526b94a3f7163dbee68f519083de0c069c023fb46c5e9f0c8ce551135d'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundled user operation of this wallet succeeded
  for:
  - evidence-3
- id: sigtype
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 142
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation's first byte selects the signature type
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
  says: the EOA type recovers by ECDSA and accepts an address in the owner set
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
  says: the contract type asks a named owner through ERC-1271
  for:
  - evidence-1
  - what
- id: auth-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 112
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself, or an owner as caller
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
  - justification
  - what
- id: update-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 79
  - 84
  has: _updateOwners(ownersToAdd, ownersToRemove);
  says: updateOwners, gated like execute, adds and removes owners
  for:
  - action
  - evidence-2
- id: exec-owner
  call: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xff31072ec7269b4482b0a7f90c44abe3365a3373'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: exec-other
  call: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4a6b3ca4166bdf38795b8c7a544443180de23fa'
  is: '12833576339086'
  says: the wallet holds about 0.0000128 ETH
  for:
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
- who: r-f4a6b3ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiOwnerLightAccount proxy (verified): owner-signed operations are checked by ECDSA (or ERC-1271
    for a contract owner); the owner can call execute directly and updateOwners to add an owner and remove itself
    (both succeed from the owner, revert from others), so it is signed-shortcut-lost (PQ-19), first in patterns.md
    order, as the filed LightAccount cards: moved. Owner has no code; two user operations ran. INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy (verified): owner-signed operations are checked by ECDSA (or ERC-1271 for a contract owner); the owner can call execute directly and updateOwners to add an owner and re..."
  claims: "6927ca3adc879892cc60fb042bbf10143222f026eebb3fb7c20978c8555bcc01"
related: []
---

## What happens

This Alchemy multi-owner LightAccount wallet runs user operations signed by its one owner, a plain address, by ECDSA or ERC-1271. If the owner's account takes real code that cannot sign by ERC-1271, they fail; an EIP-7702 delegation keeps working, and the owner can still call the wallet directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) reads a type byte and needs ECDSA or ERC-1271 from a stored owner.
- [execute](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) and updateOwners accept a direct call from an owner, with no signature.
- The wallet ran a [user operation](https://etherscan.io/tx/0xbdf22f526b94a3f7163dbee68f519083de0c069c023fb46c5e9f0c8ce551135d) in September 2026; the EntryPoint has run two.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (EntryPoint v0.7), initialized with one owner 0xff31072ec7269b4482b0a7f90c44abe3365a3373 (no code, nonce 0; it signs user operations). _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA (line 163) and checks the owner set (line 164); type CONTRACT_WITH_ADDR asks a named owner through ERC-1271 (lines 173-179). isValidSignature uses the same branches (lines 186-206). execute, executeBatch, updateOwners and the upgrade (BaseLightAccount.sol lines 41-76, 111-114, 134; MultiOwnerLightAccount.sol lines 79-85) accept the EntryPoint, the account itself, or a direct call from an owner (line 221), with no signature. So an owner that takes real code loses only the ECDSA path; it keeps direct calls and the ERC-1271 type if its code implements it.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): updateOwners (lines 79-85) replaces owners by the owner's direct call or a signed user operation, and the owner itself can call execute and upgrade directly, so neither an upgrade nor a rotation is needed to keep control: a lost signed shortcut, as on the filed LightAccount cards.
- Ruled out: rotate-signer-before-migrating: a live key can set another owner (updateOwners), but the owner keeps every act by direct call, which the choosing rules place first (signed shortcut lost).
- Ruled out: a break with nobody migrating: recovery uses OpenZeppelin ECDSA through a plain staticcall with all gas; the dossier lists no replay for this family.
- Ruled out: an unset or re-settable owner: owners() returns one non-zero owner, and initialize reverts InvalidInitialization.
- Ruled out: an unused address: the EntryPoint nonce for this wallet (key 0) is 2 and a user operation succeeded at block 26,001,383.
- Ruled out: other copies: the dossier says 11 addresses run this code but lists none; its family value table names this address the richest (about 0.02 USD), so no copy that holds more was found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
