---
id: cryptogangs-dc0a65f2-rotate-signer-before-migrating
format: 2
title: Voucher mints stop if the CryptoGangs signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A voucher mint needs the stored voucher signer's ECDSA signature; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  name: CryptoGangs
  code: verified
  code_url: https://etherscan.io/address/0xdc0a65f23db2d3b2d406600cd7e390e74634cb81#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d23d5f6ca809849c4809c572eced3e8cfac430e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the voucher signer with setVoucherSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  file: contracts/CryptoGangs.sol
  lines:
  - 259
  - 263
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  file: contracts/CryptoGangs.sol
  line: 97
  has: require(verifyVoucher(voucher) == voucherSigner, "Invalid voucher");
  says: the mint requires the recovery to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  file: contracts/CryptoGangs.sol
  lines:
  - 192
  - 194
  has: function setVoucherSigner(address addr) external onlyOwner {
  says: the owner replaces the voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  fn: voucherSigner()(address)
  is: '0xbc837c364baba954ecf5ee32ecddfa2d089c3051'
  says: the voucher signer set at the block
  for:
  - notes
- id: owner
  call: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  fn: owner()(address)
  is: '0x8d23d5f6ca809849c4809c572eced3e8cfac430e'
  says: the owner that can rotate the key
  for:
  - action
- id: mint-closed
  call: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  fn: mintMode()(uint8)
  is: 0
  says: minting is closed at the block
  for:
  - what
- id: set-mint-mode
  source: '0xdc0a65f23db2d3b2d406600cd7e390e74634cb81'
  file: contracts/CryptoGangs.sol
  lines:
  - 187
  - 189
  has: function setMintMode(MintMode mode) external onlyOwner {
  says: the owner can reopen minting
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc0a65f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: minting is closed at the block (mintMode 0) and mintWithVoucher reverts ''Minting is
    closed'' before any signature; the card must state the dormancy and that the owner has to reopen mintMode as
    well as replace the signer; title and what-2: they present voucher mints as refused only by the signer; a reader
    should be told the mint is dormant today, so that refusal only appears once the owner reopens it (the card was
    edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoGangs requires verifyVoucher(voucher) == voucherSigner, and verifyVoucher recovers the
    voucher with ECDSA; setVoucherSigner replaces the key under onlyOwner. PQ-17 migration notice, severity moved
    from the study''s LOW to INFORMATIONAL. Correction from the refuter: mintMode is 0 at the block, so the card
    now says minting is closed and that the owner must reopen it with setMintMode as well as replace the signer.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recovery is compared with voucherSigner (line 97), setVoucherSigner rotates it under onlyOwner, and mintMode 0 with setMintMode states the dormancy."
  claims: "27646e2c478eb458e8169183731289700b744999cbfba49673ed3dc32a835cce"
related: []
---

## What happens

CryptoGangs mints against a voucher whose signature must recover to the stored voucher signer. If that key takes real code the recovery returns nothing; minting is closed at the block, so the owner must reopen it and set a new signer.

## Evidence

- [CryptoGangs.sol](https://etherscan.io/address/0xdc0a65f23db2d3b2d406600cd7e390e74634cb81#code) recovers the voucher signature and requires it to equal the stored voucher signer.
- [setVoucherSigner](https://etherscan.io/address/0xdc0a65f23db2d3b2d406600cd7e390e74634cb81#code) lets the owner replace the key; at the block it is 0xbc83…3051.

## Reviewer notes

### Mechanism

CryptoGangs.sol requires verifyVoucher(voucher) == voucherSigner at line 97; verifyVoucher (lines 259-263) returns ECDSA.recover(digest, voucher.signature). voucherSigner is a public storage address (line 30) replaced by setVoucherSigner under onlyOwner (lines 192-194).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on it.
- Ruled out: no way to rotate: setVoucherSigner (lines 192-194) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: minting is closed at the block (mintMode 0), but setMintMode lets the owner reopen it, so the path is dormant.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
