---
id: generalinstantpaymentlsdtreasurer-7f582230-rotate-signer-before-migrating
format: 2
title: Rotate the Galxe treasurer signer before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  name: GeneralInstantPaymentLSDTreasurer
  project: galxe
  code: verified
  code_url: https://etherscan.io/address/0x7f582230f9e442c44416efdd248c7d0c650a2626#code
  copies: 2
  family: d881ab7627d4d8c8dc086ef58df171ae
  upgradeable: 'no'
  admin: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner to replace the signer key before the signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  line: 605
  has: return ECDSA.recover(_hash, _signature) == signer;
  says: _verify accepts only signatures that ECDSA-recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  line: 366
  has: bool ok = _verify(
  says: deposit's precheck verifies the ECDSA signature
  for:
  - evidence-1
  - what
- id: reject
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  line: 371
  has: revert InvalidSignature();
  says: a signature that does not recover to the signer is rejected
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  lines:
  - 133
  - 138
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the stored signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  fn: signer()(address)
  is: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  says: the stored signer at the block
  for:
  - justification
- id: signer-eoa
  code: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  fn: owner()(address)
  is: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: owner-live
  nonce: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
  min: 1
  says: the owner account is live and can send the setSigner call
  for:
  - action
  - what
- id: paused
  call: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: team
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  line: 4
  has: Copyright 2024 Galxe.
  says: the verified source names Galxe as the team
  for:
  - project
- id: signer-decl
  source: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  file: contracts/GeneralInstantPayment/GeneralInstantPaymentLSDTreasurer.sol
  line: 61
  has: address public signer;
  says: the signer is a storage variable
  for:
  - notes
- id: signer-nonce
  nonce: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  is: 5324
  says: the signer account has sent 5,324 transactions with its own key
  for:
  - notes
- id: no-1271
  bytecode: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7f582230f9e442c44416efdd248c7d0c650a2626'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7f582230, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GeneralInstantPaymentLSDTreasurer 0x7f582230: deposit, swapDeposit and crossChainSwapDeposit check
    an EIP-712 signature through _verify (l.604-605), which compares ECDSA.recover with the stored signer (storage,
    l.61); no ERC-1271 path (both selectors absent). INFORMATIONAL PQ-17 migration notice: the path is live (unpaused),
    the signer 0x111ae6fe... has no code (nonce 5,324) and the owner 0x78a6c322... is a live EOA (nonce 122) that
    can call setSigner (onlyOwner, l.133-138). Holds /bin/bash; one other address runs this code (its own row).
    Refuter agreed; reader added checks for the Reviewer notes'' claims (signer storage, signer nonce, no ERC-1271)
    after the verify_card brief marked notes with no check.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify compares ECDSA.recover with the stored signer and no ERC-1271 selector exists; setSigner is onlyOwner with a live EOA owner and the contract is unpaused."
  claims: "bb934bfcde685bb77aea2b6b293aa47c521832130ce44c0227faff4ebeca32a6"
related: []
---

## What happens

This unpaused treasurer accepts deposits, swaps and cross-chain swaps only with an ECDSA signature that recovers to its stored signer. Its owner can replace the signer with setSigner. If the signer account takes real code before rotation, these calls revert until the owner sets a new signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x7f582230f9e442c44416efdd248c7d0c650a2626#code) recovers each deposit, swap and cross-chain swap signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x7f582230f9e442c44416efdd248c7d0c650a2626#code) lets the owner replace the signer; at the block the signer and the owner are both accounts with no code.

## Reviewer notes

### Mechanism

deposit, swapDeposit and crossChainSwapDeposit call their prechecks, which build an EIP-712 hash and call _verify (GeneralInstantPaymentLSDTreasurer.sol l.604-605): ECDSA.recover(_hash, _signature) == signer. A mismatch reverts InvalidSignature (e.g. _depositPreCheck l.366-372). signer is storage (l.61), set in the constructor and replaceable only by setSigner (l.133-138, onlyOwner). At block 26,438,999 the contract is unpaused, signer() is 0x111ae6fe1ad173def8dc36e9dff5144c713f2880 with no code and nonce 5,324, and owner() is 0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94 with no code and nonce 122, so the owner can rotate the key. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer account that takes real code makes _verify fail for every signature until setSigner is called; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify only compares ECDSA.recover with signer (l.604-605).
- Ruled out: a closed path: the contract is unpaused, signer is set, and the owner is a live account (nonce 122) that can call setSigner.
- Ruled out: this address as an implementation or retired copy: it is a standalone contract (not a proxy) with its own owner, signer and saving addresses configured.
- Ruled out: two addresses run this code; this card covers this address alone, the copy is its own row.
- Ruled out: EIP-8151 still recovers an account holding an EIP-7702 delegation; only real code stops the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
