---
id: contract-c5a2191c-signed-shortcut-lost
format: 2
title: WETH/WSB pair's LP holder loses permit if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the LP holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  code: decompiled
  code_url: code/0x556194ae3d4b6a16f31b11668dc4f571f0b675b42fb35813ff367985afc9b5b6.sol
  copies: 15
  family: ce5da8dcf5635fc6db884ee07d9c3a40
  upgradeable: 'no'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell the LP holder 0xa81f42b05753d49a538f83a03d462e935660ec3e to call approve directly if its account takes
  real code.
evidence_level: bytecode
checks:
- id: permit-revert
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'WSBSwap: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with WSBSwap: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: name()(string)
  is: Wallstreetbets LP
  says: the LP token's name is Wallstreetbets LP
  for:
  - what
- id: token0
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: token1()(address)
  is: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  says: token1 of the pair is 0xd6a7c497...7404
  for:
  - what
- id: sym1
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: symbol()(string)
  is: WSB
  says: token1's symbol is WSB
  for:
  - what
- id: supply
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: totalSupply()(uint256)
  is: '342052627529741393740'
  says: the LP supply is 342.0526 units
  for:
  - what
  - whose
- id: zero-lp
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000 base units of minimum liquidity
  for:
  - what
- id: holder-lp
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa81f42b05753d49a538f83a03d462e935660ec3e'
  is: '342052627529741392740'
  says: 0xa81f42b0...ec3e holds all LP but the 1,000-unit minimum
  for:
  - action
  - what
  - whose
- id: holder-code
  code: '0xa81f42b05753d49a538f83a03d462e935660ec3e'
  is: empty
  says: the LP holder has no code at the block
  for:
  - whose
- id: holder-nonce
  nonce: '0xa81f42b05753d49a538f83a03d462e935660ec3e'
  is: 280
  says: the LP holder has nonce 280 at the block
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  is: '3089992941882300'
  says: the pair holds 0.00309 WETH
  for:
  - what
- id: reserves
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '3089992941882300'
  - '38579678649582556372151887'
  - '1794292847'
  says: the reserves last changed at timestamp 1794292847 (2026-11-10) before the block
  for:
  - evidence-2
- id: reserves-later
  call: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  fn: getReserves()(uint112,uint112,uint32)
  at: 26538999
  is:
  - '3196986883082207'
  - '37297915195766272879408693'
  - '1795500347'
  says: the reserves changed again by block 26,538,999
  for:
  - evidence-2
- id: swap-log
  logs: '0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26382776
  to: 26382776
  count: 1
  says: the pair logged one Swap at block 26,382,776 (2026-11-10)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x03f5a0fe4e12e10ffce308a58387a6eb5f01e1a3e3658090f5fbe1bb932bd706'
  to: '0x952ba1b3e3fd5b794c1f75e56055fd97065cbf4c'
  ok: true
  says: the 2026-11-10 swap went through 0x952ba1b3...bf4c and succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c5a2191c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set to users (the sole LP holder 0xa81f...ec3e''s), not ''not established'': it holds
    every LP token but the 1,000 burned minimum (342,052,627,529,741,392,740 of 342,052,627,529,741,393,740, unchanged
    at 26,538,999), and burn pays the pair''s reserves pro rata to it alone; back it with holder-lp/supply checks.;
    what-2: ''it holds 0.00309 WETH'' reads as the holder''s balance (the holder holds 0 WETH). Say: ''All its LP
    but the locked minimum belongs to 0xa81f...ec3e; the pair holds 0.00309 WETH a (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Wallstreetbets LP pair WETH/WSB (15 addresses): permit ECDSA-only beside approve;
    the pair holds 0.00309 WETH, swapped 2026-11-10; one LP holder without code owns all LP but the minimum (users).
    LOW -> INFORMATIONAL PQ-19, liveness, candidate. Refuter objected to whose and the ''it holds'' wording; the
    reader applied both and resubmitted ACCEPTED.'
related: []
---

## What happens

This Wallstreetbets LP pair of WETH and WSB lets LP holders approve by ECDSA permit or approve. All LP but the locked minimum belongs to 0xa81f42b0...ec3e; the pair holds 0.00309 WETH, swapped on 2026-11-10. If that account takes real code it loses permit; approve and EIP-7702 delegations work.

## Evidence

- [permit](https://etherscan.io/address/0xc5a2191cece4d1d5d2a4ab3f8b3a3a807afd0951#code) reverts with WSBSwap: INVALID_SIGNATURE unless the ECDSA signer is the owner named; the code has no ERC-1271 selector.
- [Swap](https://etherscan.io/tx/0x03f5a0fe4e12e10ffce308a58387a6eb5f01e1a3e3658090f5fbe1bb932bd706) through the pair on 2026-11-10; its reserves changed again by block 26,538,999.

## Reviewer notes

### Mechanism

Unverified code (decompiled reading, confirmed by calls): permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest, recovers the signer with ecrecover (no fixed gas amount) and reverts with WSBSwap: INVALID_SIGNATURE unless it is non-zero and equals the owner named; approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State: the pair (factory 0x6be87d7b7c6c11b784b2d52a2511e5cd65e073e2) was created at block 12,745,202 (2021-07-02); bisecting totalSupply over its history finds one supply change, the first mint in that block, which put 1,000 units at the zero address and 342.0526 LP at 0xa81f42b05753d49a538f83a03d462e935660ec3e (no code, nonce 280), which still holds them: together they are the supply. The pair holds 0.00309 WETH (about $6 at the study's prices) and 38,579,678.65 WSB. A swap through 0x952ba1b3e3fd5b794c1f75e56055fd97065cbf4c on 2026-11-10 is the last of the dossier's three calls in the 90-day window; getReserves shows another change by block 26,538,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an unused or retired pair: it was swapped in the window and again after the block, and its LP beyond the 1,000-unit minimum belongs to one account without code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit reverts with WSBSwap: INVALID_SIGNATURE when the recovery does not match.
- Ruled out: a break with nobody migrating: the dossier lists no replay of this family, and the recovery is not given a fixed gas amount in the decompiled reading.
- Ruled out: other copies: the family's 15 addresses include the richest, 0xf4df413f0c18bd83cdf77da50794a8f854e36f41 (a Wallstreetbets LP pair of factory 0xae1b34f5747cd5638265920bc21c81d7528a4c15, study value about $2,139); Uniswap V2-fork pairs get no copy rows, and this card speaks for this address only.
- Ruled out: a conflict with filed pair cards: they rate the same permit-beside-approve code an INFORMATIONAL notice; this card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
