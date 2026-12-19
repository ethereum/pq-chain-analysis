---
id: liquiditygaugev6-b341f2d7-signed-shortcut-lost
format: 2
title: 'Curve yn-RWA gauge: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves to real code; that holder still approves by a direct call; nothing
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 115
impact: liveness
action: Tell gauge holders to use approve instead of permit once their account takes real code; 7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the token holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: before the signature, permit checks only a non-zero owner and the deadline
  for:
  - what
- id: permit-sets
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
  - whose
- id: approve
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: author
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
  - what
- id: gauge-name
  call: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  fn: name()(string)
  is: Curve.fi yn-RWA/USD Gauge Deposit
  says: the gauge is the yn-RWA/USD pool's gauge
  for:
  - what
- id: not-killed
  call: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
- id: full-gas
  bytecode: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  has: 1626ba7e
  absent: true
  says: the code never calls isValidSignature
  for:
  - evidence-1
  - what
- id: deposit-pull
  source: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - what
  - whose
- id: lp-token
  call: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  fn: lp_token()(address)
  is: '0xFFd3b4D343A8964a5C3c1caAc20f319C41A97BFF'
  says: the gauge's LP token is the yn-RWA/USD pool
  for:
  - evidence-3
  - what
- id: lp-held
  call: '0xffd3b4d343a8964a5c3c1caac20f319c41a97bff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  is: '251443515002885911557926'
  says: the gauge holds 251,443.52 yn-RWA/USD LP tokens (18 decimals)
  for:
  - evidence-3
  - what
  - whose
- id: lp-supply
  call: '0xffd3b4d343a8964a5c3c1caac20f319c41a97bff'
  fn: totalSupply()(uint256)
  is: '276062298983546332888341'
  says: the pool's LP supply is 276,062.30 tokens; the gauge holds 91.1% of it
  for:
  - evidence-3
- id: rwa-coin
  call: '0xffd3b4d343a8964a5c3c1caac20f319c41a97bff'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0x01Ba69727E2860b37bc1a2bd56999c1aFb4C15D8'
  says: coin 0 of the pool is ynRWAx (18 decimals)
  for:
  - what
- id: usd-coin
  call: '0xffd3b4d343a8964a5c3c1caac20f319c41a97bff'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0x3DB228FE836D99Ccb25Ec4dfdC80ED6d2CDdCB4b'
  says: coin 1 of the pool is ynUSDx (18 decimals)
  for:
  - what
- id: lp-withdraw
  call: '0xffd3b4d343a8964a5c3c1caac20f319c41a97bff'
  fn: remove_liquidity(uint256,uint256[])(uint256[])
  args:
  - '251443515002885911557926'
  - - '0'
    - '0'
  from: '0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f'
  is:
  - '159827674570224896984338'
  - '87060812140962381116200'
  says: withdrawn in the pool's proportions, the gauge's LP returns 159,827.67 ynRWAx and 87,060.81 ynUSDx
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b341f2d7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Curve''s yn-RWA/USD gauge LiquidityGaugeV6 0xb341f2d7 accepts permit
    only when ecrecover returns the holder (line 573); despite its docstring (line 547) the code never asks ERC-1271
    (no 1626ba7e in the bytecode), while approve (line 527) sets the same allowance with no signature: PQ-19, INFORMATIONAL.
    Permit is live: no kill or pause flag guards it. The gauge holds 251,443.52 LP tokens of users'' deposits, unpriced
    by the tool. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no 1271 call (LiquidityGaugeV6.vy:573, 1626ba7e absent), approve:527 sets the same allowance; permit has no kill guard, LP amounts match raw 18-dec reads"
  claims: "ce38bb544d24e57efb1f26633129781c944a3ed11a3ad7072ac5baf8cedf469d"
related: []
---

## What happens

This Curve gauge holds users' 251,443 yn-RWA/USD LP tokens, worth about 159,828 ynRWAx and 87,061 ynUSDx. Its permit is live: it checks only the deadline, the holder's nonce and an ECDSA signature that must recover to the holder. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f#code) requires that the ECDSA signature recovers to the token holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xb341f2d7e56524b52e3f7989a2e59366e1e5f18f#code) is not killed and holds 251,443 yn-RWA/USD LP tokens, 91.1% of the pool's supply.

## Reviewer notes

### Mechanism

permit (lines 533-579) asserts _owner is not zero and block.timestamp <= _deadline (lines 558-559), builds the EIP-2612 digest with the holder's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. No pause or kill flag gates permit: is_killed (set by the factory admin through set_killed, lines 752-760) only stops CRV emissions in _checkpoint, and the contract has no upgrade path, so nothing can close or change the signed path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance and decreaseAllowance set the same allowance for msg.sender with no signature. The precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL). State at block 26,438,999: version v6.1.0, is_killed false, totalSupply 251,443.52 tokens equal to the gauge's balance of its LP token 0xFFd3…7BFF (a two-coin pool of ynRWAx and ynUSDx, 18 decimals each).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: the source declares an ERC1271 interface (lines 27-28) and the permit docstring claims support (line 547), but permit never calls isValidSignature and the selector 1626ba7e is absent from the bytecode.
- Ruled out: A fixed gas budget for the precompile: the call passes GAS, so nothing breaks with nobody migrating.
- Ruled out: A signature relied on by others and checked later: permit is checked once in the call that uses it and consumed by the nonce.
- Ruled out: Proxy or unused implementation: no proxy, upgradeable no, and this address has its own deposits (totalSupply 251,443.52 tokens, 115 transactions in 90 days); the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
