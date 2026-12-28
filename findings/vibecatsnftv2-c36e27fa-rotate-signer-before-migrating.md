---
id: vibecatsnftv2-c36e27fa-rotate-signer-before-migrating
format: 2
title: VibeCats mint vouchers stop verifying if the signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner, the same account, can name a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc36e27facb6987f638612fae88983b6ce7673535'
  name: VibeCatsNFTV2
  code: verified
  code_url: https://etherscan.io/address/0xc36e27facb6987f638612fae88983b6ce7673535#code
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
action: Name a new voucher signer with setVoucherSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: lazymint
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  line: 162
  has: if (!_verifyVoucher(voucher, signature)) revert InvalidSignature();
  says: lazyMint mints only after the voucher signature verifies
  for:
  - what
- id: recover
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  line: 264
  has: address signer = digest.recover(signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  line: 265
  has: return signer == voucherSigner;
  says: the recovered address must equal the stored voucherSigner
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  lines:
  - 291
  - 295
  has: function setVoucherSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the voucher signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownermint
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  line: 179
  has: function ownerMint(address to, uint256 quantity) external onlyOwner {
  says: the owner can mint without a voucher
  for:
  - what
- id: withdraw
  source: '0xc36e27facb6987f638612fae88983b6ce7673535'
  file: contracts/VibeCatsNFTV2.sol
  lines:
  - 303
  - 306
  has: 'payable(owner()).call{value: address(this).balance}'
  says: mint payments are withdrawn to the owner
  for:
  - whose
- id: signer
  call: '0xc36e27facb6987f638612fae88983b6ce7673535'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the voucher signer at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xc36e27facb6987f638612fae88983b6ce7673535'
  fn: owner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: the owner at the block is the same account as the voucher signer
  for:
  - action
  - justification
  - what
  - whose
- id: signercode
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x580745d3e842a664977e080edd7beb33198e4509'
  min: 100
  says: the signer and owner account has sent transactions, so it is live
  for:
  - notes
- id: minted
  call: '0xc36e27facb6987f638612fae88983b6ce7673535'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token has been minted at the block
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
- who: r-c36e27fa, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VibeCatsNFTV2 mints on vouchers signed by one stored key; owner and signer are the same live account,
    which can name a new signer or mint directly. PQ-17, INFORMATIONAL. A voucher holder has paid nothing before
    minting, so no rated issue. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lazyMint needs a voucher recovered to the stored signer; owner and signer are one live account that can name a new key: PQ-17, covered."
  claims: "ff91f7afce660d6751843947d374de6ae681420c3526c7e001f35ac4f915d582"
related: []
---

## What happens

VibeCats mints to a buyer who pays and shows a voucher signed with ECDSA by the stored voucher signer. If the signer's account takes real code, its vouchers fail; an EIP-7702 delegation keeps working. The signer is the owner, who can name a new signer or mint directly; one token is minted.

## Evidence

- [_verifyVoucher](https://etherscan.io/address/0xc36e27facb6987f638612fae88983b6ce7673535#code) recovers the voucher signature with ECDSA and compares it with voucherSigner, which the owner can replace.

## Reviewer notes

### Mechanism

lazyMint (VibeCatsNFTV2.sol, lines 154-177) checks supply, payment, expiry and nonce, then _verifyVoucher (lines 250-266) hashes the EIP-712 MintVoucher, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded) and requires it to equal the stored voucherSigner. setVoucherSigner (lines 291-295, onlyOwner) replaces that key. At the block voucherSigner, owner and royaltyRecipient are all 0x580745d3e842a664977e080edd7beb33198e4509, an account with no code and nonce 101. onlyOwner checks msg.sender, so the owner can still call setVoucherSigner and ownerMint (lines 179-191) after moving to real code; only lazyMint vouchers signed by that account stop verifying. totalMinted is 1 of 8,888 and the contract holds no ETH; withdraw (lines 303-306) sends the balance to the owner with all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyVoucher has none (lines 250-266).
- Ruled out: a signature another party relies on: a voucher holder has paid nothing before lazyMint succeeds, and the owner, who is the signer, can already void every outstanding voucher with setVoucherSigner without migrating, so this is a notice, not a rated finding.
- Ruled out: a fixed gas amount: recovery uses the Solidity ecrecover builtin through OpenZeppelin ECDSA (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a closed path: lazyMint has no pause and the supply cap is far from reached (1 of 8,888), so the signed path is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
