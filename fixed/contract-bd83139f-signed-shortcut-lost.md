---
id: contract-bd83139f-signed-shortcut-lost
format: 2
title: SWP-V2 LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  code: decompiled
  code_url: code/0xb3cf10ee2534be06eddb48bbdedbf0d2a27b1fe0198461572ce156879ebebe9f.sol
  copies: 9
  family: c7afa6905daa095f3fa9657fcf9cae38
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-revert
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'SwaposV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with SwaposV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: name()(string)
  is: Swapos V2
  says: the token's name is Swapos V2
  for:
  - what
- id: factory
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: factory()(address)
  is: '0xfb1eb9a45feb7269f3277233af513482bc04ea63'
  says: the pair's factory is 0xfb1eb9a4...ea63
  for:
  - notes
- id: token0
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 of the pair is USDC
  for:
  - what
- id: token1
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  is: '4'
  says: the pair holds 4 base units of USDC
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  is: '987075070'
  says: the pair holds 987,075,070 wei of WETH
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '4'
  - '987075070'
  - '1787493947'
  says: the reserves last changed at timestamp 1787493947 (2026-08-23)
  for:
  - notes
- id: reserves-today
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: getReserves()(uint112,uint112,uint32)
  at: 26538999
  is:
  - '4'
  - '987075070'
  - '1787493947'
  says: the reserves are unchanged at block 26,538,999
  for:
  - notes
- id: supply
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: totalSupply()(uint256)
  is: '12000'
  says: the LP token supply is 12,000 base units
  for:
  - notes
- id: zero-holds
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000 LP units of minimum liquidity
  for:
  - notes
- id: lp-6ed1
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ed10166d07421b19cd025451daa7ac0a36a22e4'
  is: '10999'
  says: 0x6ed10166...22e4 holds 10,999 LP units
  for:
  - what
- id: lp-9d64
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  is: '1'
  says: 0x9d64e77c...9381 holds the last LP unit
  for:
  - notes
- id: farm-code
  code: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  is: contract
  says: 0x9d64e77c...9381 is a contract
  for:
  - notes
- id: holder-7702
  code: '0x6ed10166d07421b19cd025451daa7ac0a36a22e4'
  is: delegation
  says: 0x6ed10166...22e4 holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: zero-move
  tx: '0xf78c909d85ab449342408dffa83f429872aa67adfd44a74b72ef3af9533418bd'
  to: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  ok: true
  says: the last call found, on 2026-08-28, went through the farm 0x9d64e77c...9381
  for:
  - evidence-3
  - what
- id: supply-before
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: totalSupply()(uint256)
  at: 25812173
  is: '1000'
  says: before block 25,812,174 the supply was only the 1,000 units of minimum liquidity
  for:
  - notes
- id: mint-tx
  tx: '0x691f88f9659a63cb123f2a17bc1a6bb23cd756cc09b580af7a59698872fde9df'
  to: '0x661d86d40dbcd50ef27223f5563a53042dd2d76d'
  ok: true
  says: on 2026-08-22 the holder added liquidity through the router 0x661d86d4...d76d
  for:
  - notes
- id: approve-tx
  tx: '0xe3011b29363149c04fb1ea0bfb576d27b3e107224c5619c6e201b3baeb83b4fb'
  to: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  ok: true
  says: the holder approved the farm by a direct approve call to the pair
  for:
  - evidence-2
- id: stake-tx
  tx: '0xab4d53d19692ade85b76f0528bcb55a6137cf304645e6d92d94f9096f970c84c'
  to: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  ok: true
  says: the holder staked 1 LP unit in the farm
  for:
  - notes
- id: pool4
  call: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256)
  args:
  - '4'
  is:
  - '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  - '900'
  - '25853403'
  - '165429117391304379117296752693591094'
  says: the farm's pool 4 stakes this pair with allocPoint 900; last reward block 25,853,403
  for:
  - evidence-3
  - what
- id: alloc
  call: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  fn: totalAllocPoint()(uint256)
  is: '11500'
  says: the farm's total allocPoint is 11,500
  for:
  - evidence-3
