---
id: liquiditygaugev6-271abd6f-signed-shortcut-lost
format: 2
title: Curve gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x271abd6f2871ac107a1015c57647f869be906317'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x271abd6f2871ac107a1015c57647f869be906317#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x271abd6f2871ac107a1015c57647f869be906317'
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
  source: '0x271abd6f2871ac107a1015c57647f869be906317'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x271abd6f2871ac107a1015c57647f869be906317'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: lp
  call: '0x271abd6f2871ac107a1015c57647f869be906317'
  fn: lp_token()(address)
  is: '0xccce05a3d38d1e4870b6c9c3f26657525bbb7a4b'
  says: the gauge's LP token is set, so its constructor ran here
  for:
  - what
- id: supply
  call: '0x271abd6f2871ac107a1015c57647f869be906317'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-271abd6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve LiquidityGaugeV6: permit accepts only ecrecover equal to the owner, beside approve for
    the caller; the gauge is set up, with no gauge tokens at the block. Re-rated from LOW to INFORMATIONAL (PQ-19),
    a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover == owner (ecrecover); approve direct (approve); gauge set up with its LP token (lp); no gauge tokens yet (supply); team named (team)"
  claims: "3b735406b8db7d9415885ee5d61687b33172573c90e84c157e4286dea6a9fe1a"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation. At this block no gauge tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x271abd6f2871ac107a1015c57647f869be906317#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline, builds the EIP-2612 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. No pause, kill flag or other guard sits on this path: is_killed only zeroes CRV emissions in _checkpoint. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails for that owner. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), and increaseAllowance and decreaseAllowance do the same from the caller, so the act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards enough gas; the dossier lists no replay for this code.
- Ruled out: an unused implementation: the constructor ran here, since lp_token is set at the block (check lp), and the address was called twice in the 90 days to the block.
- Ruled out: a signature another party already holds: a permit is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
