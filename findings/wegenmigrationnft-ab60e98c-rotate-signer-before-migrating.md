---
id: wegenmigrationnft-ab60e98c-rotate-signer-before-migrating
format: 2
title: Wegen migration NFT claims stop if the migration signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the migration signer's account takes real code; the owner Safe can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  name: WegenMigrationNFT
  code: verified
  code_url: https://etherscan.io/address/0x704d20264bd60e86cefc6b9973c1c96f505939a8#code
  proxy_of: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9a1624365327bc41be80ffac25ee272637ca7362'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new migration signer with setMigrationSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  is: contract
  bytes: 170
  says: the proxy holds 170 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8'
  says: the proxy's EIP-1967 slot names 0x704d20264bd60e86cefc6b9973c1c96f505939a8 as its implementation
  for:
  - evidence-1
- id: impl-code
  code: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  is: contract
  bytes: 12437
  says: the implementation holds 12,437 bytes of contract code at the block
  for:
  - evidence-1
- id: claim-fn
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: src/WegenMigrationNFT.sol
  line: 104
  has: function claimMigration(
  says: claimMigration is the claim entry point
  for:
  - what
- id: recover
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: src/WegenMigrationNFT.sol
  line: 116
  has: address signer = digest.recover(signature);
  says: claimMigration recovers the claim signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: src/WegenMigrationNFT.sol
  line: 117
  has: if (signer != migrationSigner) revert InvalidSigner();
  says: the recovered address must equal the stored migration signer or the claim reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-var
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: src/WegenMigrationNFT.sol
  line: 43
  has: address public migrationSigner;
  says: the migration signer is a stored state variable
  for:
  - notes
- id: signer
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: migrationSigner()(address)
  is: '0x43C2E385792D8c1C30E201132A9a910ABae59521'
  says: the stored migration signer at the block is 0x43C2E385792D8c1C30E201132A9a910ABae59521
  for:
  - evidence-1
  - evidence-3
  - what
- id: slot0
  storage: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  slot: '0x0'
  is: '0x00000000000000000000000043c2e385792d8c1c30e201132a9a910abae59521'
  says: slot 0 holds the migration signer that the claim compares with
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: ECDSA calls ecrecover and returns InvalidSignature when it yields address(0)
  for:
  - action
  - justification
  - what
- id: ecdsa-revert
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 273
  - 277
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns address(0)
  for:
  - justification
  - what
- id: setter
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: src/WegenMigrationNFT.sol
  lines:
  - 152
  - 154
  has: function setMigrationSigner(address signer) external onlyOwner { migrationSigner = signer; }
  says: setMigrationSigner is owner-only and writes the stored migration signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 81
  - 85
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }
  says: onlyOwner reverts OwnableUnauthorizedAccount for any caller other than the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: owner()(address)
  is: '0x9a1624365327bc41bE80ffAc25eE272637Ca7362'
  says: the owner at the block is 0x9a1624365327bc41bE80ffAc25eE272637Ca7362
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9a1624365327bc41be80ffac25ee272637ca7362'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
  - justification
- id: version
  call: '0x9a1624365327bc41be80ffac25ee272637ca7362'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers VERSION 1.4.1
  for:
  - evidence-2
- id: owner-code
  code: '0x9a1624365327bc41be80ffac25ee272637ca7362'
  is: contract
  bytes: 171
  says: the owner holds contract code at the block
  for:
  - evidence-2
- id: setter-reverts
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: setMigrationSigner(address)
  args:
  - '0x43C2E385792D8c1C30E201132A9a910ABae59521'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setMigrationSigner reverts OwnableUnauthorizedAccount for a non-owner caller
  for:
  - action
  - evidence-2
- id: setter-ok
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  data: '0xbfc58e1b00000000000000000000000043c2e385792d8c1c30e201132a9a910abae59521'
  from: '0x9a1624365327bc41bE80ffAc25eE272637Ca7362'
  reverts: false
  says: the owner's setMigrationSigner call passes with no revert
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - evidence-2
- id: supply
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: totalSupply()(uint256)
  is: 18
  says: 18 tokens are minted at the block
  for:
  - evidence-2
- id: max
  call: '0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6'
  fn: maxSupply()(uint256)
  is: 100
  says: the supply cap is 100, so claims can still be made
  for:
  - evidence-2
- id: signer-code
  code: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  is: empty
  says: the migration signer's account holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  is: 0
  says: the migration signer has never sent a transaction (nonce 0)
  for:
  - notes