- id: user4
  call: '0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381'
  fn: userInfo(uint256,address)(uint256,uint256)
  args:
  - '4'
  - '0x6ed10166d07421b19cd025451daa7ac0a36a22e4'
  is:
  - '1'
  - '165429117391304379117296'
  says: the holder's stake in pool 4 is 1 LP unit
  for:
  - notes
- id: nonce-today
  nonce: '0x6ed10166d07421b19cd025451daa7ac0a36a22e4'
  at: 26538999
  min: 1171
  says: the main holder has nonce 1,171 at block 26,538,999
  for:
  - notes
- id: lp-6ed1-today
  call: '0xbd83139ff30a290a71e634bd337aa7f1f517fd7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ed10166d07421b19cd025451daa7ac0a36a22e4'
  at: 26538999
  is: '10999'
  says: the main holder still holds 10,999 LP units at block 26,538,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd83139f-1b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Swapos V2 USDC/WETH pair (9 addresses): permit requires a recovery equal to the named
    owner (no ERC-1271) beside a direct approve. Put back into use 2026-08-22 by an EIP-7702 account (10,999 LP;
    its permit still recovers), 1 LP staked in the farm 0x9d64...9381 (pool 4), 1,000 at zero; dormant: last call
    found 2026-08-28. LOW -> INFORMATIONAL PQ-19, liveness, candidate. The author first removed it as retired; a
    refuter showed the 2026 reuse; the author rewrote it as a dormant notice (copy row withdrawn); the same refuter
    agreed.'
related: []
---

## What happens

This Swapos V2 pair of USDC and WETH lets an LP holder approve a spender by an ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working. Its main holder is an EIP-7702 account; the last call found was on 2026-08-28.

## Evidence

- [permit](https://etherscan.io/address/0xbd83139ff30a290a71e634bd337aa7f1f517fd7b#code) reverts with SwaposV2: INVALID_SIGNATURE unless the ECDSA signer is the owner named; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/tx/0xe3011b29363149c04fb1ea0bfb576d27b3e107224c5619c6e201b3baeb83b4fb): the main LP holder, an EIP-7702 account, approved the farm 0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381 by a direct call.
- [deposit](https://etherscan.io/tx/0xf78c909d85ab449342408dffa83f429872aa67adfd44a74b72ef3af9533418bd) on 2026-08-28 is the last call found; the farm's pool 4 stakes this pair (allocPoint 900 of 11,500).

## Reviewer notes

### Mechanism

permit (selector 0xd505accf; decompiled reading, confirmed by the permit-revert call) recovers the signer with ECDSA and reverts with SwaposV2: INVALID_SIGNATURE unless it equals the owner named, then sets the allowance; approve (0x095ea7b3) sets the caller's own allowance without a signature. The code holds neither ERC-1271 selector, so it never asks a holder's account. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State: the supply was only the zero address's 1,000 units until block 25,812,173; on 2026-08-22 the EIP-7702 account 0x6ed10166d07421b19cd025451daa7ac0a36a22e4 added liquidity through the router 0x661d86d40dbcd50ef27223f5563a53042dd2d76d (11,000 units), approved the farm 0x9d64e77cf2c6a070b1d2bf90af5fc0d87e969381 directly and staked 1 unit in its pool 4. The 12,000 units have three holders: the zero address (1,000, minimum liquidity), that account (10,999) and the farm (1). The pair holds 4 base units of USDC and 987,075,070 wei of WETH; reserves last changed 2026-08-23; last call found 2026-08-28 (block 25,853,403), the pool's last reward block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: retired copy (an earlier draft of this row): wrong; the pair was reopened on 2026-08-22, is the staking token of the farm's pool 4 (allocPoint 900 of 11,500 at the block), and its main holder is live (nonce 1,171 at block 26,538,999, still holding 10,999 units).
- Ruled out: an ERC-1271 or code-test path: neither isValidSignature selector is in the code.
- Ruled out: other copies: 0x7ee75357439217dd86f6bc9516ef2d7465522482 runs the same code (same factory, 14,946 bytes) and is in use, but Uniswap V2-fork pairs get no copy rows; the filed card for Swapos V2 pair 0x01d9ff6d740d26b4eaa842b393d0aeb14add9afa is another code family, and this card says the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
