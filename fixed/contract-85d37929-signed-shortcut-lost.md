---
id: contract-85d37929-signed-shortcut-lost
format: 2
title: HiSwap Token LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  code: bytecode
  code_url: https://etherscan.io/address/0x85d3792973c02d26b731d0406366d76d5bd683a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18393
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  has: 855afa158015611cf2573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  has: 811615801590611d6d57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611dd857
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'HiSwap: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with HiSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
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
  bytecode: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: name()(string)
  args: []
  is: HiSwap Token
  says: the LP token's name is HiSwap Token
  for:
  - what
- id: token0
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: token1()(address)
  args: []
  is: '0xcc573dcde9a25e7094980c349d3997dc1c57eb79'
  says: token1 of the pair is 0xcc573dcd...eb79
  for:
  - what
- id: t1-sym
  call: '0xcc573dcde9a25e7094980c349d3997dc1c57eb79'
  fn: symbol()(string)
  args: []
  is: hiswap
  says: token1's symbol is hiswap
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  is: '10192673828179018794'
  says: the pair holds 10.19 WETH
  for:
  - what
- id: hiswap
  call: '0xcc573dcde9a25e7094980c349d3997dc1c57eb79'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  is: '93631576943622734773570'
  says: the pair holds about 93,631.58 hiswap
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '10192673828179018794'
  - '93631576943622734773570'
  - '1739483291'
  says: the reserves last changed at timestamp 1739483291 (2025-02-13)
  for:
  - what
- id: reserves-later
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '10192673828179018794'
  - '93631576943622734773570'
  - '1739483291'
  at: 26538999
  says: the reserves are unchanged at block 26,538,999
  for:
  - what
- id: last-swap
  logs: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 21840338
  to: 21840338
  count: 1
  says: the pair logged one Swap in block 21,840,338, the block of its last reserve update
  for:
  - notes
- id: supply
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: totalSupply()(uint256)
  args: []
  is: '952635382971289899277'
  says: the LP token supply is about 952.64 tokens
  for:
  - notes
- id: zero-holds
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - notes
- id: self-lp
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - notes
- id: factory
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: factory()(address)
  args: []
  is: '0x3d5ffe355fed263884bdd8dbfa57a931fd288752'
  says: the pair's factory is 0x3d5ffe35...8752
  for:
  - notes
- id: pairs
  call: '0x3d5ffe355fed263884bdd8dbfa57a931fd288752'
  fn: allPairsLength()(uint256)
  args: []
  is: '8'
  says: the factory has created 8 pairs
  for:
  - notes
- id: feeto
  call: '0x3d5ffe355fed263884bdd8dbfa57a931fd288752'
  fn: feeTo()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the factory has no fee recipient
  for:
  - notes
- id: lp-top
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e1a23673258d8200733808014ed300cbc4d76cc'
  is: '660509022727794035050'
  says: 0x8e1a...76cc holds 660.51 of the 952.64 LP tokens (69%)
  for:
  - whose
- id: top-eoa
  code: '0x8e1a23673258d8200733808014ed300cbc4d76cc'
  is: empty
  says: the largest LP holder has no code
  for:
  - whose
- id: lp-second
  call: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09ba8173cdac86ef5c39bfa2369d20eab4817e27'
  is: '131277400302386773829'
  says: 0x09ba...7e27 holds 131.28 LP tokens (14%)
  for:
  - whose
- id: second-eoa
  code: '0x09ba8173cdac86ef5c39bfa2369d20eab4817e27'
  is: empty
  says: the second LP holder has no code
  for:
  - whose
- id: first-mint
  logs: '0x85d3792973c02d26b731d0406366d76d5bd683a4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 10763111
  to: 10763111
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000008e1a23673258d8200733808014ed300cbc4d76cc'
  count: 1
  says: the first LP tokens were minted to 0x8e1a...76cc in the pair's creation block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85d37929, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: established, not ''not established''. Write: ''LP holders: 22 accounts, none with code;
    0x8e1a...76cc, which created the pair and added its first liquidity, holds 660.51 of 952.64 LP (69%), 0x09ba...7e27
    holds 131.28 (14%). The last LP transfer found is in block 11,625,965 (2021-01-10).'' Back it with the lp-top,
    top-eoa, lp-second, second-eoa and first-mint checks (for: whose). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (HiSwap Token pair WETH/hiswap, richest copy in use of the retired HiSwap
    pair). permit requires a nonzero recovery equal to the named owner (no ERC-1271) beside approve. 10.19 WETH;
    reserves last changed 2025-02-13 (dormant). LP with 22 accounts without code, 69% with the pair''s creator (users).
    INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter objected that whose could be established; the
    reader set it to users with the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

This HiSwap Token pair (WETH/hiswap, 10.19 WETH held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2025-02-13.

## Evidence

- [Runtime code](https://etherscan.io/address/0x85d3792973c02d26b731d0406366d76d5bd683a4#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name HiSwap Token, symbol HI-V1; token0 WETH, token1 hiswap 0xcc573dcde9a25e7094980c349d3997dc1c57eb79; factory 0x3d5ffe355fed263884bdd8dbfa57a931fd288752, 8 pairs, feeTo zero), read from its bytecode with a decompiler's output as a lead. permit (0xd505accf) checks the deadline ('HiSwap: EXPIRED'), increments nonces[owner], builds the EIP-712 digest and recovers it with the precompile given all gas but 1/64 (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner, else 'HiSwap: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance. Neither ERC-1271 selector is in the code. The pair has no owner and no upgrade path. At the block it holds 10.192673828179018794 WETH and 93,631.58 hiswap; 952.64 LP tokens exist, of which 1,000 units sit at the zero address and none at the pair; the factory's fee recipient is zero. The last Swap was at block 21,840,338 (2025-02-13), the block of its last reserve update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; no replay is listed.
- Ruled out: an unused address: it holds 10.19 WETH and its LP supply sits with accounts other than the zero address and the pair; it is a dormant pair (reserves unchanged through block 26,538,999) that anyone can trade with or add to.
- Ruled out: copies: the retired HiSwap pair 0xbbca1abc5e200e0cf8d8bb9d996480b257cfb4b1 (WETH/MIS, whole supply at the zero address) was removed in this review and this row carries the code's card; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: whose: a refuter's scan of the LP Transfer logs from creation (block 10,763,111) found 22 holders, none with code; 0x8e1a...76cc, which created the pair and added its first liquidity, holds 660.51 of 952.64 LP (69%), 0x09ba...7e27 holds 131.28 (14%); the last LP transfer found is in block 11,625,965 (2021-01-10). The LP sits with accounts without code; nothing shows the pair's creator is the HiSwap team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
