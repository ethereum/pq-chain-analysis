---
id: liquiditygaugev6-19d5491d-signed-shortcut-lost
format: 2
title: Curve HEMIETH gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose signer equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: lp
  call: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  fn: symbol()(string)
  is: HEMIETH-gauge
  says: the gauge's token is the HEMIETH gauge deposit
  for:
  - what
- id: supply
  call: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xd9a436d687b04dd5cd3edc3325c9776fba685159'
  fn: balanceOf(address)(uint256)
  args:
  - '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: team
  source: '0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19d5491d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19. Refuter agreed and noted the chain also ties the gauge to Curve (its
    factory registers it; its manager is the admin of Curve DAO''s veCRV and GaugeController). Action reworded to
    tell holders.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: permit accepts only an ecrecover signer equal to the owner (573) with no ERC-1271 call, approve sets the caller's allowance (527), symbol() is HEMIETH-gauge, totalSupply is 0 and the gauge holds none of its LP token, and the verified source names Curve as author (line 6)."
  claims: "ef4f3ad4738142522e2fe0bdb9dc15b89711cf77e0d8ae699174767f5afd3da5"
related: []
---

## What happens

This Curve gauge for HEMIETH lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation. At this block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0x19d5491d91d0f823db5cf3a8fd3d15735562c3a6#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token (HEMIETH) and reward_count is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface is declared and never called.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards enough gas; no replay in the dossier fails.
- Ruled out: an unused implementation: the gauge was built by its constructor (name and lp_token set at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
