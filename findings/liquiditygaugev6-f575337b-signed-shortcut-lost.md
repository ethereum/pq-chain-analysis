---
id: liquiditygaugev6-f575337b-signed-shortcut-lost
format: 2
title: Gauge token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xf575337b54c101111da80b7a2e5440f6177bff1a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders and integrators that accounts with real code must use approve; permit accepts ECDSA only.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ECDSA recovery returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-write
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 561
  has: assert block.timestamp <= _deadline
  says: permit's guards are a non-zero owner, the caller's deadline and the owner's nonce; no pause or kill flag
  for:
  - what
- id: killed-scope
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  line: 237
  has: 'gauge_is_killed: bool = self.is_killed'
  says: the kill flag is read in the emissions checkpoint, which permit does not call
  for:
  - what
- id: team
  source: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  file: LiquidityGaugeV6.vy
  line: 179
  has: 'name: String[64] = concat("Curve.fi ", symbol, " Gauge Deposit")'
  says: the constructor names the gauge token after Curve.fi
  for:
  - project
- id: no1271
  bytecode: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no isValidSignature(bytes32,bytes) selector, so no ERC-1271 call
  for:
  - action
  - what
- id: name
  call: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  fn: name()(string)
  args: []
  is: Curve.fi LQTYFORKS Gauge Deposit
  says: 'the constructor ran at this address: it is a deployed gauge, not a blueprint'
  for:
  - project
  - what
- id: supply
  call: '0xf575337b54c101111da80b7a2e5440f6177bff1a'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no gauge tokens are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f575337b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573) with only owner/deadline/nonce guards; approve (:527) sets the same allowance directly; no 1626ba7e in code"
  claims: "c251f1fcfe3f28d5d2817d1abb88b9e899c65ff0a464a6714b90dbb55e43c649"
related: []
---

## What happens

This gauge's token sets an allowance when an ECDSA signature recovers the holder, never via ERC-1271. A holder whose account takes real code loses permit but can still approve; an EIP-7702 delegation keeps working. Permit has no pause and is live; no gauge tokens are outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0xf575337b54c101111da80b7a2e5440f6177bff1a#code) sets an allowance only if ecrecover returns the owner; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-712 digest with the owner's nonce and requires ecrecover(digest, v, r, s) == _owner (line 573), then writes allowance[_owner][_spender] (line 575) and bumps the nonce. Its only guards are a non-zero owner, the caller's deadline and the nonce (lines 558-561). is_killed is read only in _checkpoint (line 237), which permit does not call, so set_killed cannot close permit; the contract has no proxy or upgrade path. approve (lines 513-530) writes the same allowance for msg.sender. The ERC1271 interface is declared (line 28) but never called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but permit never calls it, and the runtime code lacks the isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: Vyper's ecrecover builtin, and the scan found no gas constant.
- Ruled out: a blueprint or unused implementation: name() returns the name set in the constructor, so the constructor ran at this address.
- Ruled out: an initializer anyone could call: state is set only in the constructor (lines 168-202).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
