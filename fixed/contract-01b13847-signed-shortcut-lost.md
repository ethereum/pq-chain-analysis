---
id: contract-01b13847-signed-shortcut-lost
format: 2
title: QuantoSwap V2 LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x01b138477da8a0ab68dca6039574b4a8c36d19ba#code
  copies: 17
  family: 8f79130a584559ebaa7cadd8a0b93759
  upgradeable: 'no'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  has: 855afa1580156126b4573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561272857508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b61279a57
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'QuantoSwapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with QuantoSwapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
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
  bytecode: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: name()(string)
  args: []
  is: QuantoSwap V2
  says: the LP token's name is QuantoSwap V2
  for:
  - what
- id: token0
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: token0()(address)
  args: []
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 of the pair is USDC
  for:
  - what
- id: token1
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  is: '5449845'
  says: the pair holds 5.449845 USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  is: '5460175'
  says: the pair holds 5.460175 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '5449845'
  - '5460175'
  - '1789755383'
  says: the reserves match the balances and last changed at timestamp 1789755383 (2026-09-18)
  for:
  - notes
- id: last-swap
  logs: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26006121
  to: 26006121
  count: 1
  says: the pair logged a Swap in block 26,006,121
  for:
  - notes
- id: factory
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: factory()(address)
  args: []
  is: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  says: the pair's factory is 0xe185e533...ee70
  for:
  - notes
- id: getpair
  call: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  fn: getPair(address,address)(address)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  says: the factory lists this address as its USDC/USDT pair
  for:
  - notes
- id: pairs
  call: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  fn: allPairsLength()(uint256)
  args: []
  is: '17'
  says: the factory has created 17 pairs
  for:
  - notes
- id: feeto
  call: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  fn: feeTo()(address)
  args: []
  is: '0xa3252a55f8a47f5b135c2bb14a10ead28e81e340'
  says: the factory's fee recipient is 0xa3252a55...e340
  for:
  - notes
- id: feetosetter
  call: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  fn: feeToSetter()(address)
  args: []
  is: '0xa3252a55f8a47f5b135c2bb14a10ead28e81e340'
  says: the same address sets the fee recipient
  for:
  - notes
- id: supply
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: totalSupply()(uint256)
  args: []
  is: '5453361'
  says: 5,453,361 LP units exist
  for:
  - notes
- id: lp-feeto
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3252a55f8a47f5b135c2bb14a10ead28e81e340'
  is: '3293903'
  says: the fee recipient holds 3,293,903 LP units (60%)
  for:
  - notes
- id: feeto-code
  code: '0xa3252a55f8a47f5b135c2bb14a10ead28e81e340'
  is: empty
  says: the fee recipient has no code
  for:
  - notes
- id: zero-holds
  call: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units sit at the zero address
  for:
  - notes
- id: permit-tx
  tx: '0x971b01443ce46709649d87567f5dd5cd1ff36373a6f99c6f7a444dceb5c101b3'
  to: '0xa94a5eeae5e9c2b588403f6836acc5a4b5e943a4'
  ok: true
  says: a holder's removeLiquidityWithPermit call to the router succeeded
  for:
  - evidence-2
- id: permit-approval
  logs: '0x01b138477da8a0ab68dca6039574b4a8c36d19ba'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 19844117
  to: 19844117
  min: 1
  says: the pair logged an Approval in that transaction's block, the permit's allowance
  for:
  - evidence-2
- id: router-factory
  call: '0xa94a5eeae5e9c2b588403f6836acc5a4b5e943a4'
  fn: factory()(address)
  args: []
  is: '0xe185e5335d68c2a18564b4b43bdf4ed86337ee70'
  says: the router belongs to this pair's factory
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01b13847, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: QuantoSwap V2 USDC/USDT pair (unverified, bytecode): permit accepts only the owner''s ECDSA signature,
    no ERC-1271; approve works without one. Live pair (last swap block 26,006,121), holds about 5.45 USDC and 5.46
    USDT; a real removeLiquidityWithPermit tx cited. Candidate: whose the LP is stays a question. PQ-19, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: QuantoSwap V2 USDC/USDT pair (unverified, bytecode): permit accepts only the owner's ECDSA signature, no ERC-1271; approve works without one. Live pair (last swap block 26,006,121), holds about 5.4..."
  claims: "ffa24859e25fd3ad78c9b2d9cb4ee85a5380efec4de8476996ff906e977cb3b8"
related: []
---

## What happens

This QuantoSwap V2 pair (USDC/USDT, about 5.45 of each held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x01b138477da8a0ab68dca6039574b4a8c36d19ba#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [A holder removed liquidity with a signed permit](https://etherscan.io/tx/0x971b01443ce46709649d87567f5dd5cd1ff36373a6f99c6f7a444dceb5c101b3) through the pair's router.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name QuantoSwap V2, symbol QNS-V2; token0 USDC, token1 USDT; factory 0xe185e5335d68c2a18564b4b43bdf4ed86337ee70, 17 pairs). permit (0xd505accf) checks the deadline ('QuantoSwapV2: EXPIRED'), builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner, else 'QuantoSwapV2: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The pair has no owner and no upgrade path. At the block it holds 5.449845 USDC and 5.460175 USDT, equal to its reserves, and no ETH; its reserves last changed at timestamp 1789755383 (2026-09-18) by a swap. Of 5,453,361 LP units, 3,293,903 (60%) sit with the factory's fee recipient 0xa3252a55...e340, which is also the factory's feeToSetter and has no code, and 1,000 at the zero address. Router 0xa94a5eea...43a4, whose factory is this pair's factory, used permit in transaction 0x971b0144 (block 19,844,117): removeLiquidityWithPermit for USDC/USDT, with an Approval logged by this pair.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: an unused address: the pair holds USDC and USDT, its reserves changed on 2026-09-18 (a Swap logged at block 26,006,121), and it is the factory's USDC/USDT pair (getPair).
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: copies: the code has 16 other addresses and the factory has created 17 pairs; each address is its own card and none was read here.
- Ruled out: a guard that closes permit: the code has no pause, owner or setter on the signed path; only the deadline and per-owner nonce apply, so the path is open.

### Questions

- Who holds the 2,158,458 LP units (about 40%) that are neither with the fee recipient 0xa3252a55...e340 nor at the zero address? Reading the pair's LP Transfer logs from its creation would settle whose (users, operator or mixed); I could not scan logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
