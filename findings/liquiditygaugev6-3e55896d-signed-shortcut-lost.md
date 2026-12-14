---
id: liquiditygaugev6-3e55896d-signed-shortcut-lost
format: 2
title: Gauge holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3e55896d74f3cf67c92ce56d198e992ac2356541#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve from the account itself instead of permit after moving it to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: name
  call: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  fn: name()(string)
  is: Curve.fi rsTAOwTAO Gauge Deposit
  says: the gauge's name names the Curve rsTAOwTAO pool
  for:
  - what
- id: killed
  call: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: supply
  call: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge's total supply of deposits is 0
  for:
  - what
- id: deposit
  source: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw
  source: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP tokens to the depositor
  for:
  - whose
- id: killgate
  source: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: rate = 0
  says: the killed flag only sets the CRV emission rate to zero
  for:
  - notes
- id: mgr
  logs: '0x3e55896d74f3cf67c92ce56d198e992ac2356541'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301213
  to: 26303212
  count: 1
  says: the gauge emitted one manager-change event around block 26302213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e55896d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve rsTAOwTAO gauge permit is ECDSA-only (ERC-1271 declared but
    never called), direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bb9cf218ad8182d487bdaf4c41b1bd2a708d0dda6aac9baa314d240e21f0988b"
related: []
---

## What happens

This Curve gauge for the rsTAOwTAO pool lets a holder approve a spender by an ECDSA permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: the gauge is not killed, and no one has a deposit.

## Evidence

- [permit](https://etherscan.io/address/0x3e55896d74f3cf67c92ce56d198e992ac2356541#code) accepts a signature only if ecrecover returns the owner; it never asks the owner through ERC-1271.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 533-579) builds the EIP-712 digest and requires ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the check fails; an EIP-7702 delegation still recovers. approve (lines 513-531) sets the same allowance for msg.sender with no signature, so the owner keeps the act by a direct call. deposit pulls the depositor's LP tokens in (line 430) and withdraw returns them to the caller (line 459), so what the gauge holds is its depositors'. is_killed is false at the block; it only zeroes CRV emissions in _checkpoint (lines 237-243) and gates neither permit nor deposits. totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 27) and the docstring claims support (line 547), but permit never calls it and the isValidSignature selector is absent from the runtime code.
- Ruled out: a dormant or closed path: permit has no pause or kill guard, and is_killed is false.
- Ruled out: a fixed gas amount: ecrecover is the Vyper builtin, which forwards enough gas; no replay in the dossier fails.
- Ruled out: the one call in the last 90 days (tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11, block 26302213) is a batch set_gauge_manager from the factory admin, not a permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
