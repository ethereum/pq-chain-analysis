---
id: argonauts-387c41b0-rotate-signer-before-migrating
format: 2
title: Argonauts claim and sale signers must rotate keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  name: Argonauts
  code: verified
  code_url: https://etherscan.io/address/0x387c41b0b2f1128de44db1bcf8baad085f26392c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf16e1176d95b35e1e5e425a51d7f231ac352a859'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30911
impact: liveness
action: Replace the sale and claim signer keys with setSaleSigner and setFacktorySigner before either account moves
  to real code.
evidence_level: source
checks:
- id: claim-recover
  source: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  file: src/Argonauts.sol
  line: 319
  has: if (ECDSA.recover(digest, sig) != facktorySigner) revert BadVoucher();
  says: a claim voucher must recover to the stored facktorySigner
  for:
  - evidence-1
  - justification
  - what
- id: sale-recover
  source: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  file: src/Argonauts.sol
  lines:
  - 392
  - 393
  has: if (err != ECDSA.RecoverError.NoError || signed != gate) revert BadSaleVoucher();
  says: a sale voucher must recover to the stored saleSigner
  for:
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  file: src/Argonauts.sol
  lines:
  - 246
  - 252
  has: function setFacktorySigner(address s) external onlyOwner {
  says: the owner can replace both signer keys
  for:
  - action
  - evidence-2
  - justification
- id: open-setters
  source: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  file: src/Argonauts.sol
  lines:
  - 273
  - 279
  has: function setSaleOpen(bool open) external onlyOwner {
  says: the owner can open or close claims and the sale
  for:
  - what
- id: owner
  call: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  fn: owner()(address)
  is: '0xf16e1176d95b35e1e5e425a51d7f231ac352a859'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xf16e1176d95b35e1e5e425a51d7f231ac352a859'
  min: 397
  says: the owner account has sent transactions
  for:
  - action
- id: claim-closed
  call: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  fn: claimOpen()(bool)
  is: false
  says: claims are closed at the block
  for:
  - what
- id: sale-closed
  call: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  fn: saleOpen()(bool)
  is: false
  says: the sale is closed at the block
  for:
  - what
- id: fsigner
  call: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  fn: facktorySigner()(address)
  is: '0xa29c5988dc3f16feaeb37a2c1f5c654698b71b7f'
  says: the claim signer is set
  for:
  - justification
- id: ssigner
  call: '0x387c41b0b2f1128de44db1bcf8baad085f26392c'
  fn: saleSigner()(address)
  is: '0xab4872f350d62e8cb8769b239b7dcf3595680ea2'
  says: the sale signer is set
  for:
  - justification
- id: fsigner-code
  code: '0xa29c5988dc3f16feaeb37a2c1f5c654698b71b7f'
  is: empty
  says: the claim signer has no code at the block
  for:
  - justification
- id: ssigner-code
  code: '0xab4872f350d62e8cb8769b239b7dcf3595680ea2'
  is: empty
  says: the sale signer has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-387c41b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This contract checks claim and sale vouchers against
    two stored ECDSA signer keys with no ERC-1271 path; the owner, a live codeless account with 397 transactions,
    can replace both with setFacktorySigner and setSaleSigner. Claims and the sale are closed at the block and the
    random pool is fully drawn, but the owner can reopen both, so the card calls them closed, not ended. It breaks
    only if a signer moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice; whose
    stays empty since sale payments go straight to the artist. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: checks settle ECDSA-only recovery to stored facktorySigner/saleSigner (lines 319, 392-393) with onlyOwner setters and a live owner; no ERC-1271 path; no duplicate filed"
  claims: "76026fa78945c86a923b9cb813b762a3745479cff7389f3833bbad711e47d018"
related: []
---

## What happens

Argonauts mints NFTs by claim vouchers and sale vouchers, each checked against one stored signer key with ECDSA. If a signer account moves to real code, its vouchers stop passing; an EIP-7702 delegation keeps working. Claims and the sale are both closed at the block; the owner can reopen them.

## Evidence

- [claim and _spendSaleVoucher](https://etherscan.io/address/0x387c41b0b2f1128de44db1bcf8baad085f26392c#code) recover the voucher signer with ECDSA and compare it with the stored key.
- [setSaleSigner and setFacktorySigner](https://etherscan.io/address/0x387c41b0b2f1128de44db1bcf8baad085f26392c#code) let the owner replace either key.

## Reviewer notes

### Mechanism

claim (lines 310-323) requires claimOpen, builds an EIP-191 digest of the token and recipient, and reverts unless ECDSA.recover returns facktorySigner (line 319). _buy (lines 340-364) requires saleOpen and calls _spendSaleVoucher (lines 366-395): when saleSigner is set, tryRecover must return saleSigner (lines 392-393), else BadSaleVoucher. setSaleSigner and setFacktorySigner (lines 246-252) are onlyOwner; owner() is an account without code that has sent 397 transactions. Neither path asks a signer with code through ERC-1271. At the block claimOpen and saleOpen are false, both signers are set, and the random pool is fully drawn (poolDrawn = poolTotal = 7208), so a reopened sale could only sell picked ids.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim and _spendSaleVoucher have none (lines 319, 392-393).
- Ruled out: unset keys: facktorySigner and saleSigner are both non-zero accounts without code at the block.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a rated rechecked voucher: claims and the sale are closed at the block, and the owner can close them or replace the key, so no held voucher is relied on that the team cannot handle.
- Ruled out: other paths: the owner can set saleSigner to zero, which ungates the sale for unpicked counts only (lines 370-372), and ownerMint mints reserved ids without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
