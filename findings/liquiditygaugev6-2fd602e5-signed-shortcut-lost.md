---
id: liquiditygaugev6-2fd602e5-signed-shortcut-lost
format: 2
title: Curve INV/WETH gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost when a holder's account takes real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x2fd602e5b115afd6cb662bebd18f3c49da4c960b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve instead of permit for any holder account that will move to real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the recovery are a non-zero owner and the deadline
  for:
  - what
- id: approve
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 528
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: deposit
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  lines:
  - 424
  - 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls pool tokens from the caller and credits them to the depositor's balance
  for:
  - what
  - whose
- id: withdraw
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  lines:
  - 452
  - 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns a depositor's own pool tokens to that depositor
  for:
  - whose
- id: lp
  call: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  fn: lp_token()(address)
  is: '0x6bD88c57523bF138A19b263E8ebC8661c836B171'
  says: the gauge's deposit token is 0x6bd88c57523bf138a19b263e8ebc8661c836b171
  for:
  - what
- id: lpname
  call: '0x6bd88c57523bf138a19b263e8ebc8661c836b171'
  fn: name()(string)
  is: INV/WETH
  says: the deposit token is named INV/WETH
  for:
  - what
- id: supply
  call: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total deposits are 0
  for:
  - what
- id: lpbal
  call: '0x6bd88c57523bf138a19b263e8ebc8661c836b171'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  is: '0'
  says: the gauge holds 0 of its deposit token
  for:
  - what
- id: team
  source: '0x2fd602e5b115afd6cb662bebd18f3c49da4c960b'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fd602e5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f4d62512b9506f75d7dd671f9eed4db484bf3288476b8782dd150003990be94a"
related: []
---

## What happens

This Curve gauge takes INV/WETH pool token deposits; a holder sets an allowance by ECDSA-signed permit or by approve. Permit has no ERC-1271 fallback: a holder whose account takes real code loses it; an EIP-7702 delegation still works. Nothing switches permit off. No pool tokens are deposited now.

## Evidence

- [permit](https://etherscan.io/address/0x2fd602e5b115afd6cb662bebd18f3c49da4c960b#code) requires the ECDSA signer to equal the owner; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. Its only other guards are a non-zero owner and the deadline (lines 558-559); is_killed does not touch it. approve (lines 514-518) sets allowance[msg.sender][_spender] directly, and increaseAllowance/decreaseAllowance do the same. An ERC1271 interface is declared but never called, and the isValidSignature selector is absent from the runtime code. deposit (lines 407-433) credits balanceOf[_addr] and pulls LP tokens from the caller; withdraw (lines 438-462) burns the caller's balance and returns its LP tokens, so what the gauge holds belongs to its depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but permit never calls it, and selector 0x1626ba7e is absent from the code.
- Ruled out: a rated issue: nothing fails with nobody migrating; the recovery uses the default gas, and no gas amount is fixed in permit.
- Ruled out: an unused implementation: this is a deployed gauge with its own state (lp_token set, factory and manager set).
- Ruled out: PQ-15: the permit is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
