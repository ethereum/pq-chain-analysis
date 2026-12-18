---
id: contract-b7d684b5-signed-shortcut-lost
format: 2
title: CitySwap ISTANBUL/SEOUL LP holder loses permit if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the LP holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  project: cityswap
  code: decompiled
  code_url: code/0xefb5b82be0365a76bd21315a9eda94bf6de9ec53b21ad024cda405dd5ff6fed6.sol
  copies: 74
  family: 3ce5486ce08fb2475f875743ad753141
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell the LP holder 0xd4fa8d783d9b72556b5cca55e5965c59b23129b7 to call approve directly if its account takes
  real code.
evidence_level: bytecode
checks:
- id: permit-revert
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: name()(string)
  is: CitySwap LP Token
  says: the LP token's name is CitySwap LP Token
  for:
  - project
  - what
- id: token0
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: token0()(address)
  is: '0x24403ff1066a3840aa0c98df6f4f4f89ba10abfe'
  says: token0 of the pair is 0x24403ff1...abfe
  for:
  - what
- id: token1
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: token1()(address)
  is: '0x73da99602949c1e333b536889f925e7f4460dea7'
  says: token1 of the pair is 0x73da9960...dea7
  for:
  - what
- id: sym0
  call: '0x24403ff1066a3840aa0c98df6f4f4f89ba10abfe'
  fn: symbol()(string)
  is: ISTANBUL
  says: token0's symbol is ISTANBUL
  for:
  - what
- id: sym1
  call: '0x73da99602949c1e333b536889f925e7f4460dea7'
  fn: symbol()(string)
  is: SEOUL
  says: token1's symbol is SEOUL
  for:
  - what
- id: supply
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: totalSupply()(uint256)
  is: '202134532200915082016145'
  says: the LP supply is 202,134.532 units
  for:
  - what
- id: zero-lp
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000 base units of minimum liquidity
  for:
  - what
- id: holder-direct
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4fa8d783d9b72556b5cca55e5965c59b23129b7'
  is: '532200915082015145'
  says: 0xd4fa8d78...29b7 holds 0.532 LP directly
  for:
  - action
  - evidence-3
  - what
- id: farm-lp
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d4b5dbed01b13eea5bcb6f76be1ef74caf45989'
  is: '202134000000000000000000'
  says: the farm 0x2d4b5dbe...5989 holds 202,134 LP; with the two above this is the supply
  for:
  - evidence-3
  - what
- id: farm-pool3
  call: '0x2d4b5dbed01b13eea5bcb6f76be1ef74caf45989'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256)
  args:
  - '3'
  is:
  - '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  - '300'
  - '12196794'
  - '2511591400164'
  says: the farm's pool 3 stakes this pair's LP token
  for:
  - evidence-3
  - what
- id: user-pool3
  call: '0x2d4b5dbed01b13eea5bcb6f76be1ef74caf45989'
  fn: userInfo(uint256,address)(uint256,uint256)
  args:
  - '3'
  - '0xd4fa8d783d9b72556b5cca55e5965c59b23129b7'
  is:
  - '202134000000000000000000'
  - '507678016080749976000000'
  says: 0xd4fa8d78...29b7 has staked all 202,134 LP that the farm holds
  for:
  - action
  - evidence-3
  - what
- id: holder-code
  code: '0xd4fa8d783d9b72556b5cca55e5965c59b23129b7'
  is: empty
  says: the LP holder has no code at the block
  for:
  - notes
- id: holder-nonce
  nonce: '0xd4fa8d783d9b72556b5cca55e5965c59b23129b7'
  is: 4207
  says: the LP holder has nonce 4,207 at the block
  for:
  - notes
- id: reserves
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '126481659092240522119112'
  - '323168782520416782173164'
  - '1790490299'
  says: the reserves last changed at timestamp 1790490299 (2026-09-27)
  for:
  - evidence-2
  - what
- id: reserves-later
  call: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  fn: getReserves()(uint112,uint112,uint32)
  at: 26538999
  is:
  - '126481659092240522119112'
  - '323168782520416782173164'
  - '1790490299'
  says: the reserves are unchanged at block 26,538,999
  for:
  - evidence-2
  - what
