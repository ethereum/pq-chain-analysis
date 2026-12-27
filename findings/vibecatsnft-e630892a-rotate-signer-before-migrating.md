---
id: vibecatsnft-e630892a-rotate-signer-before-migrating
format: 2
title: VibeCats mint voucher signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher mints work until the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe630892a21352e488a48a09c08704612129c61b2'
  name: VibeCatsNFT
  code: verified
  code_url: https://etherscan.io/address/0xe630892a21352e488a48a09c08704612129c61b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x580745d3e842a664977e080edd7beb33198e4509'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new voucher signer with setVoucherSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe630892a21352e488a48a09c08704612129c61b2'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 249
  - 250
  has: address signer = digest.recover(signature);
  says: the voucher signature is recovered with ECDSA and compared with the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe630892a21352e488a48a09c08704612129c61b2'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 276
  - 279
  has: function setVoucherSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the voucher signer
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xe630892a21352e488a48a09c08704612129c61b2'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 293
  - 295
  has: 'payable(owner()).call{value: address(this).balance}'
  says: mint payments go to the owner
  for:
  - whose
- id: owner
  call: '0xe630892a21352e488a48a09c08704612129c61b2'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner is a live account
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xe630892a21352e488a48a09c08704612129c61b2'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer is set, and is the owner's account
  for:
  - what
- id: signer-eoa
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: signer-nonce
  nonce: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: 101
  says: the signer/owner account has sent transactions
  for:
  - justification
- id: minted
  call: '0xe630892a21352e488a48a09c08704612129c61b2'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token is minted, so the sale is open below the 8,888 cap
  for:
  - what
- id: cap
  source: '0xe630892a21352e488a48a09c08704612129c61b2'
  file: contracts/VibeCatsNFT.sol
  line: 25
  has: uint256 public constant MAX_SUPPLY = 8888;
  says: the supply cap is 8,888
  for:
  - what
- id: owner-minted
  call: '0xe630892a21352e488a48a09c08704612129c61b2'
  fn: numberMinted(address)(uint256)
  args:
  - '0x580745d3e842a664977e080edd7beb33198e4509'
  is: 1
  says: the one minted token was minted by the owner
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
- who: r-e630892a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the sale is dormant (the only token was minted by the owner to itself, no buyer has minted,
    0 calls in 90 days); the card should state that dormancy instead of ''sells mints'' (the card was edited after
    this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VibeCatsNFT: a mint needs a voucher signed by one stored key; the live owner can replace it. PQ-17,
    INFORMATIONAL. The refuter: the only mint was the owner''s own, so the card now says the sale looks dormant.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vouchers must recover the stored signer; the live owner replaces it; one token minted, by the owner, read at the block: dormant notice."
  claims: "e818574bdc0fbb5a1848911e69eff0a3bf5ba84ddaedaf5e769b53faf8eb2633"
related: []
---

## What happens

VibeCats sells mints through vouchers that one stored signer key signs with ECDSA. It looks dormant: one of 8,888 tokens is minted, by the owner. If that key's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyVoucher](https://etherscan.io/address/0xe630892a21352e488a48a09c08704612129c61b2#code) recovers the voucher signature and compares it with the stored voucherSigner.
- [setVoucherSigner](https://etherscan.io/address/0xe630892a21352e488a48a09c08704612129c61b2#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

lazyMint (VibeCatsNFT.sol, lines 108-144) checks supply, payment, expiry and nonce, then _verifyVoucher (lines 235-251) hashes the voucher with EIP-712, recovers the signer with ECDSA and requires it to equal the stored voucherSigner. setVoucherSigner (lines 276-280) is onlyOwner and replaces the key. At the block the voucher signer and the owner are the same account 0x580745d3e842a664977e080edd7beb33198e4509, which has no code and has sent 101 transactions; as owner it can still call setVoucherSigner after its account takes code, since onlyOwner checks the caller. ownerMint (lines 151-164) mints without a voucher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyVoucher has none (lines 235-251).
- Ruled out: a rated signature-rechecked issue: a buyer pays only when lazyMint runs, so nobody has acted on a voucher before it is checked.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
