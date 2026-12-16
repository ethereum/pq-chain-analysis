---
id: liquiditygaugev6-74770838-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses permit, and approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x74770838d86fe45cc86c1edb22089dec349d8210#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell gauge depositors to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA signer to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.nonces[_owner] = nonce + 1
  says: a valid permit sets the allowance and uses up the owner's nonce
  for:
  - evidence-1
  - what
- id: approve
  source: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: increase
  source: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  file: LiquidityGaugeV6.vy
  line: 593
  has: self.allowance[msg.sender][_spender] = allowance
  says: increaseAllowance raises the caller's allowance with no signature
  for:
  - what
- id: team
  source: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: lp
  call: '0x74770838d86fe45cc86c1edb22089dec349d8210'
  fn: lp_token()(address)
  is: '0xf980b4a4194694913af231de69ab4593f5e0fcdc'
  says: the gauge was set up with an LP token to deposit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74770838, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve LiquidityGaugeV6: permit accepts only the owner''s ECDSA signature; approve and increaseAllowance
    stay direct; LP token set. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed after one read. Correction by the reader: one sentence was shortened to fit the length limit; no claim
    changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to be the owner (ecdsa, permit); approve is direct (approve); team from the source line (team)"
  claims: "5582559dc08520465d292f7a079d02afddfcdfa057e39284890cbe88ef7330d4"
related: []
---

## What happens

This Curve gauge lets a depositor allow a spender by a direct approve call or a signed permit. Permit accepts only an ECDSA signature of the owner, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve and increaseAllowance stay open to that holder.

## Evidence

- [permit](https://etherscan.io/address/0x74770838d86fe45cc86c1edb22089dec349d8210#code) requires the ECDSA signer to be the owner and never asks the owner's account.
- [approve](https://etherscan.io/address/0x74770838d86fe45cc86c1edb22089dec349d8210#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the owner is not zero and the deadline, builds the EIP-712 digest with the owner's nonce, and asserts that ecrecover of it equals _owner (line 573); it then sets the allowance and bumps the nonce. No ERC-1271 call is made on this path, although an ERC1271 interface is declared (line 28) and a comment claims support (line 547). approve (lines 514-530) and increaseAllowance (lines 583-597) set the allowance of msg.sender directly. The only guards on permit are the zero owner, the deadline and the nonce; is_killed affects only reward accounting, not permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the interface is declared but never called; permit uses ecrecover only (line 573).
- Ruled out: a fixed gas amount to the recovery: Vyper's ecrecover forwards the available gas, and the scan records no gas constant for this code.
- Ruled out: a pause or kill that closes permit: set_killed changes reward accounting only, and permit reads no flag.
- Ruled out: a signature checked later by another party: the permit is used in the same call that checks it, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
