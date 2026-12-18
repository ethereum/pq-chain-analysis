---
id: liquiditygaugev6-44061658-signed-shortcut-lost
format: 2
title: Curve sUSD/USDC gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks ECDSA only; a holder moving to real code loses it but keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x440616582ad602ba1d6e9f201e697111bb3fb93f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a wallet through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  fn: name()(string)
  is: Curve.fi sUSDUSDC Gauge Deposit
  says: the gauge names itself a Curve.fi gauge
  for:
  - project
  - what
- id: supply
  call: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total deposits are 0
  for:
  - what
- id: lp-held
  call: '0x4164d2e7ae6d8bc0a633412c189088181df969b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: deposit
  source: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  file: LiquidityGaugeV6.vy
  lines:
  - 424
  - 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit is credited to the depositor named in the call
  for:
  - whose
- id: withdraw
  source: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays LP tokens back to the depositor
  for:
  - whose
- id: killed
  call: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: last-use
  logs: '0x440616582ad602ba1d6e9f201e697111bb3fb93f'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301213
  to: 26303213
  count: 1
  says: one SetGaugeManager event in this window, at block 26,302,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44061658, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve LiquidityGaugeV6 permit is ECDSA-only (ERC-1271 declared, never
    called), direct approve open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "74e75264ed071aaa395d1373786cb0a40ce885b7ef28596bceff5bc367629682"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender with an ECDSA permit or by calling approve. Permit is open at the block, but the gauge has no deposits. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x440616582ad602ba1d6e9f201e697111bb3fb93f#code) requires ecrecover to return the owner and asks no ERC-1271 wallet; approve needs no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-578) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance. The docstring says it supports ERC-1271 wallets and an ERC1271 interface is declared (lines 27-28), but no code calls it and the selector 0x1626ba7e is absent from the runtime code. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; approve (line 527) sets the same allowance from msg.sender with no signature. is_killed is false and does not gate permit or deposits. The gauge is not upgradeable. At the block totalSupply is 0 and it holds no LP tokens (0x4164d2e7ae6d8bc0a633412c189088181df969b7), so permit approves nothing of value today; deposits credit the depositor and withdraw pays the caller, so what it would hold is users' LP tokens. The only call in the last 90 days (block 26,302,213) emitted SetGaugeManager from the manager 0x40907540d8a6c65c637785e8f8b742ae6b0b9968.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the interface is declared but never called; selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the Vyper ecrecover builtin forwards the gas it needs; no replay in the dossier fails under EIP-8151.
- Ruled out: a killed flag closing the path: is_killed is false and gates only reward accrual, not permit or deposits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
