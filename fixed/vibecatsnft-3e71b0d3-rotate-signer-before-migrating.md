---
id: vibecatsnft-3e71b0d3-rotate-signer-before-migrating
format: 2
title: VibeCats mint voucher signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher mints stop if the signer's account takes real code; the owner can replace the signer by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  name: VibeCatsNFT
  code: verified
  code_url: https://etherscan.io/address/0x3e71b0d3c08be4883b9fce649ce703deae8b7c61#code
  copies: 1
  upgradeable: 'no'
  admin: '0x580745d3e842a664977e080edd7beb33198e4509'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new voucher signer with setVoucherSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: lazymint
  source: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  file: contracts/VibeCatsNFT.sol
  line: 125
  has: if (!_verifyVoucher(voucher, signature)) revert InvalidSignature();
  says: lazyMint reverts unless the voucher signature verifies
  for:
  - what
- id: recover
  source: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 249
  - 250
  has: return signer == voucherSigner;
  says: the recovered ECDSA signer must equal the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 276
  - 280
  has: voucherSigner = _newSigner;
  says: setVoucherSigner, onlyOwner, replaces the voucher signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner who can call setVoucherSigner
  for:
  - action
  - justification
- id: signer
  call: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer is the owner's account
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x580745d3e842a664977e080edd7beb33198e4509'
  min: 101
  says: the signer and owner account has sent transactions
  for:
  - notes
- id: minted
  call: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token is minted at the block
  for:
  - what
- id: max
  source: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
  file: contracts/VibeCatsNFT.sol
  line: 25
  has: uint256 public constant MAX_SUPPLY = 8888;
  says: the collection caps supply at 8,888
  for:
  - what
- id: owner-minted
  call: '0x3e71b0d3c08be4883b9fce649ce703deae8b7c61'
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
- who: r-3e71b0d3, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VibeCatsNFT: a lazy mint needs a voucher signed by the stored signer; the live owner can replace
    it. Dormant: one minted, by the owner. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vouchers must recover the stored signer; the live owner replaces it by a direct call; one token minted at the block: PQ-17, INFORMATIONAL."
  claims: "0fad7e99d83b091ef04fd8bef714c97360bdefedfef14e076a9149e009352524"
related: []
---

## What happens

VibeCats sells mints through lazyMint, which needs a voucher whose ECDSA signature recovers the stored signer. If that signer's account takes real code, every voucher is refused; an EIP-7702 delegation keeps working. It looks dormant: one of 8,888 is minted, by the owner.

## Evidence

- [_verifyVoucher](https://etherscan.io/address/0x3e71b0d3c08be4883b9fce649ce703deae8b7c61#code) recovers the voucher signature and compares it with voucherSigner, which the owner replaces with setVoucherSigner.

## Reviewer notes

### Mechanism

lazyMint (VibeCatsNFT.sol, lines 108-144) checks supply, payment, expiry and nonce, then _verifyVoucher (lines 235-251) hashes the voucher with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 148) and requires it to equal the stored voucherSigner. setVoucherSigner (lines 276-280) is onlyOwner and replaces the key; onlyOwner compares msg.sender with owner(), so the owner can call it from an account with real code too. At the block, voucherSigner, owner() and royaltyRecipient are the same account, 0x580745d3e842a664977e080edd7beb33198e4509, which has no code and has sent 101 transactions. totalMinted() is 1 of MAX_SUPPLY 8,888, and the contract holds no ETH. There is no pause, so the voucher path stays open while supply remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _verifyVoucher has none (lines 235-251).
- Ruled out: an unset or dead key: voucherSigner is a live account with no code and nonce 101 at the block.
- Ruled out: a dead owner: owner() is that same live account, so setVoucherSigner can still be called.
- Ruled out: a direct path for buyers: ownerMint (lines 151-164) mints without a signature but only for the owner; buyers have only lazyMint.
- Ruled out: a rechecked signature (another party relying on a voucher): a buyer who holds an unused voucher can be refused after a migration, but the owner, who holds the key, can also refuse by rotating it today, so migrating adds nothing new.
- Ruled out: a proxy or copies: the code has no delegatecall and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
