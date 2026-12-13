---
id: dojoburnbadgesv2-c11d8fc0-rotate-signer-before-migrating
format: 2
title: "Burn-badge vouchers stop if their signer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can set another signer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2"
  name: "DojoBurnBadgesV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x505051f8aec7bed5dc2e1143883b4647cd19bd9e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh voucher signer with setSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2"
  file: "contracts/DojoBurnBadgesV2.sol"
  lines: [184, 185]
  has: "if (err != ECDSA.RecoverError.NoError || got != s) revert BadVoucher();"
  says: "a voucher must recover to the stored signer"
  for: [what, evidence-1]
- id: setter
  source: "0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2"
  file: "contracts/DojoBurnBadgesV2.sol"
  line: 164
  has: "function setSigner(address next) external onlyOwner {"
  says: "the owner replaces the signer"
  for: [justification, action]
- id: signer
  call: "0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2"
  fn: "signer()(address)"
  is: "0x7ef97f53fe5cdb83f15279dc46e7f4cdcb3d6013"
  says: "the signer is 0x7ef9...6013"
  for: [evidence-2]
- id: signer-code
  code: "0x7ef97f53fe5cdb83f15279dc46e7f4cdcb3d6013"
  is: "empty"
  says: "the signer is a plain key"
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
  note: "tools/verify_card.py, another model, from --prepare: recordVoucher requires ECDSA.tryRecover == stored signer (lines 184-185); onlyOwner setSigner (164) rotates; signer 0x7ef9...6013 is code-empty; no ERC-1271 path."
  claims: "76ae8e5a8b2fafca373dbd663397b06fb928e103f9b2034e7e4da1565d9fd121"
related: []
---

## What happens

This badges contract records burn vouchers signed by a stored signer, recovering them with ECDSA. If the signer's account takes real code, recordVoucher and claimWithVoucher refuse until the owner sets another signer.

## Evidence

- [recordVoucher](https://etherscan.io/address/0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2#code) recovers the voucher and requires the stored signer.
- [setSigner](https://etherscan.io/address/0xc11d8fc0c7e2118b5e941ad5e296b51dadc2bcc2#code) is the owner's.

## Reviewer notes

### Mechanism

recordVoucher (175-190) reads the signer into a local (180), recovers the EIP-712 voucher digest with ECDSA.tryRecover and requires it to equal that signer (184-185); claimWithVoucher (193-199) calls it. setSigner (164-171) is onlyOwner and refuses to reuse a key. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 16 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
