---
id: contract-139a42e7-signed-shortcut-lost
format: 2
title: StarSwap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x139a42e70a151067c641cd79baad829d2453d5e6#code
  copies: 4
  family: eeaf0ee86b46463368527cc7a2f9f3b5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  fn: name()(string)
  is: StarSwap LP
  says: the token's name is StarSwap LP
  for:
  - what
- id: symbol
  call: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  fn: symbol()(string)
  is: STS-LP
  says: the token's symbol is STS-LP
  for:
  - what
- id: permit-fn
  selector: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: recover-err
  bytecode: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''UniswapV2: INVALID_SIGNATURE'' that permit gives when the recovered signer
    is not the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x139a42e70a151067c641cd79baad829d2453d5e6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-139a42e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StarSwap LP, a Uniswap V2-style pair (unverified, read from bytecode and a decompile): permit
    reverts with UniswapV2: INVALID_SIGNATURE unless the recovered address is the holder, no ERC-1271; approve works
    directly. Re-rated from LOW to INFORMATIONAL PQ-19; stays a candidate on unverified code. The refuter agrees.
    Three other addresses run the same code.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show permit with an ecrecover signer check, a direct approve beside it and no ERC-1271 path; that is PQ-19, rated INFORMATIONAL migration-notice with liveness impact as the rules require, and the EIP-7702 wording follows the rules' definition of real code."
  claims: "5984bcf459dbc577e014ed61568402cf9cea0bd880e7f929754c89e42795fefc"
related: []
---

## What happens

This StarSwap LP token lets a holder approve a spender with an ECDSA signature (permit) or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x139a42e70a151067c641cd79baad829d2453d5e6#code) has permit, which rejects a signature whose recovered signer is not the holder, and holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code of a UniswapV2-style pair (name StarSwap LP, symbol STS-LP). permit (0xd505accf) checks the deadline, increments the holder's nonce, recovers the signer of the EIP-712 digest with ecrecover and reverts with 'UniswapV2: INVALID_SIGNATURE' unless it is non-zero and equal to the owner argument, then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly. No ERC-1271 call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code
- Ruled out: a fixed gas for the recovery: the scanner found no constant gas for ecrecover in this code

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
