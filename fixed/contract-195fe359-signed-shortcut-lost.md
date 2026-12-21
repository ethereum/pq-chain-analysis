---
id: contract-195fe359-signed-shortcut-lost
format: 2
title: EGSwap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x195fe3593f86d150cad5284094e182eb20f385b9#code
  copies: 2
  family: b04c9f91d69405277e4fbae27f9fb709
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Approve LP spenders by a direct call instead of a signed permit from any holder account that takes real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  has: 855afa1580156116c5573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  has: 6001600160a01b038116158015906116fb5750886001600160a01b0316816001600160a01b0316145b61174c57
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'EGSwap: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with EGSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: name()(string)
  args: []
  is: EGSwap LP
  says: the LP token's name is EGSwap LP
  for:
  - what
- id: token0
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x195fe3593f86d150cad5284094e182eb20f385b9'
  is: '262120944651369'
  says: the pair holds 0.000262 WETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x195fe3593f86d150cad5284094e182eb20f385b9'
  is: '543728'
  says: the pair holds 0.543728 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x195fe3593f86d150cad5284094e182eb20f385b9'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '262120944651369'
  - '543728'
  - '1794301019'
  says: the reserves match the balances and last changed at timestamp 1794301019 (2026-11-10)
  for:
  - notes
- id: factory
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: factory()(address)
  args: []
  is: '0x45ae03e93cf8eff0c79621d3df2687400b1eb299'
  says: the pair's factory is 0x45ae03e9...b299
  for:
  - evidence-2
  - whose
- id: getpair
  call: '0x45ae03e93cf8eff0c79621d3df2687400b1eb299'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  says: the factory lists this address as its WETH/USDT pair
  for:
  - notes
- id: pairs
  call: '0x45ae03e93cf8eff0c79621d3df2687400b1eb299'
  fn: allPairsLength()(uint256)
  args: []
  is: '2'
  says: the factory has created 2 pairs
  for:
  - notes
- id: feeto
  call: '0x45ae03e93cf8eff0c79621d3df2687400b1eb299'
  fn: feeTo()(address)
  args: []
  is: '0x8aeed4d5117988bcda890e2436166dd0cea4b180'
  says: the factory's fee recipient is 0x8aeed4d5...b180
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: totalSupply()(uint256)
  args: []
  is: '11801246146'
  says: 11,801,246,146 LP units exist
  for:
  - evidence-2
  - whose
- id: lp-feeto
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aeed4d5117988bcda890e2436166dd0cea4b180'
  is: '11801245146'
  says: the fee recipient holds 11,801,245,146 LP units
  for:
  - evidence-2
  - whose
- id: zero-holds
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the other 1,000 LP units sit at the zero address
  for:
  - evidence-2
  - whose
- id: feeto-code
  code: '0x8aeed4d5117988bcda890e2436166dd0cea4b180'
  is: empty
  says: the fee recipient has no code
  for:
  - notes
- id: feeto-permits
  call: '0x195fe3593f86d150cad5284094e182eb20f385b9'
  fn: nonces(address)(uint256)
  args:
  - '0x8aeed4d5117988bcda890e2436166dd0cea4b180'
  is: '0'
  says: the fee recipient has never used a permit on this pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-195fe359, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EGSwap WETH/USDT pair (unverified code): permit recovers with ECDSA and requires the owner, no
    ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW to INFORMATIONAL.
    The LP supply less 1,000 is held by the factory''s fee recipient, so whose is operator. The refuter agreed.
    Copy in use 0xf3a542827b6668bdea2a69d03cd3a20ca4c39ce0 (same code, the factory''s USDC/WETH pair) is listed
    on the task. A candidate.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node backs each claim: permit's bytecode requires a nonzero recovered owner and reverts INVALID_SIGNATURE, approve returns true with no signature, and no ERC-1271 selector is present"
  claims: "ef27eced7f30077442526f9ebe859b95cc77515675e0a2f06aed65a4aa781752"
related: []
---

## What happens

This EGSwap pair (WETH/USDT, holding about 0.00026 WETH and 0.54 USDT) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x195fe3593f86d150cad5284094e182eb20f385b9#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [LP holders](https://etherscan.io/token/0x195fe3593f86d150cad5284094e182eb20f385b9#balances): the factory's fee recipient holds every LP unit but the 1,000 at the zero address.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (solc 0.5.16 metadata; name EGSwap LP, symbol EGSwap-LP; token0 WETH, token1 USDT; factory 0x45ae03e93cf8eff0c79621d3df2687400b1eb299, which lists it as its WETH/USDT pair and has 2 pairs). permit (0xd505accf) builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner argument, else 'EGSwap: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The pair has no owner, pause or upgrade function. At the block it holds 0.000262120944651369 WETH and 0.543728 USDT (equal to its reserves) and no ETH; its reserves last changed at timestamp 1794301019 (2026-11-10). Of 11,801,246,146 LP units, the factory's fee recipient 0x8aeed4d5...b180 (no code, nonce 0) holds 11,801,245,146 and the zero address 1,000, so the liquidity is the operator's. The fee recipient's permit nonce is 0: it has never used a permit here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a closed path: the code has no pause, owner or setter on permit; only the deadline and the per-owner nonce apply.
- Ruled out: an unused address: the reserves changed on 2026-11-10 and the factory lists it as its WETH/USDT pair (getPair).
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: users' money: every LP unit but the 1,000 burned at the zero address is held by the factory's fee recipient.
- Ruled out: the copy 0xf3a542827b6668bdea2a69d03cd3a20ca4c39ce0 (same code hash, the factory's other pair, USDC/WETH, reserves changed 2026-11-15) was not carded here; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
