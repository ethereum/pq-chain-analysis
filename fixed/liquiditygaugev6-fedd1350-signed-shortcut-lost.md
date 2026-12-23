---
id: liquiditygaugev6-fedd1350-signed-shortcut-lost
format: 2
title: Curve OUSDebUSD gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xfedd13509753fe2fe4467278dc14145e3b686a35#code
  copies: 1
  upgradeable: 'no'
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
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose signer equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's checks before the signature are a non-zero owner and the signer's own deadline
  for:
  - what
- id: nonce
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  line: 576
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: the only counter on the path is the owner's own nonce, bumped per permit
  for:
  - what
- id: team-line
  source: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  file: LiquidityGaugeV6.vy
  line: 179
  has: 'name: String[64] = concat("Curve.fi ", symbol, " Gauge Deposit")'
  says: the constructor names the gauge token as a Curve.fi gauge deposit
  for:
  - project
  - what
- id: no-1271
  bytecode: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  has: 1626ba7e
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
- id: code
  code: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  is: contract
  bytes: 10725
  says: the address holds the gauge's contract code
  for:
  - what
- id: sel-permit
  selector: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - notes
- id: sel-approve
  selector: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - notes
- id: name
  call: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  fn: name()(string)
  is: Curve.fi OUSDebUSD Gauge Deposit
  says: the gauge runs at this address and its constructor named it a Curve.fi OUSDebUSD gauge
  for:
  - project
  - what
- id: supply
  call: '0xfedd13509753fe2fe4467278dc14145e3b686a35'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens are in issue at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fedd1350, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Curve OUSDebUSD gauge permits stop for
    holders whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 (LiquidityGaugeV6.vy:573, 1626ba7e absent); approve (527) remains; is_killed read only at 237, so permit is live"
  claims: "4d0108927d2f9e893979fba2045997b04dba6b4615ba37fa017e2e32f72055fc"
related: []
---

## What happens

This Curve gauge for OUSDebUSD lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve and EIP-7702 delegations still work. Permit reads no pause or kill flag, so it is live; at this block nobody holds gauge tokens.

## Evidence

- [permit](https://etherscan.io/address/0xfedd13509753fe2fe4467278dc14145e3b686a35#code) requires the ECDSA signer to equal the owner and never asks ERC-1271; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

permit (lines 534-580) asserts a non-zero owner (558) and an unexpired deadline (559), builds the EIP-2612 digest with the owner's current nonce (561-572), asserts ecrecover(digest, v, r, s) == _owner (573), sets allowance[_owner][_spender] (575) and bumps the nonce (576). It reads no kill flag, pause or window; is_killed is read only in _checkpoint (line 237), where it zeroes the CRV rate. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (527); increaseAllowance (583-597) also does. The contract is not upgradeable and no setter touches permit, so nothing can close or reopen it. At block 26,438,999 the gauge runs at its own address: name() returns Curve.fi OUSDebUSD Gauge Deposit, set by its constructor, and totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called, and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin; the study's scan found no gas constant and the dossier holds no failing replay.
- Ruled out: an unused implementation or a blueprint: the code runs here and name() returns the name its constructor set at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
