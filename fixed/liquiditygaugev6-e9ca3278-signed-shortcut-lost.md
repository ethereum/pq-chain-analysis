---
id: liquiditygaugev6-e9ca3278-signed-shortcut-lost
format: 2
title: Curve gauge permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code; the direct approval stays open, so
  it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once an account takes real code and that a direct approve call still works.
evidence_level: source
checks:
- id: permit-sig
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature and requires it to equal the stated owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: permit then sets the stated owner's allowance and increments the owner's nonce
  for:
  - evidence-1
  - what
- id: approve-def
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a plain external call on this gauge
  for:
  - evidence-2
  - what
- id: approve-set
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271-final
  bytecode: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 selector
  for:
  - evidence-3
- id: erc1271-legacy
  bytecode: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-3
- id: erc1271-note
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  line: 547
  has: Supports smart contract wallets which implement ERC1271
  says: the permit comment claims smart-wallet support the code does not implement
  for:
  - evidence-3
- id: supply
  call: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge held no LP token deposits at the block
  for:
  - what
- id: pool-name
  call: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  fn: name()(string)
  is: Curve.fi cvcrvUSD Gauge Deposit
  says: the gauge's own name reads Curve.fi cvcrvUSD Gauge Deposit
  for:
  - what
- id: not-killed
  call: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: team
  source: '0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the contract header names Curve.Fi as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9ca3278, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: permit''s ecrecover recovery dies
    for a holder whose account takes real code (both ERC-1271 selectors 1626ba7e and 20c13b0b proven absent from
    the runtime code) while a direct approve stays; at block 26438999 the gauge is not killed and holds no deposits
    (supply 0), so nothing is locked; confirmed INFORMATIONAL PQ-19 migration notice, project curve, value 0. No
    corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit's ecrecover recovery dies for a holder whose account takes real code, both ERC-1271 selectors proven absent, direct approve stays, and the gauge is not killed and holds no deposits at the block, so nothing is locked."
  claims: "007cbda9019e79691afc1ea334563036e03ea6fe243e5f9965c394136e22eefa"
related: []
---

## What happens

This cvcrvUSD gauge lets a holder grant an allowance by signature (permit) or by a direct approve call. When a holder's account takes real code, permit's signature check recovers nothing and the permit fails; approve still works, and an EIP-7702 delegation keeps permit working. It held no deposits.

## Evidence

- [permit](https://etherscan.io/address/0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89#code) recovers the signature and requires it to equal the stated owner before it sets the allowance.
- [approve](https://etherscan.io/address/0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89#code) sets the caller's allowance without any signature, so the direct path needs nothing signed.
- The runtime code holds neither ERC-1271 selector, final or legacy ([source](https://etherscan.io/address/0xe9ca32785e192abd1bcf4e9fa0160dc47e93ed89#code)), so permit never accepted smart-wallet signatures despite the code comment.

## Reviewer notes

### Mechanism

permit builds the EIP-2612 digest for the stated owner, spender, value, nonce and deadline, recovers the signature with ecrecover and requires it to equal the stated owner, then sets that owner's allowance and increments the nonce; anyone may submit it, and it is the only place the code calls ecrecover. approve sets the caller's allowance directly with no signature; increaseAllowance and decreaseAllowance work the same way. The code declares an ERC-1271 interface and the permit comment claims smart-wallet support, but nothing calls the interface and neither the final nor the legacy selector appears in the runtime code, so a smart-wallet signature was never accepted here. The gauge's own name reads 'Curve.fi cvcrvUSD Gauge Deposit'. At the block it was not killed and held no LP deposits; the gauge stays open for deposits, so the notice covers holders who deposit, now or later, and then move their account to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A smart-wallet path beside the recovery: the ERC-1271 interface is declared but never called, and neither the final nor the legacy selector is in the runtime code (erc1271-final, erc1271-legacy), so an account with real code could never use permit here; the permit comment claiming support is stale (erc1271-note).
- Ruled out: A signature another party holds and this contract checks later: none. The signature is checked inside the same call that sets the allowance, so this is a notice, not a rechecked-signature finding.
- Ruled out: A fixed gas amount on the recovery: the study's scan marks the single ecrecover swept, with all gas forwarded and no fixed gas amount, so the permit does not fail for everyone under the change; no real-transaction replay is listed for this code.
- Ruled out: A proxy, a delegation or other copies: the address runs its own 10,725-byte verified code and is the only address running it, so no other state matters here.
- Ruled out: A closed path: the gauge is not killed at the block (not-killed) and permit and approve are gated only by their own arguments, so both paths are open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
