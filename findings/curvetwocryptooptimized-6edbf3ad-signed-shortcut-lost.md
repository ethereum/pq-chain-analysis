---
id: curvetwocryptooptimized-6edbf3ad-signed-shortcut-lost
format: 2
title: LMDA/ETH pool tokens lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x6edbf3ada7b6d9524c3248955538d573aae449cf#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holder's own account once that account takes real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: the only guards before the recovery are a non-zero owner and the deadline
  for:
  - evidence-1
- id: approve
  source: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1351
  - 1363
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: author
  source: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 5
  - 8
  has: '@notice A Curve AMM pool for 2 unpegged assets'
  says: the source describes the contract as a Curve AMM pool
  for:
  - what
- id: pool-name
  call: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  fn: name()(string)
  args: []
  is: LMDA/ETH
  says: the pool token is named LMDA/ETH
  for:
  - what
- id: coin0
  call: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: coin 0 is WETH
  for:
  - what
- id: coin1
  call: '0xb78cd5a40b4d28e70bd219f53605f3f26487fec4'
  fn: symbol()(string)
  args: []
  is: LMDA
  says: coin 1's symbol is LMDA
  for:
  - what
- id: supply
  call: '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
- id: bal0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  is: 0
  says: the pool holds no WETH
  for:
  - what
- id: bal1
  call: '0xb78cd5a40b4d28e70bd219f53605f3f26487fec4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6edbf3ada7b6d9524c3248955538d573aae449cf'
  is: 0
  says: the pool holds no LMDA
  for:
  - what
- id: coin0-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  args: []
  is: WETH
  says: coin 0's symbol is WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6edbf3ad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Curve LMDA/WETH pool share permit ECDSA-only (line 1406), approve open; empty,
    add_liquidity can mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: curvetwocryptooptimized-6edbf3ad-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "a8f8678468ade8a6d3ad25dc8c9dfacbc8cc29c8aedcc10ca53138229fdb0f1a"
related: []
---

## What happens

This Curve LMDA/WETH pool is its own LP token; permit grants an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. No pool tokens exist at this block and the pool holds none of its coins.

## Evidence

- [permit](https://etherscan.io/address/0x6edbf3ada7b6d9524c3248955538d573aae449cf#code) requires ecrecover(digest, v, r, s) == _owner and asks no ERC-1271.
- [approve](https://etherscan.io/address/0x6edbf3ada7b6d9524c3248955538d573aae449cf#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) asserts _owner is not zero and block.timestamp <= _deadline, builds the EIP-712 digest with the owner's nonce, asserts ecrecover(digest, v, r, s) == _owner, bumps the nonce and calls _approve. There is no pause flag, role or ERC-1271 branch on this path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assertion fails; an EIP-7702 delegation still recovers. approve (lines 1351-1362) sets msg.sender's allowance directly, so a holder with real code keeps the same act. At block 26,438,999 totalSupply is 0, so no holder has anything to permit today; add_liquidity can mint new LP tokens to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with _owner only (line 1406).
- Ruled out: a rated issue: the recovery is the Vyper ecrecover builtin with no constant gas in the source, and no transaction called the pool in the 90 days to the block per the dossier.
- Ruled out: a closed path: permit has no pause or kill flag; add_liquidity can mint LP tokens at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
