---
id: zeroni-acb69ec8-rotate-signer-before-migrating
format: 2
title: "Voucher mints stop if the drop's voucher signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the voucher signer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2"
  name: "Zeroni"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh voucher signer with setVoucherSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2"
  file: "contracts/Zeroni.sol"
  lines: [273, 274]
  has: "(address signer, , ) = ECDSA.tryRecover(digest, sig); return signer == voucherSigner;"
  says: "a voucher must recover to the stored voucher signer"
  for: [what, evidence-1]
- id: setter
  source: "0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2"
  file: "contracts/Zeroni.sol"
  lines: [316, 319]
  has: "function setVoucherSigner(address s) external onlyOwner {"
  says: "the owner replaces the signer"
  for: [justification, action]
- id: phase
  call: "0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2"
  fn: "pub()((uint64,uint64,uint128,uint128,uint32))"
  is: [1796036400, 1796040000, 500000000000000000, 200000000000000, 20]
  says: "the public phase ended at 1,796,040,000, before the block"
  for: [what]
- id: signer
  call: "0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2"
  fn: "voucherSigner()(address)"
  is: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
  says: "the voucher signer is 0xe1d0...00de"
  for: [evidence-2]
- id: signer-code
  code: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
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
  note: "tools/verify_card.py, another model, from --prepare: _validVoucher (Zeroni.sol:273-274) compares ECDSA.tryRecover to the stored voucherSigner, a plain key at the block; setVoucherSigner (316-319) is onlyOwner, so PQ-17 fits."
  claims: "66063eab2d7533c3175428653051607e59385193308ea317083be6f64270e7b9"
related: []
---

## What happens

This NFT drop mints against whitelist vouchers signed by a stored voucher signer, recovered with ECDSA. If the signer's account takes real code, voucher mints stop until the owner sets another signer. Both mint phases are closed at the block and the owner can reopen them.

## Evidence

- [_validVoucher](https://etherscan.io/address/0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2#code) recovers the voucher and requires the stored voucher signer.
- [setVoucherSigner](https://etherscan.io/address/0xacb69ec8630410f2fbb7d7fb8555321ca126a3a2#code) is the owner's.

## Reviewer notes

### Mechanism

mintWhitelist (116) requires a voucher; _validVoucher (265-275) recovers the EIP-712 digest with ECDSA.tryRecover and requires it to equal voucherSigner (273-274). setVoucherSigner (316-319) is onlyOwner. The whitelist phase ended at 1,796,036,400 and the public phase at 1,796,040,000, before block 26,590,000; setPhase is the owner's and reopens them. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 17 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the contract holds $1.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
