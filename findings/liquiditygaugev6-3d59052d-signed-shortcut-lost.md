---
id: liquiditygaugev6-3d59052d-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3d59052dea0e0ffd9b8a59a6fae13ec037850155#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving your account to real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total supply is 0
  for:
  - what
- id: killed
  call: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: deposit
  source: '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  file: LiquidityGaugeV6.vy
  lines:
  - 405
  - 414
  has: 'def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False):'
  says: deposit checks only a non-zero receiver, not the killed flag
  for:
  - what
- id: lpbal
  call: '0x3bd1017929b43c1414be2aca39892590fba4d6e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d59052dea0e0ffd9b8a59a6fae13ec037850155'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d59052d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "174efc6cb7f9d306242d35f021e3a360180c1bc8eac65fe54961124fe0aecf10"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Permit is live (the gauge is not killed, deposits are open) but unused: no gauge tokens exist and it holds no LP token.

## Evidence

- [permit](https://etherscan.io/address/0x3d59052dea0e0ffd9b8a59a6fae13ec037850155#code) requires the ECDSA-recovered address to equal the owner and never calls ERC-1271.
- [approve](https://etherscan.io/address/0x3d59052dea0e0ffd9b8a59a6fae13ec037850155#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender]. The source declares an ERC1271 interface and its comment claims ERC-1271 support, but permit never calls it and the runtime code has no isValidSignature selector. approve (lines 514-530) sets allowance[msg.sender][_spender] directly. The only guards on permit are a non-zero owner and the deadline. is_killed (false at the block) only sets the CRV rate to zero in _checkpoint (lines 237-247) and gates neither permit nor deposit. totalSupply is 0 at the block: no gauge tokens exist yet, so a permit has nothing to spend today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has only the ecrecover comparison (line 573) and the selector 0x1626ba7e is absent from the runtime code, whose hash matches the dossier's.
- Ruled out: a closed path: is_killed is false and does not gate permit or deposit; permit checks only the owner and the deadline.
- Ruled out: a fixed gas amount: ecrecover is the Vyper builtin, which forwards enough gas; no replay is listed for this code.
- Ruled out: a proxy or implementation: the address runs its own code with its own state (lp_token, manager set), not an unused implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
