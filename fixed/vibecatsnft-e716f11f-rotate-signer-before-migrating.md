---
id: vibecatsnft-e716f11f-rotate-signer-before-migrating
format: 2
title: VibeCats voucher mints stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  name: VibeCatsNFT
  code: verified
  code_url: https://etherscan.io/address/0xe716f11f2f2d71508bf77373f66e2127758369ee#code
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
action: Set a new key with setVoucherSigner before moving the voucher signer's account to real code.
evidence_level: source
checks:
- id: lazymint
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: contracts/VibeCatsNFT.sol
  line: 125
  has: if (!_verifyVoucher(voucher, signature)) revert InvalidSignature();
  says: lazyMint reverts unless the voucher's signature verifies
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: contracts/VibeCatsNFT.sol
  line: 249
  has: address signer = digest.recover(signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: contracts/VibeCatsNFT.sol
  line: 250
  has: return signer == voucherSigner;
  says: the recovered address must equal the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 276
  - 279
  has: function setVoucherSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the voucher signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: checkowner
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 65
  has: if (owner() != _msgSender()) {
  says: onlyOwner is a plain caller check
  for:
  - justification
  - what
- id: withdraw
  source: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 293
  - 294
  has: '(bool success, ) = payable(owner()).call{value: address(this).balance}("");'
  says: sale proceeds go to the owner
  for:
  - whose
- id: owner
  call: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer is the owner's account
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: signernonce
  nonce: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: 101
  says: the owner and signer account is live
  for:
  - notes
- id: minted
  call: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token minted
  for:
  - evidence-2
  - what
- id: holder
  call: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: token 1 belongs to the owner's account
  for:
  - evidence-2
- id: mint-tx
  tx: '0xfb290086e482fdc3dd1c58248162d3caaee9ec3314989831f7edfa3d76fb3609'
  to: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  ok: true
  says: the mint transaction called this contract and succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0xe716f11f2f2d71508bf77373f66e2127758369ee'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24308850
  to: 24308850
  count: 1
  has: 580745d3e842a664977e080edd7beb33198e4509
  says: at block 24,308,850 token 1 was minted to the owner's account
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e716f11f, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VibeCatsNFT, the first version of VibeCatsNFTV2: mint vouchers signed by one stored key, owner and
    signer the same live account. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lazyMint needs a voucher recovered to the stored signer; owner and signer are one live account; the one mint is read: PQ-17."
  claims: "682b2e5b03ada0ccc5fe4a486d49a4b7c85b147e9d96d7eefbb294aaada93dc7"
related: []
---

## What happens

Buyers mint VibeCats with a voucher whose ECDSA signer must equal the stored voucher signer, which is the owner's own account. If that account takes real code, vouchers fail until the owner sets a new signer; an EIP-7702 delegation keeps working. One token is minted so far.

## Evidence

- [lazyMint](https://etherscan.io/address/0xe716f11f2f2d71508bf77373f66e2127758369ee#code) accepts a voucher only if its ECDSA signer is voucherSigner; setVoucherSigner lets the owner replace it.
- The [one mint](https://etherscan.io/tx/0xfb290086e482fdc3dd1c58248162d3caaee9ec3314989831f7edfa3d76fb3609) sent token 1 to the owner's account.

## Reviewer notes

### Mechanism

lazyMint (VibeCatsNFT.sol, lines 108-144) checks supply, payment, expiry and nonce, then _verifyVoucher (lines 235-251) hashes the voucher with EIP-712, recovers the signer with OpenZeppelin ECDSA and compares it with the stored voucherSigner. A mismatch reverts with InvalidSignature. setVoucherSigner (lines 276-280) is onlyOwner, a plain msg.sender check (Ownable.sol, lines 63-65), so the owner replaces the key by a direct call, before or after its account takes real code. At block 26,438,999 the owner and voucherSigner are the same account, 0x580745d3e842a664977e080edd7beb33198e4509, with no code and nonce 101. ownerMint (line 151) lets the owner mint without a voucher. withdraw (lines 293-296) sends the sale proceeds to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyVoucher has none (lines 235-251).
- Ruled out: unfixed: the key is replaced by the owner's direct call behind a plain caller check, and the owner is the signer itself, so the amended text covers it.
- Ruled out: a closed path: the owner is a live account (nonce 101) and the mint is open (1 of 8,888 minted); no pause or sale end exists in the code.
- Ruled out: a second deployment of the project, VibeCatsNFTV2 at 0xc36e27facb6987f638612fae88983b6ce7673535, has the same owner and voucher signer; it is its own address and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
