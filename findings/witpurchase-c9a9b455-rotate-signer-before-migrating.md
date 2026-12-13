---
id: witpurchase-c9a9b455-rotate-signer-before-migrating
format: 2
title: Discount vouchers need a signer the owner must keep rotating
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the discount signer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18"
  name: "WITPurchase"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh discount signer with setDiscountSigner, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18"
  file: "src/payments/DiscountVouchers.sol"
  lines: [61, 62]
  has: "if (signer == address(0) || signer != discountSigner) revert BadVoucher();"
  says: "a voucher must recover to the stored discount signer"
  for: [what, evidence-1]
- id: setter
  source: "0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18"
  file: "src/payments/WITPurchase.sol"
  lines: [207, 208]
  has: "function setDiscountSigner(address signer) external onlyOwner {"
  says: "the owner sets the discount signer"
  for: [justification, action]
- id: signer
  call: "0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18"
  fn: "discountSigner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no discount signer is set at the block"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _redeem (DiscountVouchers.sol:61-62) needs the stored discountSigner, zero at the block; onlyOwner setDiscountSigner (WITPurchase.sol:207) replaces it, so the card is a dormant PQ-17 notice."
  claims: "c7caf5e4a3f8025e8a001d249c8332cd95c5772aa7fb8129bd64bcffc0856513"
related: []
---

## What happens

This purchase contract gives a discount for vouchers signed by its discount signer. No discount signer is set at the block, so no voucher is accepted; the owner sets one with setDiscountSigner and must rotate it before its account takes real code.

## Evidence

- [_redeem](https://etherscan.io/address/0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18#code) recovers the voucher and requires the stored discount signer.
- [setDiscountSigner](https://etherscan.io/address/0xc9a9b45542f3cf4c7ee38cc159bd1aca29689c18#code) is the owner's.

## Reviewer notes

### Mechanism

_redeem (57-69) recovers the EIP-712 voucher digest with ECDSA.recover and requires it to equal discountSigner (61-62). setDiscountSigner (207-208) is onlyOwner and writes the signer through _setDiscountSigner. discountSigner() is zero at the block, so the voucher path is dormant, not closed. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 34 of the post-snapshot rows (#465, task #1436).
- No discount signer is set at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
