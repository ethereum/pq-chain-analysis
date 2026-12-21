---
id: liquiditygaugev6-beb468be-signed-shortcut-lost
format: 2
title: 'Curve eBTCwstETH gauge: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbeb468beb5c72d8b4d4f076f473db398562769ed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge holders to call approve instead of permit once their account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the token holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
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
  source: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
  - what
- id: gauge-name
  call: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  fn: name()(string)
  is: Curve.fi eBTCwstETH Gauge Deposit
  says: the gauge is the eBTCwstETH pool's gauge
  for:
  - what
- id: supply
  call: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - evidence-3
  - what
- id: reward-wsteth
  call: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  fn: reward_tokens(uint256)(address)
  args:
  - '1'
  is: '0x7f39C581F595B53c5cb19bD0b3f8dA6c935E2Ca0'
  says: wstETH is one of the gauge's reward tokens
  for:
  - evidence-3
- id: wsteth-held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  is: '8184446014006771'
  says: the gauge holds 0.00818 wstETH
  for:
  - evidence-3
- id: full-gas
  bytecode: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xbeb468beb5c72d8b4d4f076f473db398562769ed'
  has: 1626ba7e
  absent: true
  says: the code never calls isValidSignature
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-beb468be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve eBTCwstETH gauge: permit accepts only an ECDSA signature recovering to the holder, never
    ERC-1271; approve does the same act directly. PQ-19, INFORMATIONAL from LOW; project curve from @author Curve.Fi.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with the holder (line 573), no 1271; approve direct (line 527); total supply 0; @author Curve.Fi"
  claims: "0156b2554d5ea85aca4cda6616d3e609d81e80e726cd1f01e9a9145cac9bde56"
related: []
---

## What happens

This Curve gauge for the eBTCwstETH pool lets a holder approve a spender of its gauge tokens by signed permit; the signature must recover to the holder. A holder whose account takes real code loses permit and keeps approve. No gauge tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xbeb468beb5c72d8b4d4f076f473db398562769ed#code) requires that the ECDSA signature recovers to the token holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xbeb468beb5c72d8b4d4f076f473db398562769ed#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xbeb468beb5c72d8b4d4f076f473db398562769ed#readContract) has a total supply of zero and holds about 0.0082 wstETH, one of its reward tokens.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-2612 digest with the holder's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. Under EIP-8151 ecrecover returns nothing for an owner with real code, so that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance and decreaseAllowance set the same allowance for msg.sender with no signature. The precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so the higher recovery price breaks nothing with nobody migrating. State at block 26,438,999: totalSupply 0, lp_token 0x94a5…45F1 (eBTCwstETH), the gauge holds none of it; reward_count 3 (stETH, wstETH, BADGER), of which it holds 0.00818 wstETH; version v6.1.0; is_killed false (the factory admin, a contract, can flip it; it does not gate permit or approve).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: the source declares an ERC1271 interface and the docstring claims support, but permit never calls isValidSignature; neither the final (1626ba7e) nor the legacy (20c13b0b) selector is in the bytecode.
- Ruled out: a fixed gas budget for the precompile: the call passes GAS, so nothing breaks with nobody migrating.
- Ruled out: a signature relied on later: permit is checked once and consumed by the nonce; nothing re-verifies it.
- Ruled out: proxy or unused implementation: the address is a factory-deployed gauge with its own state (lp_token set, three reward tokens, one call in the 90 days to the block); no copies of this code are listed.
- Ruled out: whose: with zero gauge supply, it is not established who the 0.0082 wstETH of undistributed rewards belongs to.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
