---
id: contract-03a1d5e2-signed-shortcut-lost
format: 2
title: Gogoswap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  code: decompiled
  code_url: code/0x3816944da53a0f3c0686ba695539abd56c397435d0badef3700ba53169268e59.sol
  copies: 3
  family: 4476c7fb3851e9115f71eb599946a431
  upgradeable: 'no'
value:
  usd: 1815
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  has: 855afa1580156116c5573d
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  has: 6001600160a01b038116158015906116fb5750886001600160a01b0316816001600160a01b0316145b61174c57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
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
  bytecode: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: name()(string)
  args: []
  is: Gogoswap LP
  says: the token's name is Gogoswap LP
  for:
  - what
- id: token0
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: token0()(address)
  args: []
  is: '0x112fbcef496d0c5ed3cd04c280504688fc3a3202'
  says: token0 of the pair is 0x112fbcef...3202
  for:
  - what
- id: token1
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: bgt-sym
  call: '0x112fbcef496d0c5ed3cd04c280504688fc3a3202'
  fn: symbol()(string)
  args: []
  is: BGT
  says: token0's symbol is BGT
  for:
  - what
- id: factory-pair
  call: '0xe813574889f310878082195b49021bd0442b28b3'
  fn: getPair(address,address)(address)
  args:
  - '0x112fbcef496d0c5ed3cd04c280504688fc3a3202'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  says: the factory lists this address as its BGT/USDT pair
  for:
  - notes
- id: pairs
  call: '0xe813574889f310878082195b49021bd0442b28b3'
  fn: allPairsLength()(uint256)
  args: []
  is: '3'
  says: the factory has created 3 pairs
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  is: '1817137849'
  says: the pair holds 1,817.137849 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '3099200000000'
  - '1817137849'
  - '1630587320'
  says: the reserves last changed at timestamp 1630587320 (2021-09-02)
  for:
  - what
- id: supply
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: totalSupply()(uint256)
  args: []
  is: '75000000000'
  says: the LP token supply is 75,000,000,000 base units
  for:
  - whose
- id: zero-holds
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0xe813574889f310878082195b49021bd0442b28b3'
  fn: feeTo()(address)
  args: []
  is: '0x6daebe8a75ce793d727a5441e2f23952a10583dc'
  says: the factory's fee recipient is 0x6daebe8a...83dc
  for:
  - whose
- id: feeto-lp
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6daebe8a75ce793d727a5441e2f23952a10583dc'
  is: '0'
  says: the fee recipient holds none of the LP tokens
  for:
  - whose
- id: self-lp
  call: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: last-swap
  logs: '0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 13146388
  to: 13146388
  count: 1
  says: the pair logged one Swap in block 13,146,388, the block of its last reserve update
  for:
  - notes
- id: copy-name
  call: '0x530de03355c025a7f08a7fa9f106867dcceabda4'
  fn: name()(string)
  args: []
  is: Gogoswap LP
  says: the copy 0x530de033...bda4 is also named Gogoswap LP
  for:
  - notes
- id: copy-reserves
  call: '0x530de03355c025a7f08a7fa9f106867dcceabda4'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '6505014414168190495'
  - '11737780767'
  - '1794967367'
  says: the copy 0x530de033...bda4 last updated its reserves at timestamp 1794967367 (2026-11-18)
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
- who: r-03a1d5e2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair ''Gogoswap LP'' (BGT/USDT; 3 copies, richest 0x530d...bda4 left to
    the family card): permit sets the allowance only after a nonzero recovery equals the owner, no ERC-1271; approve
    does the same act (simulated from the real holder). One LP holder (no code) besides the zero address; holds
    1,817.14 USDT. Dormant: reserves last changed 2021-09-02 (stored update time proves none after); anyone can
    trade or add liquidity. Re-rated LOW -> INFORMATIONAL PQ-19, liveness, candidate. Refuter agreed with no objection.'
related: []
---

## What happens

This Gogoswap LP pair (BGT/USDT, 1,817.14 USDT held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2021-09-02.

## Evidence

- [Runtime code](https://etherscan.io/address/0x03a1d5e2e3dff709a7b343afcf9abf7e49739c6f#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name Gogoswap LP, symbol GGLP; token0 BGT 0x112fbcef496d0c5ed3cd04c280504688fc3a3202, token1 USDT; factory 0xe813574889f310878082195b49021bd0442b28b3, which lists it as the BGT/USDT pair), read from my own disassembly with the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. It holds 3,099,200,000,000 base units of BGT (8 decimals) and 1,817.137849 USDT; 75,000,000,000 LP units are outstanding, 1,000 at the zero address, none at the factory's fee recipient or at the pair itself. getReserves reports a last update at timestamp 1630587320 (2021-09-02, block 13,146,388, a swap routed into the copy 0x530de033...bda4); anyone can trade or add liquidity again, so the dormant pair can be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An unused address: it holds 1,817.137849 USDT and its LP supply sits with holders other than the zero address, the fee recipient and the pair, so it is in use as a dormant pair; the dossier counts no call to it in the 90 days to the block.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: Copies: 3 addresses run this code, the factory's 3 pairs; the richest, 0x530de03355c025a7f08a7fa9f106867dcceabda4 (also Gogoswap LP), updated its reserves on 2026-11-18; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
