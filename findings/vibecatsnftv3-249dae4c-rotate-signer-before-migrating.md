---
id: vibecatsnftv3-249dae4c-rotate-signer-before-migrating
format: 2
title: VibeCats mint vouchers stop working if their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  name: VibeCatsNFTV3
  code: verified
  code_url: https://etherscan.io/address/0x249dae4cd9cb08836410dc73c80cf688e8333554#code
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
action: Replace the voucher signer with setVoucherSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  file: contracts/VibeCatsNFTV3.sol
  lines:
  - 260
  - 261
  has: return signer == voucherSigner;
  says: the voucher signature is recovered with ECDSA and compared with the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: lazymint
  source: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  file: contracts/VibeCatsNFTV3.sol
  line: 154
  has: if (!_verifyVoucher(voucher, signature)) revert InvalidSignature();
  says: lazyMint reverts unless the voucher verifies
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  file: contracts/VibeCatsNFTV3.sol
  lines:
  - 287
  - 291
  has: function setVoucherSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the voucher signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  file: contracts/VibeCatsNFTV3.sol
  lines:
  - 304
  - 305
  has: '(bool success, ) = payable(owner()).call{value: address(this).balance}("");'
  says: mint payments are withdrawn to the owner
  for:
  - whose
- id: owner
  call: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer at the block is the owner's address
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: minted
  call: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token minted at the block
  for:
  - what
- id: owner-minted
  call: '0x249dae4cd9cb08836410dc73c80cf688e8333554'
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
- who: r-249dae4c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VibeCatsNFTV3: a lazy mint needs a voucher signed by the stored signer; the live owner can replace
    it. Dormant: one minted, by the owner. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vouchers must recover the stored signer; the live owner replaces it by a direct call; one token minted at the block: PQ-17, INFORMATIONAL."
  claims: "5ab8a7a58f95c3b39903e6ec50837b57f2ce9b81df0305b0722dba650316caf0"
related: []
---

## What happens

VibeCats sells mints through lazyMint, which needs a voucher whose ECDSA signature recovers the stored signer. If that account takes real code, every voucher is refused until the owner sets a new signer; an EIP-7702 delegation keeps working. It looks dormant: one of 8,888 is minted, by the owner.

## Evidence

- The [verified source](https://etherscan.io/address/0x249dae4cd9cb08836410dc73c80cf688e8333554#code) recovers the voucher's signer with ECDSA and compares it with the stored voucherSigner.
- setVoucherSigner lets the [owner](https://etherscan.io/address/0x580745d3e842a664977e080edd7beb33198e4509), who is also the signer, replace the key by a direct call.

## Reviewer notes

### Mechanism

lazyMint (lines 146-169) checks supply, payment, expiry and the nonce, then _verifyVoucher (lines 246-262) builds the EIP-712 digest, recovers the signer with OpenZeppelin ECDSA and requires it to equal voucherSigner. setVoucherSigner (lines 287-291) is onlyOwner and replaces the key on a direct call, so the owner can rotate before or after a migration. At the block the owner and the voucher signer are the same address, an account with no code and nonce 101. ownerMint (lines 171-183) mints without a voucher for the owner only. withdraw (lines 304-307) sends the contract's whole ETH balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyVoucher has none (lines 246-262).
- Ruled out: a signature another party acted on and rechecked later (rated): the buyer pays in the same lazyMint call that checks the voucher, and the owner can rotate the key by a direct call.
- Ruled out: the key being unset or already a contract: voucherSigner is 0x580745d3...4509, which has no code at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through staticcall with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