- id: no-1271
  selector: '0x704d20264bd60e86cefc6b9973c1c96f505939a8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: other-impl
  storage: '0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8'
  says: the second proxy 0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0 runs the same implementation
  for:
  - notes
- id: other-supply
  call: '0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0'
  fn: totalSupply()(uint256)
  is: 0
  says: the second proxy has no tokens minted at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab60e98c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6 runs WegenMigrationNFT
    0x704d2026; claimMigration recovers the signer with ECDSA and compares it with migrationSigner (WegenMigrationNFT.sol
    116-117), reverting when it differs. setMigrationSigner is onlyOwner; the owner is a Safe 1.4.1 with threshold
    3 of 5 (0x9a1624365327bc41bE80ffAc25eE272637Ca7362) and can call it. 18 of 100 tokens are minted and claims
    are not paused; the proxy holds no ETH at the block. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMigration recovers with ECDSA and compares to stored migrationSigner (lines 116-117); setMigrationSigner is onlyOwner, owner is a Safe 1.4.1 threshold 3; signer codeless, claims open."
  claims: "c3f0046ff87d63ee2fb68f9335ca324a99867e3adab09eac56ea5b3cc55b6087"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMigration recovers with ECDSA and compares to stored migrationSigner (lines 116-117); setMigrationSigner is onlyOwner, owner is a Safe 1.4.1 threshold 3; signer codeless, claims open."
  claims: "c3f0046ff87d63ee2fb68f9335ca324a99867e3adab09eac56ea5b3cc55b6087"
related: []
---

## What happens

Claims mint a migration token to a caller who presents an ECDSA signature that must recover to the stored migration signer. If that signer's account takes real code, recovery returns no address and claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The implementation](https://etherscan.io/address/0x704d20264bd60e86cefc6b9973c1c96f505939a8#code) (not used on its own; its proxy runs it: 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6) recovers the claim signer with ECDSA and reverts unless it equals the stored signer.
- [The owner](https://etherscan.io/address/0x9a1624365327bc41be80ffac25ee272637ca7362) is a Safe 1.4.1 that needs 3 signatures and can set a new signer; claims are open with 18 of 100 tokens minted.
- [The migration signer](https://etherscan.io/address/0x43c2e385792d8c1c30e201132a9a910abae59521) holds no code at the block, so signatures recover to it today.

## Reviewer notes

### Mechanism

Proxy 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6 delegates through its EIP-1967 slot to WegenMigrationNFT 0x704d20264bd60e86cefc6b9973c1c96f505939a8, not used on its own; its proxy runs it: 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6. claimMigration (src/WegenMigrationNFT.sol lines 104-145) requires not paused, an unexpired claim, recipient == msg.sender, an unclaimed solanaMint, totalSupply < maxSupply, the exact fee and treasury, hashes the claim with EIP-712 (lines 178-194), recovers the signature with OpenZeppelin ECDSA (line 116) and reverts InvalidSigner unless the recovered address equals the stored migrationSigner (line 117). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 190) and returns InvalidSignature when ecrecover yields address(0) (lines 191-193); recover reverts ECDSAInvalidSignature (lines 273-277). Under EIP-8151 an account with real code recovers to no address (an EIP-7702 delegation still recovers), so claims fail until the owner sets a new signer. setMigrationSigner (lines 152-154) is onlyOwner (OwnableUpgradeable lines 65-68, 81-85) and writes slot 0. At the block migrationSigner is 0x43C2E385792D8c1C30E201132A9a910ABae59521 (slot 0), an account with no code and nonce 0; owner() is 0x9a1624365327bc41bE80ffAc25eE272637Ca7362, a Safe 1.4.1 with threshold 3; paused is false; totalSupply is 18 and maxSupply 100.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the implementation's bytecode has no isValidSignature selector, and claimMigration compares the recovered address directly (lines 116-117).
- Ruled out: A fixed gas amount and a replay: ecrecover is called directly with no gas argument (ECDSA.sol line 190), so no literal stipend is fixed; the dossier has no replay or real claim transaction for this address (scan and use are empty), so this card cites none and no sender-gas-limits issue is shown here.
- Ruled out: A signature re-checked after others relied on it: claimMigration checks the signature in the same call that mints the token to msg.sender (lines 104-129); no earlier step relies on it.
- Ruled out: A closed or dormant path: paused() is false, totalSupply() is 18 below maxSupply() 100, and migrationSigner() is an account with no code at the block.
- Ruled out: The implementation 0x704d20264bd60e86cefc6b9973c1c96f505939a8 is not used on its own; its proxy runs it: 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6; a second proxy 0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0 runs the same implementation with no tokens minted, and this card covers 0xab60... alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
