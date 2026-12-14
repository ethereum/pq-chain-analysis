---
id: darwinswappair-006b1116-signed-shortcut-lost
format: 2
title: DarwinSwap pool's signed LP-token permit stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x006b11163554ac445353a2c9f30a439314e58be6'
  name: DarwinSwapPair
  project: darwinswap
  code: bytecode
  code_url: https://etherscan.io/address/0x006b11163554ac445353a2c9f30a439314e58be6#code
  copies: 4
  family: 4d85974ef883a1857863226ad2d0c4c9
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell liquidity providers to approve the router directly, not by signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  file: contracts/DarwinSwapERC20.sol
  lines:
  - 84
  - 85
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "DarwinSwap: INVALID_SIGNATURE");'
  says: permit accepts only a signature that ECDSA recovers to the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  file: contracts/DarwinSwapERC20.sol
  line: 76
  has: 'require(deadline >= block.timestamp, "DarwinSwap: EXPIRED");'
  says: permit's only other guard is its deadline
  for:
  - what
- id: permit-entry
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: 5b6103456104dc366004613038565b611f0356
  says: the dispatcher sends permit's selector straight to the permit body, with no modifier before it
  for:
  - what
- id: approve
  source: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  file: contracts/DarwinSwapERC20.sol
  lines:
  - 57
  - 60
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-code
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: 5b60006105413384846122be56
  says: the pool's approve calls the allowance setter with the caller as owner
  for:
  - evidence-2
- id: match
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: 81161580159061217257508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6121d857
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: pair-contract
  source: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  file: contracts/DarwinSwapPair.sol
  line: 13
  has: contract DarwinSwapPair is IDarwinSwapPair, DarwinSwapERC20
  says: the factory's verified source holds the pair contract
  for:
  - name
- id: team
  source: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  file: contracts/DarwinSwapFactory.sol
  line: 11
  has: contract DarwinSwapFactory is IDarwinSwapFactory
  says: the factory that created this pool names DarwinSwap
  for:
  - project
- id: same-code-factory
  bytecode: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  has: a26469706673582212205f76a3eb6b63d4a6bd307c07c0a607f9a9b6ea8e60cc2f6b95899b35f23a1df164736f6c634300080e0033
  says: the verified factory embeds code with the same metadata hash as this pool
  for:
  - evidence-1
  - evidence-2
  - name
- id: same-code-pair
  bytecode: '0x006b11163554ac445353a2c9f30a439314e58be6'
  has: a26469706673582212205f76a3eb6b63d4a6bd307c07c0a607f9a9b6ea8e60cc2f6b95899b35f23a1df164736f6c634300080e0033
  says: this pool's code carries the metadata hash of the pair code in the verified factory
  for:
  - evidence-1
  - evidence-2
  - name
- id: factory
  call: '0x006b11163554ac445353a2c9f30a439314e58be6'
  fn: factory()(address)
  args: []
  is: '0x918bcb801e7a051f737a2ba0da8797eb039f1fab'
  says: the pool's factory is the verified DarwinSwap factory
  for:
  - evidence-1
  - name
  - project
- id: router
  call: '0x006b11163554ac445353a2c9f30a439314e58be6'
  fn: router()(address)
  args: []
  is: '0x2ccc01b6f6230fb6c59218ec4bebae273ce0e517'
  says: the pool's router
  for:
  - what
- id: router-permit
  source: '0x2ccc01b6f6230fb6c59218ec4bebae273ce0e517'
  file: contracts/DarwinSwapRouter.sol
  lines:
  - 273
  - 296
  has: IDarwinSwapERC20(pair).permit(
  says: removeLiquidityWithPermit calls the pool's permit before removing liquidity
  for:
  - action
  - what
- id: token0
  call: '0x006b11163554ac445353a2c9f30a439314e58be6'
  fn: token0()(address)
  args: []
  is: '0xd9780f69180365048527e341af14a7a375b137c1'
  says: token0 is the X token
  for:
  - what
- id: token1
  call: '0x006b11163554ac445353a2c9f30a439314e58be6'
  fn: token1()(address)
  args: []
  is: '0xfa9c94c535d3424c4391d84b9a2ef8d739a444f0'
  says: token1 is the PROFIT token
  for:
  - what
- id: sym0
  call: '0xd9780f69180365048527e341af14a7a375b137c1'
  fn: symbol()(string)
  args: []
  is: X
  says: token0's symbol is X
  for:
  - what
- id: sym1
  call: '0xfa9c94c535d3424c4391d84b9a2ef8d739a444f0'
  fn: symbol()(string)
  args: []
  is: PROFIT
  says: token1's symbol is PROFIT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-006b1116, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DarwinSwap X/PROFIT pool: the LP-token permit accepts only an ECDSA signature from the named holder,
    no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live.
    Refuter agreed; an unchecked sentence on the pool''s library calls was dropped before refuting.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the named owner (DarwinSwapERC20.sol:84-85), deadline its only guard, so the path is live; approve (57-60) does the same act directly; no other card"
  claims: "a25b1ed34b80283ab7e40f2b717c64edafdb1f4819f4c0124d232273c14e1c97"
related: []
---

## What happens

This DarwinSwap X/PROFIT pool takes a signed permit for its LP tokens; its router uses it to remove liquidity in one step. Nothing pauses it; it checks a deadline and an ECDSA signer. A holder whose account takes real code loses it but can still approve; EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x918bcb801e7a051f737a2ba0da8797eb039f1fab#code) in the pool code, verified within its factory, approves only if ECDSA recovers the holder named in it.
- [approve](https://etherscan.io/address/0x918bcb801e7a051f737a2ba0da8797eb039f1fab#code) lets a holder approve a spender itself, with no signature.

## Reviewer notes

### Mechanism

The address has no verified source of its own. Its runtime code carries the metadata hash of the DarwinSwapPair creation code held in its factory 0x918bcb80, whose source is verified on Etherscan; factory() on the pool returns it. DarwinSwapERC20.permit (lines 75-87) checks deadline >= block.timestamp, builds the EIP-712 digest with the holder's nonce, calls ecrecover and requires a non-zero result equal to owner, then sets the allowance. In the bytecode the dispatcher sends d505accf straight to the permit body (offset 0x1f03), whose first guard is the EXPIRED check; the recovery staticcalls precompile 0x01 with all gas (0x20d0-0x20e6) and the owner match is at 0x2138-0x2176. approve (lines 57-60; bytecode 0x534) sets the caller's own allowance. The pool's router 0x2ccc01b6 (DarwinSwapRouter, factory 0x918bcb80) calls permit in removeLiquidityWithPermit (lines 273-296); removeLiquidity after a direct approve does the same act. Under EIP-8151 the recovery returns nothing for a holder with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: erc1271: neither 1626ba7e nor 20c13b0b is in the code, and permit (lines 84-85) has no other branch.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas (GAS before STATICCALL); no replay of this code family is listed; nothing fails with nobody migrating.
- Ruled out: direct-path: approve (lines 57-60) gives the same allowance without a signature.
- Ruled out: wrong-code: the pool bytecode holds the same metadata hash as the pair code inside the verified factory.
- Ruled out: whose: value.usd is 0 (X and PROFIT are unpriced), so whose stays empty; the card makes no claim about holdings or exits.
- Ruled out: unused-implementation / proxy: the pool has its own LP supply (totalSupply 18,101,832,400,079,933,645,242,334,986) and reserves of X and PROFIT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
