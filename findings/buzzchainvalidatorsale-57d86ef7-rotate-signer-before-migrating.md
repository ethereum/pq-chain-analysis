---
id: buzzchainvalidatorsale-57d86ef7-rotate-signer-before-migrating
format: 2
title: Discounted validator purchases stop if the voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the discount signer's account takes real code; an admin can set another signer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x57d86ef70718e2eb33a17f943185eff90ce36470"
  name: "BuzzchainValidatorSale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57d86ef70718e2eb33a17f943185eff90ce36470#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh discount signer with setDiscountSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x57d86ef70718e2eb33a17f943185eff90ce36470"
  file: "src/BuzzchainValidatorSale.sol"
  lines: [190, 192]
  has: "return err == ECDSA.RecoverError.NoError && recovered == signer;"
  says: "a voucher is recovered with ECDSA and must return the stored discount signer"
  for: [what, evidence-1]
- id: setter
  source: "0x57d86ef70718e2eb33a17f943185eff90ce36470"
  file: "src/BuzzchainValidatorSale.sol"
  line: 202
  has: "function setDiscountSigner(address signer) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "an admin replaces the discount signer"
  for: [justification, action]
- id: direct-buy
  source: "0x57d86ef70718e2eb33a17f943185eff90ce36470"
  file: "src/BuzzchainValidatorSale.sol"
  line: 104
  has: "function buy(uint256 count) external payable nonReentrant"
  says: "the full-price purchase takes no signature"
  for: [evidence-2]
- id: signer
  call: "0x57d86ef70718e2eb33a17f943185eff90ce36470"
  fn: "discountSigner()(address)"
  is: "0x35ea9f16e0c2c691f87fb846f8d2519d75ccdf58"
  says: "the discount signer is 0x35ea...df58"
  for: [evidence-1]
- id: signer-code
  code: "0x35ea9f16e0c2c691f87fb846f8d2519d75ccdf58"
  is: "empty"
  says: "the discount signer is a plain key"
  for: [justification]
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
  note: "tools/verify_card.py, another model, from --prepare: isValidVoucher (src/BuzzchainValidatorSale.sol:190-192) requires ECDSA recovery equal to discountSigner, a plain key; setDiscountSigner (202) is admin-only, no ERC-1271 path."
  claims: "be7ee2e2193e815913b3981e2e5dab0efe27e5d688cec74a25d0c458cedfd97a"
related: []
---

## What happens

This sale mints validator NFTs, and a discounted purchase needs a voucher signed by its discount signer. If that signer's account takes real code the voucher no longer recovers, so discounted purchases stop until an admin sets another signer; full-price purchases take no signature.

## Evidence

- [isValidVoucher](https://etherscan.io/address/0x57d86ef70718e2eb33a17f943185eff90ce36470#code) recovers the voucher with ECDSA and requires the stored discount signer.
- [buy](https://etherscan.io/address/0x57d86ef70718e2eb33a17f943185eff90ce36470#code) at full price takes no signature, and setDiscountSigner is the admin's.

## Reviewer notes

### Mechanism

buyDiscounted (lines 116-125) checks the deadline and calls isValidVoucher, which recovers the EIP-712 voucher digest and compares it with discountSigner (188-192). setDiscountSigner (202-204) is DEFAULT_ADMIN_ROLE's. buy (104) at full price takes no signature. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 1 of the post-snapshot rows (#465, task #1436).
- The discount signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
