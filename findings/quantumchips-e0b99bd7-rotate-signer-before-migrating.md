---
id: quantumchips-e0b99bd7-rotate-signer-before-migrating
format: 2
title: Free chip claims stop for good if the voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the voucher signer's account takes real code; setup is locked, so nothing replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823"
  name: "QuantumChips"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3f665386b41fa15c5cccee983050a236e6a10108"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the voucher signer's account a plain key: setup is locked, so nothing can replace the signer."
evidence_level: source
checks:
- id: recover
  source: "0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823"
  file: "contracts/QuantumChips.sol"
  line: 223
  has: "require(signer != address(0) && signer == voucherSigner, \"BAD_VOUCHER\");"
  says: "a claim voucher must recover to the stored voucher signer"
  for: [what, evidence-1]
- id: setter
  source: "0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823"
  file: "contracts/QuantumChips.sol"
  lines: [149, 151]
  has: "function setVoucherSigner(address s) external onlyOwner onlyBeforeLock {"
  says: "the signer can only change before setup is locked"
  for: [justification, action]
- id: locked
  call: "0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823"
  fn: "setupLocked()(bool)"
  is: "true"
  says: "setup is locked, so the signer is fixed"
  for: [justification, action]
- id: signer
  call: "0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823"
  fn: "voucherSigner()(address)"
  is: "0xb7212eba6e01d7e125ed56099266ed375bb0bdc4"
  says: "the voucher signer is 0xb721...bdc4"
  for: [evidence-2]
- id: signer-code
  code: "0xb7212eba6e01d7e125ed56099266ed375bb0bdc4"
  is: "empty"
  says: "the voucher signer is a plain key"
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
  note: "tools/verify_card.py, another model, from --prepare: claim (QuantumChips.sol:222-223) needs ecrecover == voucherSigner; setVoucherSigner (149-151) is onlyBeforeLock, setupLocked true, signer 0xb721 has no code; no 1271 path, mintPaid is paid only."
  claims: "0d91aa3f1266711590d737c5a7f587f2e7c22e3266c1f285809963c83f01c431"
related: [quantumchipsv2-36ca4d5f-rotate-signer-before-migrating]
---

## What happens

This chip drop mints free chips only against vouchers signed by its voucher signer, recovered with ecrecover. Setup is locked, so the signer can no longer change: if its account takes real code the free claim stops for good, while the paid lane takes no signature.

## Evidence

- [claim](https://etherscan.io/address/0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823#code) requires the voucher to recover to the stored voucher signer.
- [setVoucherSigner](https://etherscan.io/address/0xe0b99bd7a9b1efa5c5cdc0b7c433ebffe1d37823#code) reverts after lockSetup.

## Reviewer notes

### Mechanism

claim (212-237) checks the claim window and limits, recovers claimDigest(msg.sender, deadline) with ecrecover and requires it to equal voucherSigner (222-223). setVoucherSigner (149-151) is onlyOwner and onlyBeforeLock; setupLocked() is true at the block, so the signer is fixed. mintPaid (240) takes no voucher. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 98 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the claim window is open (start 1, no end).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