- id: swap-log
  logs: '0xb7d684b55c880585c60d089768d1a46a5294ae3d'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26066986
  to: 26066986
  count: 1
  says: the pair logged one Swap at block 26,066,986 (2026-09-27)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x6f5ff921bc76ee1f6da7972b086fa0c63a21f07d7cf400870dcf568f03770873'
  to: '0x146f8c71c5c760dd0d9a3e5cf518ed17660bcbe1'
  ok: true
  says: the 2026-09-27 swap went through 0x146f8c71...cbe1 and succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b7d684b5, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CitySwap ISTANBUL/SEOUL pair (74 addresses): permit ECDSA-only (no ERC-1271) beside
    approve; one LP holder without code (mostly staked in a farm''s pool 3); last swap 2026-09-27, reserves unchanged
    to 26,538,999 (in use in the window). LOW -> INFORMATIONAL PQ-19, liveness, candidate. Refuter agreed with no
    objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team cityswap rests on `name`: CitySwap LP Token"
  claims: "f8b26fa0d9aa9b89ca5ff22b872d7c32534244983439afd9686e539bd15af541"
related: []
---

## What happens

This CitySwap ISTANBUL/SEOUL pair lets LP holders approve by ECDSA permit or approve. Its LP beyond the locked minimum belongs to 0xd4fa8d78...29b7, mostly staked in a farm; the last swap found was on 2026-09-27. If that account takes real code it loses permit; approve and EIP-7702 delegations work.

## Evidence

- [permit](https://etherscan.io/address/0xb7d684b55c880585c60d089768d1a46a5294ae3d#code) reverts with UniswapV2: INVALID_SIGNATURE unless the ECDSA signer is the owner named; the code has no ERC-1271 selector.
- [Swap](https://etherscan.io/tx/0x6f5ff921bc76ee1f6da7972b086fa0c63a21f07d7cf400870dcf568f03770873) on 2026-09-27 is the last swap found; the reserves are unchanged at block 26,538,999.
- [farm](https://etherscan.io/address/0x2d4b5dbed01b13eea5bcb6f76be1ef74caf45989) pool 3 holds 202,134 LP, all staked by 0xd4fa8d78...29b7, which also holds 0.532 LP directly.

## Reviewer notes

### Mechanism

Unverified code (decompiled reading, confirmed by calls): permit (selector 0xd505accf) requires the deadline, builds the EIP-712 digest, recovers the signer with ecrecover (no fixed gas amount) and reverts with UniswapV2: INVALID_SIGNATURE unless it is non-zero and equals the owner named; approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State: the LP supply is 202,134.532 units; 1,000 base units sit at the zero address, 0.532 LP at 0xd4fa8d783d9b72556b5cca55e5965c59b23129b7 (no code, nonce 4,207) and 202,134 LP at the farm 0x2d4b5dbed01b13eea5bcb6f76be1ef74caf45989, whose pool 3 stakes this pair and whose userInfo(3, 0xd4fa...) is exactly 202,134 LP. These sum to the supply, so that account holds all LP but the minimum. Supply changes were located by bisecting totalSupply over the pair's history (created at block 11,430,555) and reading the Transfer logs in those windows: mints went to 0x1da22814...c345, 0xfcc55cbd...f91d (both later burned in full) and 0xd4fa.... A swap through 0x146f8c71c5c760dd0d9a3e5cf518ed17660bcbe1 on 2026-09-27 (block 26,066,986) is the dossier's one call in the 90-day window; getReserves' stored timestamp is still 1790490299 at block 26,538,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: an unused or retired pair: it had a swap in the 90-day window, and its LP beyond the 1,000-unit minimum is held by a live account (nonce 4,207), directly and through the farm.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit reverts with UniswapV2: INVALID_SIGNATURE when the recovery does not match.
- Ruled out: a break with nobody migrating: the dossier lists no replay of this family, and the recovery is not given a fixed gas amount in the decompiled reading.
- Ruled out: other copies: the family's 74 addresses include the richest, 0xcbc5bde09fb89220e961415d2098b40860fd352a (study value about $421); Uniswap V2-fork pairs get no copy rows, and this card speaks for this address only.
- Ruled out: a conflict with filed pair cards: they rate the same permit-beside-approve code an INFORMATIONAL notice; this card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
