---
id: msocover-80e15e45-rotate-signer-before-migrating
format: 2
title: MSOCover's price signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases work until the price signer's account moves to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  name: MSOCover
  code: verified
  code_url: https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa2362683f40b3869356dc6e67fd1b10f69433f9b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the price signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  file: MSOCover.sol
  lines:
  - 568
  - 569
  has: recoveredAddress == _sender
  says: permit recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: buyeth
  source: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  file: MSOCover.sol
  line: 657
  has: permit(signer, digest, sig);
  says: buyProductByETH checks the quote against the stored signer
  for:
  - evidence-1
  - what
- id: buytoken
  source: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  file: MSOCover.sol
  line: 685
  has: permit(signer, digest, sig);
  says: buyProductByToken checks the quote against the stored signer
  for:
  - what
- id: setsigner
  source: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  file: MSOCover.sol
  lines:
  - 520
  - 522
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can store a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  fn: owner()(address)
  is: '0xa2362683f40b3869356dc6e67fd1b10f69433f9b'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xa2362683f40b3869356dc6e67fd1b10f69433f9b'
  is: 3
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  fn: signer()(address)
  is: '0x3570a8c64aad940997b1769fe9104c40afc3a515'
  says: the stored signer at the block
  for:
  - notes
- id: signercode
  code: '0x3570a8c64aad940997b1769fe9104c40afc3a515'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: paused
  call: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  fn: paused()(bool)
  is: false
  says: purchases are not paused
  for:
  - what
- id: count
  call: '0x80e15e4592b2130131067f02407a74f7ef50d3b5'
  fn: productIds()(uint256)
  is: 1
  says: one product has been bought
  for:
  - what
- id: signernonce
  nonce: '0x3570a8c64aad940997b1769fe9104c40afc3a515'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-80e15e45, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: MSOCover purchases need a quote signed by the stored signer, checked with
    plain ecrecover (no ERC-1271); the owner, a live key, can replace it with setSigner. Refuter agreed.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (MSOCover.sol:562-570) requires ecrecover to equal the stored signer for both buy paths; setSigner (520-524) is onlyOwner; node reads match: not paused, productIds 1"
  claims: "4b4a1788ccdab7cc97fe5a57cfbb36a29e79d0d4c51a803875d35ae79ceca6a9"
related: []
---

## What happens

MSOCover sells cover for ETH or tokens; each purchase needs a quote signed with ECDSA by a stored signer key. If that signer's account moves to real code, purchases fail; an EIP-7702 delegation keeps working. The owner can replace the key. The contract is not paused and has recorded one purchase.

## Evidence

- [permit](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) recovers the quote's signer with ecrecover and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) lets the owner store a new signer address.

## Reviewer notes

### Mechanism

buyProductByETH (lines 647-667) and buyProductByToken (674-692) hash the quote (policyId, priceInUSD, period, conciergePrice) with the eth_sign prefix and call permit(signer, digest, sig). permit (562-570) splits a 65-byte signature, calls ecrecover and requires a non-zero result equal to the stored signer, else reverts. signer is set in the constructor and replaced by setSigner (520-524), onlyOwner. At the block the owner is an account without code that has sent 3 transactions; the signer is an account without code that has sent none (presumed live). Under EIP-8151 a signer whose account takes real code makes ecrecover return nothing, so every purchase reverts until the owner stores a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: permit has none (lines 562-570).
- Ruled out: a purchase without the signer's quote: both buy functions call permit; buyProduct is private.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.
- Ruled out: the meta-transaction relay executeMetaTransaction (lines 22-41, verify 52-65) recovers the user named in the call with ecrecover; a user whose account takes real code loses only that signed shortcut and can still call directly. That is a separate notice, not folded in here.
- Ruled out: the contract does not keep the payment: ETH and tokens go to devWallet (lines 661, 687), so funds are not locked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
