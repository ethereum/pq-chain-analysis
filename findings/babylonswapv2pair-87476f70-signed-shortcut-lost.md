---
id: babylonswapv2pair-87476f70-signed-shortcut-lost
format: 2
title: BabylonSwap pool's signed LP-token permit stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87476f7074acf6a068eb9222e952123e56343d95'
  name: BabylonSwapV2Pair
  project: babylonswap
  code: bytecode
  code_url: https://etherscan.io/address/0x87476f7074acf6a068eb9222e952123e56343d95#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 88
  basis: held
activity:
  txs_90d: 189
impact: liveness
action: Tell liquidity providers to approve the router directly, not by signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xaca21d210305754e8d085e3de5f0be833020b819'
  file: BabylonSwapFactory.sol
  lines:
  - 342
  - 343
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''BabylonSwapV2: INVALID_SIGNATURE'');'
  says: permit accepts only a signature that ECDSA recovers to the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xaca21d210305754e8d085e3de5f0be833020b819'
  file: BabylonSwapFactory.sol
  line: 334
  has: 'require(deadline >= block.timestamp, ''BabylonSwapV2: EXPIRED'');'
  says: permit's only other guard is its deadline
  for:
  - what
- id: approve
  source: '0xaca21d210305754e8d085e3de5f0be833020b819'
  file: BabylonSwapFactory.sol
  lines:
  - 315
  - 318
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair-contract
  source: '0xaca21d210305754e8d085e3de5f0be833020b819'
  file: BabylonSwapFactory.sol
  line: 434
  has: contract BabylonSwapV2Pair is BabylonSwapV2ERC20
  says: the factory's verified source holds the pair contract
  for:
  - name
- id: team
  source: '0xaca21d210305754e8d085e3de5f0be833020b819'
  file: BabylonSwapFactory.sol
  line: 643
  has: contract BabylonSwapFactory is IBabylonSwapV2Factory
  says: the factory that created this pool names BabylonSwap
  for:
  - project
- id: same-code-factory
  bytecode: '0xaca21d210305754e8d085e3de5f0be833020b819'
  has: a2646970667358221220c7da79e3e6c9faf3e2bb8c69f4331d25008c89e22b0bbeba0ba774cf1ba7e8fe64736f6c634300060c0033
  says: the verified factory embeds code with the same metadata hash as this pool
  for:
  - evidence-1
  - evidence-2
  - name
- id: same-code-pair
  bytecode: '0x87476f7074acf6a068eb9222e952123e56343d95'
  has: a2646970667358221220c7da79e3e6c9faf3e2bb8c69f4331d25008c89e22b0bbeba0ba774cf1ba7e8fe64736f6c634300060c0033
  says: this pool's code carries the metadata hash of the pair code in the verified factory
  for:
  - evidence-1
  - evidence-2
  - name
- id: factory
  call: '0x87476f7074acf6a068eb9222e952123e56343d95'
  fn: factory()(address)
  args: []
  is: '0xaca21d210305754e8d085e3de5f0be833020b819'
  says: the pool's factory is the verified BabylonSwap factory
  for:
  - evidence-1
  - name
  - project
- id: router
  call: '0x87476f7074acf6a068eb9222e952123e56343d95'
  fn: router()(address)
  args: []
  is: '0x019a08931ea36b7e23f5e25ae514386617ab6f2c'
  says: the pool's router
  for:
  - what
- id: router-permit
  source: '0x019a08931ea36b7e23f5e25ae514386617ab6f2c'
  file: BabylonSwapRouterV3.sol
  lines:
  - 612
  - 625
  has: IBabylonSwapV2Pair(pair).permit(msg.sender, address(this), value, deadline, v, r, s);
  says: removeLiquidityWithPermit calls the pool's permit before removing liquidity
  for:
  - action
  - what
- id: tokens0
  call: '0x87476f7074acf6a068eb9222e952123e56343d95'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: tokens1
  call: '0x87476f7074acf6a068eb9222e952123e56343d95'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87476f70, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; pool code matches the verified factory, permit live beside approve.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (factory source 333-345) has only a deadline and ecrecover==owner, no pause or ERC-1271; approve (315-318) is the direct path; router 612-625 calls permit; path live"
  claims: "dec2c3beeee79aff969e35d74385709e436cef28f11f07a989bcfe08b330ea2c"
related: []
---

## What happens

This BabylonSwap WETH/USDT pool takes a signed permit for its LP tokens; the router uses it to remove liquidity in one step. Nothing pauses it; it checks a deadline and an ECDSA signer. A holder whose account takes real code loses it but can still approve; EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xaca21d210305754e8d085e3de5f0be833020b819#code) in the pool code, verified within its factory, approves only if ECDSA recovers the holder named in it.
- [approve](https://etherscan.io/address/0xaca21d210305754e8d085e3de5f0be833020b819#code) lets a holder approve a spender itself, with no signature.

## Reviewer notes

### Mechanism

The address has no verified source of its own. Its runtime code, metadata hash included, sits verbatim in the runtime code of its factory 0xaca21d21 (it holds the pair's creation code), whose source is verified on Sourcify and Etherscan; factory() on the pool returns that factory. BabylonSwapV2ERC20.permit (lines 333-345) checks deadline >= block.timestamp, builds the EIP-712 digest with the holder's nonce, calls ecrecover and requires a non-zero result equal to owner, then sets the allowance. It has no pause, no ERC-1271 branch and no other guard. approve (lines 315-318) sets the caller's allowance directly. The pool's router 0x019a0893 calls permit in removeLiquidityWithPermit (router lines 612-625); removeLiquidity after a direct approve does the same act. The factory's pause flag (false at the block) only changes the lock fee in mint and burn.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: permit has none (lines 342-343), so a holder with real code cannot use it.
- Ruled out: breaks-by-itself: the recovery is Solidity's ecrecover, which forwards all gas; no replay of this code is listed; nothing fails with nobody migrating.
- Ruled out: direct-path: approve (lines 315-318) gives the same allowance without a signature.
- Ruled out: unused-implementation / proxy: the address is a pair created by its factory with its own reserves (getReserves non-zero), not an implementation; the EIP-1967 reads show no proxy.
- Ruled out: whose: the WETH and USDT reserves belong to LP holders; who holds the LP tokens beyond the dead address (2,561,737,688 of 1,024,695,076,595 units) needs logs, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
