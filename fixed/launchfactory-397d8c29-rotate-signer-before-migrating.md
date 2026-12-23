---
id: launchfactory-397d8c29-rotate-signer-before-migrating
format: 2
title: LaunchFactory's price signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of a price signer with real code stop counting until the owner replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  name: LaunchFactory
  code: verified
  code_url: https://etherscan.io/address/0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the price signer with setPriceSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  file: src/core/LaunchFactory.sol
  line: 473
  has: ECDSA.tryRecoverCalldata(digest, sp.signature)
  says: the signer is recovered from the signature with ECDSA, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  file: src/core/LaunchFactory.sol
  line: 474
  has: signer != priceSigner) revert BadPriceSignature();
  says: the recovered address must equal the stored priceSigner
  for:
  - evidence-1
- id: signed
  source: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  file: src/core/LaunchFactory.sol
  line: 452
  has: if (cfg.source == PriceSource.SIGNED) {
  says: the signature is checked for quotes whose price source is SIGNED
  for:
  - justification
  - what
- id: setter
  source: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  file: src/core/LaunchFactory.sol
  lines:
  - 305
  - 309
  has: function setPriceSigner(address newSigner) external onlyOwner {
  says: setPriceSigner is owner-only and stores the new signer
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  file: src/core/LaunchFactory.sol
  line: 325
  has: function unpause() external onlyOwner {
  says: unpause is owner-only
  for:
  - what
- id: signer
  call: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  fn: priceSigner()(address)
  is: '0x7924670c874F44fCB70D3E9af4c7Ae9Ce294AD54'
  says: the stored price signer at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54'
  is: empty
  says: the price signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  fn: owner()(address)
  is: '0xd0bBC8C62693CF85e05F2735A7ECf84f3327A177'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the owner is a timelock with a 48-hour minimum delay
  for:
  - what
- id: paused
  call: '0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01'
  fn: paused()(bool)
  is: 'true'
  says: the factory is paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-397d8c29, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LaunchFactory''s price signer must rotate its key before moving to real code. For signed-price quotes,
    LaunchFactory accepts an opening price only if the stored price signer signed it with ECDSA. If the signer''s
    account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The factory is
    paused; its owner is a 48-hour timelock. Replace the price signer with setPriceSigner before its account takes
    real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

For signed-price quotes, LaunchFactory accepts an opening price only if the stored price signer signed it with ECDSA. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The factory is paused; its owner is a 48-hour timelock.

## Evidence

- [_verifySigned](https://etherscan.io/address/0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01#code) recovers the signer with ECDSA and requires it to equal priceSigner.
- [setPriceSigner](https://etherscan.io/address/0x397d8c29deb7159c25ded2e4ea5b7bdf83706b01#code) is owner-only and replaces the stored signer.

## Reviewer notes

### Mechanism

createLaunch calls _price; for a quote whose price source is SIGNED, _verifySigned (LaunchFactory.sol 471-474) recovers the signer from sp.signature with ECDSA.tryRecoverCalldata and reverts BadPriceSignature unless it equals the stored priceSigner. There is no ERC-1271 branch. setPriceSigner (305-309) is onlyOwner and replaces it; the owner is a TimelockController-style contract with a 172,800 s minimum delay. The signer at the block is an address with no code and nonce 0 (never sent a transaction). The factory is paused (guardian's Safe called pause in block 26192346); unpause is onlyOwner (325-328). Quotes priced by Chainlink or vault NAV do not touch this key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySigned has none (lines 471-474).
- Ruled out: a replay or recovery seen in the dossier: scan.window and scan.recovered are empty, and the only call in 90 days is the guardian's pause, which recovers nothing.
- Ruled out: a rated issue: no fixed gas for the precompile and no signature held by another party that is checked later; the signer is the factory's own price key.
- Ruled out: the proxy and copy cases: the address is not a proxy and has no copies.

### Questions

- Which accounts hold PROPOSER_ROLE and EXECUTOR_ROLE on the owner timelock 0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177 (RoleGranted logs), so that setPriceSigner can be scheduled?
- Does any stored quote use PriceSource.SIGNED (QuoteSet logs on the registry 0x893ec649091a96381695df6e43a394f032634610)? If none does, this key is not used by any launch today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
