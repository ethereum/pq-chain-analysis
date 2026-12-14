---
id: liquiditygaugev6-3e9a9754-signed-shortcut-lost
format: 2
title: Curve gauge permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost, and only for holders who move to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3e9a975476392575a7f269f99776cb7ee554c68d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve or increaseAllowance from the account itself after moving it to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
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
  source: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  file: LiquidityGaugeV6.vy
  line: 583
  has: 'def increaseAllowance(_spender: address, _added_value: uint256) -> bool:'
  says: increaseAllowance is a second direct way to grant an allowance
  for:
  - action
- id: deposit
  source: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's pool tokens into the gauge
  for:
  - what
  - whose
- id: withdraw
  source: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns pool tokens to the depositor
  for:
  - whose
- id: supply
  call: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token supply is 0
  for:
  - what
- id: killed
  call: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: lpbal
  call: '0xb85d5b8886b42550a97a933ba28c4a58063022c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  is: '0'
  says: the gauge holds 0 of its pool token
  for:
  - what
- id: mgr
  logs: '0x3e9a975476392575a7f269f99776cb7ee554c68d'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: one SetGaugeManager event in block 26,302,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e9a9754, the row's refuter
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
  claims: "7fcee5da85289c26f2f23acf45f8de831b7f11a0b15168f05f07e364393c8839"
related: []
---

## What happens

This Curve gauge holds users' pool tokens; holders approve spenders by ECDSA permit or by approve. Permit is open and the gauge not killed, but no gauge tokens exist and it holds no pool tokens at this block. Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3e9a975476392575a7f269f99776cb7ee554c68d#code) requires ecrecover of the signature to equal the owner and asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0x3e9a975476392575a7f269f99776cb7ee554c68d#code) sets the allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. There is no code-size branch and no ERC-1271 call: the ERC1271 interface is declared and the docstring claims support, but the runtime code holds no isValidSignature selector. approve (line 527) and increaseAllowance (line 583) set the caller's allowance directly. is_killed only zeroes CRV emissions in _checkpoint; it gates neither deposits nor permit, and is false at the block. totalSupply is 0 and the gauge holds none of its pool token, so no allowance granted today moves anything.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code, so the docstring's claim of ERC-1271 support is not in the compiled code.
- Ruled out: a check that breaks by itself: the recovery goes through the precompile with all gas, no fixed gas amount; the scanner found no replays for this code.
- Ruled out: a signature another party already holds and acts on later: a permit takes effect at once, so this is a notice, not a rated finding.
- Ruled out: dormancy by kill flag: is_killed is false and only stops CRV emissions; the only call in the 90 days to the block was a manager change (SetGaugeManager), not a permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
