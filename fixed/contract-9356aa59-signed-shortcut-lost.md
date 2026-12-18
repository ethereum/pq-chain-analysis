---
id: contract-9356aa59-signed-shortcut-lost
format: 2
title: Miniswap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9356aa59443470badd93ae888108872c85a98e06'
  code: bytecode
  code_url: https://etherscan.io/address/0x9356aa59443470badd93ae888108872c85a98e06#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10613
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x9356aa59443470badd93ae888108872c85a98e06'
  has: 855afa1580156116d6573d
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9356aa59443470badd93ae888108872c85a98e06'
  has: 6001600160a01b0381161580159061170c5750886001600160a01b0316816001600160a01b0316145b61175d57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'MiniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with MiniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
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
  bytecode: '0x9356aa59443470badd93ae888108872c85a98e06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9356aa59443470badd93ae888108872c85a98e06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: name()(string)
  args: []
  is: Miniswap LP V2
  says: the token's name is Miniswap LP V2
  for:
  - what
- id: token0
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: token0()(address)
  args: []
  is: '0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb'
  says: token0 of the pair is 0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb
  for:
  - what
- id: token1
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: hdot-sym
  call: '0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb'
  fn: symbol()(string)
  args: []
  is: HDOT
  says: token0's symbol is HDOT
  for:
  - what
- id: factory-pair
  call: '0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e'
  fn: getPair(address,address)(address)
  args:
  - '0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x9356aa59443470badd93ae888108872c85a98e06'
  says: the factory lists this address as its HDOT/USDT pair
  for:
  - notes
- id: pairs
  call: '0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e'
  fn: allPairsLength()(uint256)
  args: []
  is: '49'
  says: the factory has created 49 pairs
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9356aa59443470badd93ae888108872c85a98e06'
  is: '10623737761'
  says: the pair holds 10,623.737761 USDT
  for:
  - what
- id: hdot
  call: '0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9356aa59443470badd93ae888108872c85a98e06'
  is: '1013305259497507624713'
  says: the pair holds 1,013.31 HDOT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9356aa59443470badd93ae888108872c85a98e06'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1013305259497507624713'
  - '10623737761'
  - '1792876751'
  says: the reserves last changed at timestamp 1792876751 (2026-10-24)
  for:
  - evidence-2
  - what
- id: supply
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: totalSupply()(uint256)
  args: []
  is: '3261233918345598'
  says: the LP token supply is 3,261,233,918,345,598 base units
  for:
  - whose
- id: zero-holds
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e'
  fn: feeTo()(address)
  args: []
  is: '0xe7847cc97188f9805d8bf5a12f87c19a9dc4dd52'
  says: the factory's fee recipient is 0xe7847cc97188f9805d8bf5a12f87c19a9dc4dd52
  for:
  - whose
- id: feeto-lp
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe7847cc97188f9805d8bf5a12f87c19a9dc4dd52'
  is: '17561923894097'
  says: the fee recipient holds about 0.5% of the LP supply
  for:
  - whose
- id: self-lp
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9356aa59443470badd93ae888108872c85a98e06'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: last-swap
  logs: '0x9356aa59443470badd93ae888108872c85a98e06'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26265156
  to: 26265156
  count: 1
  says: the pair logged one Swap in block 26,265,156, the block of its last reserve update
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x67eb4f8203ebbc67efd9d55ed48d6a9537e595acbce354679b1e61be78bb052d'
  to: '0xccc88a9d1b4ed6b0eaba998850414b24f1c315be'
  ok: true
  says: the swap transaction of 2026-10-24 succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9356aa59, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (richest Miniswap LP V2 pair in use, carrying the family''s card after the
    retired 0xbad1...266f was removed). permit requires a nonzero recovery equal to the named owner (no ERC-1271)
    beside approve. HDOT/USDT, 10,623.74 USDT, reserves last changed 2026-10-24; LP mostly in a staking contract
    of early minters (users). INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter agreed with no objection.'
related: []
---

## What happens

This Miniswap LP V2 pair (HDOT/USDT, 10,623.74 USDT held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-10-24.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9356aa59443470badd93ae888108872c85a98e06#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [A swap on 2026-10-24](https://etherscan.io/tx/0x67eb4f8203ebbc67efd9d55ed48d6a9537e595acbce354679b1e61be78bb052d) through this pair is its last reserve update.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name Miniswap LP V2, symbol MINI LP V2; token0 HDOT 0x9ffc3bcde7b68c46a6dc34f0718009925c1867cb, token1 USDT; factory 0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e, which lists it as the HDOT/USDT pair among 49 pairs), read from the runtime bytes. permit (0xd505accf) builds the EIP-712 digest with the standard Permit typehash and nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'MiniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. It holds 1,013.305259497507624713 HDOT and 10,623.737761 USDT; of 3,261,233,918,345,598 LP units, 1,000 sit at the zero address, 17,561,923,894,097 with the factory's fee recipient 0xe7847cc97188f9805d8bf5a12f87c19a9dc4dd52 and none with the pair; the rest is with other holders. The stored reserve timestamp 1792876751 (2026-10-24) is that of the swap at block 26,265,156, so no reserve change came after it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused address: it holds 10,623.737761 USDT, its LP supply sits mostly with holders other than the zero address, the fee recipient and the pair, and its reserves changed on 2026-10-24, within the 90 days to the block.
- Ruled out: an ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: copies: the retired copy 0xbad14c5d13211547339e7f428f5ca9d9999c266f (same code, same factory) was removed in this review; this pair carries the code's card; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
