---
id: liquiditygaugev6-cae10a75-signed-shortcut-lost
format: 2
title: Curve OETHETH+ gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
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
  source: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: symbol
  call: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  fn: symbol()(string)
  is: OETHETH+-gauge
  says: the gauge's token is the OETHETH+ gauge deposit
  for:
  - what
- id: supply
  call: '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xce439753c8d14423e9d79b519be18e85a452d0cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cae10a75, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — OETHETH+ gauge effectively dormant (supply 0, no LP, no ETH), permit''s
    only recovery is ecrecover-equals-owner with the ERC-1271 interface declared but never called, approve direct,
    all-gas recovery.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs green on the node at block 26438999 and every claim maps to the checks that back it: permit's only recovery is the raw ecrecover-equals-owner assert (LiquidityGaugeV6.vy line 573) with no ERC-1271 path, approve sets the caller's allowance with no signature (line 527), and the gauge is empty at the block (supply 0, 0 LP held), so the PQ-19 migration notice and its INFORMATIONAL severity hold. The empty whose is allowed: value.usd is 0."
  claims: "d09e2af8bdfabebcbc14a53645eceaeac86656befe899f02c29ef2024690d3a3"
related: []
---

## What happens

This Curve gauge for the OETHETH+ pool lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At this block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xcae10a7553acca53ad58c4ec63e3ab6ad6546f71#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token and reward_count is 0; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards all but a 64th of the gas; the dossier lists no replay for this address.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol and lp_token are set at the block) and the study's 90-day read holds one call to it.
- Ruled out: a rechecked signature (the rated pattern beside this notice): permit checks the signature in the same call that sets the allowance; no other party holds it first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
