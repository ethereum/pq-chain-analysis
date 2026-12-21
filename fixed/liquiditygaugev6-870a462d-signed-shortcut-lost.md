---
id: liquiditygaugev6-870a462d-signed-shortcut-lost
format: 2
title: Curve gauge permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals break, for holders who move to real code; approve() by a direct call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x870a462dc15232df76ae0018dbba989b0a5e3892'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x870a462dc15232df76ae0018dbba989b0a5e3892#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge token holders to approve spenders with approve() instead of a signed permit once their accounts
  take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x870a462dc15232df76ae0018dbba989b0a5e3892'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x870a462dc15232df76ae0018dbba989b0a5e3892'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x870a462dc15232df76ae0018dbba989b0a5e3892'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x870a462dc15232df76ae0018dbba989b0a5e3892'
  fn: totalSupply()(uint256)
  args: []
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
- who: r-870a462d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve LiquidityGaugeV6 (verified): permit accepts only an ECDSA signature from the owner (line
    573); its docstring mentions ERC-1271 but the code never calls isValidSignature. approve and increaseAllowance
    stay direct: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. No gauge tokens exist at the
    block, but deposits are open, so the path is dormant. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest)==_owner with no ERC-1271 (LiquidityGaugeV6.vy:573) and approve sets allowance[msg.sender] directly (:527); totalSupply 0"
  claims: "777d4e38eff25c1daf82019d19469c7e437e10264fdf1df6a969e48fc26e7d73"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender with an ECDSA-signed permit or by calling approve(). A holder whose account takes real code loses the signed permit; an EIP-7702 delegation keeps working, and approve() stays open. Nobody holds a deposit in this gauge at the block.

## Evidence

- [permit](https://etherscan.io/address/0x870a462dc15232df76ae0018dbba989b0a5e3892#code) sets an allowance only when the ECDSA-recovered address equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x870a462dc15232df76ae0018dbba989b0a5e3892#code) sets the caller's allowance by a direct call, without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest of the owner, spender, value, nonce and deadline, requires ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails for that owner. approve (lines 514-528) sets allowance[msg.sender][_spender] directly, so the same allowance stays reachable by a direct call from the owner's account. totalSupply is 0 at the block, so no gauge tokens exist to approve today; deposit() can mint them again at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring of permit says it supports ERC-1271 wallets and an ERC1271 interface is declared, but permit's body (lines 558-579) only compares ecrecover with _owner and never calls isValidSignature.
- Ruled out: a fixed gas amount: the recovery is Vyper's built-in ecrecover, which the compiler calls with all remaining gas; no gas constant is visible in the source.
- Ruled out: upgradeability: the tool reads no proxy and no upgrade path; the permit logic cannot change, but the direct approve() remains, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
