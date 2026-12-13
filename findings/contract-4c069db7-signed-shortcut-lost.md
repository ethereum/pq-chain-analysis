---
id: contract-4c069db7-signed-shortcut-lost
format: 2
title: USDC/WETH pair LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c069db75699ffafc130363620785911a652ad14'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c069db75699ffafc130363620785911a652ad14#code
  copies: 4
  family: 1028b7a404c0cf43073013dd385bcfd0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 122
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x4c069db75699ffafc130363620785911a652ad14'
  has: 5afa1580156118d6573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4c069db75699ffafc130363620785911a652ad14'
  has: 6001600160a01b0381161580159061190c5750886001600160a01b0316816001600160a01b0316145b61195d57
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x4c069db75699ffafc130363620785911a652ad14'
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
  bytecode: '0x4c069db75699ffafc130363620785911a652ad14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4c069db75699ffafc130363620785911a652ad14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: blacklist-read
  bytecode: '0x4c069db75699ffafc130363620785911a652ad14'
  has: 336000908152600c602052604081205460ff1680611b1f5750326000908152600c
  says: the blacklist mapping at slot 12 is read for the caller, then for tx.origin
  for:
  - notes
- id: name
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the LP token's name is Uniswap V2
  for:
  - what
- id: token0
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: token0()(address)
  args: []
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 of the pair is USDC
  for:
  - what
- id: token1
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c069db75699ffafc130363620785911a652ad14'
  is: '4'
  says: the pair holds 4 USDC base units
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c069db75699ffafc130363620785911a652ad14'
  is: '1306116569'
  says: the pair holds 1,306,116,569 wei of WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c069db75699ffafc130363620785911a652ad14'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '4'
  - '1306116569'
  - '1789412831'
  says: the reserves match the balances and last changed at timestamp 1789412831 (2026-09-14)
  for:
  - notes
- id: factory
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: factory()(address)
  args: []
  is: '0x61228be9dd9bb810eeef51ad6edb057685ab5405'
  says: the pair's factory is 0x61228be9...5405
  for:
  - notes
- id: getpair
  call: '0x61228be9dd9bb810eeef51ad6edb057685ab5405'
  fn: getPair(address,address)(address)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x4c069db75699ffafc130363620785911a652ad14'
  says: the factory lists this address as its USDC/WETH pair
  for:
  - notes
- id: pairs
  call: '0x61228be9dd9bb810eeef51ad6edb057685ab5405'
  fn: allPairsLength()(uint256)
  args: []
  is: '1'
  says: the factory has created one pair
  for:
  - notes
- id: fac-admin
  call: '0x61228be9dd9bb810eeef51ad6edb057685ab5405'
  data: '0x83f085b0'
  is: '0x000000000000000000000000d707c949941a362e501a8604a2790ffc478b1a1b'
  says: the factory's admin getter, which the pair's blacklist setter checks, returns 0xd707c949...1a1b
  for:
  - notes
- id: admin-code
  code: '0xd707c949941a362e501a8604a2790ffc478b1a1b'
  is: empty
  says: the factory's admin has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0xd707c949941a362e501a8604a2790ffc478b1a1b'
  is: 2736
  says: the factory's admin has sent 2,736 transactions
  for:
  - notes
- id: supply
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: 1,000 LP units exist
  for:
  - what
- id: zero-holds
  call: '0x4c069db75699ffafc130363620785911a652ad14'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP units sit at the zero address
  for:
  - what
- id: copy-code
  code: '0x5b7e565f7d15f79851c87a3b832387653c1bcf07'
  is: contract
  bytes: 9411
  says: the copy 0x5b7e565f...cf07 has code of the same size
  for:
  - notes
- id: copy-supply
  call: '0x5b7e565f7d15f79851c87a3b832387653c1bcf07'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the copy's LP supply is 1,000 units
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c069db7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the pair checks permit by ECDSA only, with no ERC-1271 path; a holder who moves
    to code loses permit and keeps approve. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero recovered address equal to the owner (rec, cmp, permit-revert); approve needs no signature"
  claims: "10a2abb5715d1901facfda5d715fb7df113592c289bc56c37e577e42f22c2154"
related: []
---

## What happens

This USDC/WETH pair accepts a permit only when an ECDSA signature recovers to the owner named in the call. Its only LP units are 1,000 locked at the zero address; it holds dust. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x4c069db75699ffafc130363620785911a652ad14#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (LP name Uniswap V2, symbol UNI-V2; token0 USDC, token1 WETH; factory 0x61228be9...5405, which has created one pair, this one). permit (0xd505accf) builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner, else it reverts with UniswapV2: INVALID_SIGNATURE, then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The only guards on permit are the caller's deadline and the per-owner nonce; the pair has no pause or upgrade path, so the signed path is open. The code adds a blacklist (selector 0x021b55c6, mapping at slot 12) that the factory's admin 0xd707c949...1a1b sets and that only swap reads (caller or tx.origin); it does not gate permit or approve. At the block the LP supply is 1,000 units, all at the zero address, so no account holds LP today; mint is not gated, so anyone who adds liquidity becomes a holder with both paths. The pair holds 4 USDC base units and 1,306,116,569 wei of WETH, and no ETH; its reserves last changed at timestamp 1789412831 (2026-09-14).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: a guard that closes permit: no pause, owner or setter is on the signed path; the blacklist set through 0x021b55c6 by the factory's admin (0x83f085b0() returns 0xd707c949...1a1b, an account with no code and nonce 2,736) is read only in swap.
- Ruled out: an unused address: the factory lists this address as its USDC/WETH pair (getPair) and the pair's reserves changed on 2026-09-14; no account but the zero address holds LP at the block, which the card states.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: copies: the dossier counts 4 addresses with this code; 0x5b7e565f7d15f79851c87a3b832387653c1bcf07 runs the same code hash (factory 0x73e93375...2f1c, USDC/WETH, LP supply 1,000, reserves 487 USDC units and 230,685,546,895 wei WETH) and is its own row; the other two were not identified here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
