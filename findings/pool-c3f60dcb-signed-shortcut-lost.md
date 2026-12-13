---
id: pool-c3f60dcb-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder that moves to real code; direct approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2#code
  copies: 8
  family: 5dafbf1020f52584c0d5dc1a9dc8e3a2
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and transfer directly instead of permit or signed transfers once a holder's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  lines:
  - 499
  - 501
  has: recoveredAddress == signer
  says: the signature is recovered with ecrecover and must equal the named signer
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  line: 591
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the owner's ECDSA signature before it sets the allowance
  for:
  - evidence-1
  - what
- id: twa
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  line: 614
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the holder's ECDSA signature before it moves the tokens
  for:
  - evidence-1
  - what
- id: approve
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  lines:
  - 554
  - 555
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  lines:
  - 559
  - 560
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  file: Pool.sol
  lines:
  - 707
  - 809
  has: _mint(_to, liquidity);
  says: LP tokens are minted to the liquidity provider (the maker), so they are users' tokens
  for:
  - whose
- id: supply
  call: '0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3f60dcb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A pool LP token (verified): permit and transferWithAuthorization require the ecrecover signer
    to be the named holder (Pool.sol lines 499-501, 591, 614), no ERC-1271 path; approve and transfer stay direct:
    migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. The pool is empty at the block; only its
    factory adds liquidity. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization go through _validateSignedData (ecrecover == signer, Pool.sol:499-501); approve/transfer act for msg.sender unsigned (554-562); supply 0"
  claims: "ec3fb2d1e126a966665fa41fa982f5b9e52a8ba0e826948639e66ea28b33318a"
related: []
---

## What happens

This pool's LP token accepts ECDSA-signed approvals and transfers beside direct approve and transfer calls. A holder whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps working. At the block the pool is empty: no LP tokens exist.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2#code) recover the signer with ecrecover and require it to equal the named holder.
- [approve and transfer](https://etherscan.io/address/0xc3f60dcbfcf57cd02ae6a0f291e74fd41c3023b2#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

_validateSignedData (lines 491-502) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to the named signer. permit (lines 578-594) uses it for the owner and then sets the allowance; transferWithAuthorization (lines 596-625) uses it for from and then moves from's tokens. approve (554-557) and transfer (559-562) act for msg.sender with no signature, and transferFrom spends an allowance. LP tokens are minted only through addLiquidity, which only the factory can call (line 699), to the maker (line 809). totalSupply is 0 at the block, so the signed paths move nothing today; the factory can still add liquidity and mint tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call; _validateSignedData only compares the ecrecover result (lines 499-501).
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards the gas the precompile needs, and the scanner found no constant gas (ec_gas_const null).
- Ruled out: a signature another party already holds and acts on later: permit and transferWithAuthorization act in the same call that checks the signature.
- Ruled out: copies: 7 more addresses run this code; this card covers this address only, and their own state may differ.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
