---
id: vibecatsnft-7eaac0e3-rotate-signer-before-migrating
format: 2
title: VibeCats mint vouchers stop working if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  name: VibeCatsNFT
  code: verified
  code_url: https://etherscan.io/address/0x7eaac0e389e1c050e7266daa7b49806bb9f8e734#code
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
action: Set a new voucher signer with setVoucherSigner before moving the signer account to real code.
evidence_level: source
checks:
- id: lazymint
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: contracts/VibeCatsNFT.sol
  line: 125
  has: if (!_verifyVoucher(voucher, signature)) revert InvalidSignature();
  says: lazyMint reverts unless the voucher signature verifies
  for:
  - what
- id: verify
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 249
  - 250
  has: return signer == voucherSigner;
  says: the recovered address must equal the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 276
  - 280
  has: function setVoucherSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner is a plain caller check, which an account with real code passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer is the owner's address
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the owner and signer is an account without code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: 101
  says: the owner account has sent 101 transactions
  for:
  - notes
- id: minted
  call: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  fn: totalMinted()(uint256)
  is: 3
  says: three tokens are minted at the block
  for:
  - notes
- id: withdraw
  source: '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  file: contracts/VibeCatsNFT.sol
  lines:
  - 293
  - 294
  has: '(bool success, ) = payable(owner()).call{value: address(this).balance}("");'
  says: mint payments are withdrawn to the owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7eaac0e389e1c050e7266daa7b49806bb9f8e734'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7eaac0e3, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: the voucher signer is an account without code, and the owner can replace it by
    a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vouchers must recover the stored signer; the live owner replaces it by a direct call: PQ-17, INFORMATIONAL."
  claims: "5caabb70d169f0a16c1efcb8e76f56ca287b77164e75add51cb22b8e83dd98eb"
related: []
---

## What happens

VibeCats sells NFTs through lazyMint, which accepts a voucher only if its ECDSA signature recovers the stored voucher signer. If that account takes real code, vouchers fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyVoucher](https://repo.sourcify.dev/contracts/full_match/1/0x7eaac0e389e1c050e7266daa7b49806bb9f8e734/) recovers the voucher signature with ECDSA and compares it with voucherSigner.
- The [owner](https://etherscan.io/address/0x580745d3e842a664977e080edd7beb33198e4509), which is also the voucher signer, can replace the signer with setVoucherSigner.

## Reviewer notes

### Mechanism

lazyMint (VibeCatsNFT.sol, lines 108-144) checks supply, payment, expiry and nonce, then calls _verifyVoucher (lines 235-251), which hashes the voucher with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover) and requires it to equal the stored voucherSigner. setVoucherSigner (lines 276-280) is onlyOwner, a plain msg.sender check (Ownable lines 63-64), so the owner can call it directly even after its account takes real code. At block 26,438,999 the owner and the voucher signer are the same EOA 0x580745d3...4509 (no code, nonce 101); three tokens are minted; the contract holds no ETH. ownerMint lets the owner mint without a voucher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyVoucher has none (lines 235-251).
- Ruled out: a gas amount fixed in the code: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a voucher that another party already paid for: the buyer pays in the same lazyMint call, so a refused voucher costs the buyer nothing; not a signature rechecked later.
- Ruled out: an upgrade path: not a proxy, no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
