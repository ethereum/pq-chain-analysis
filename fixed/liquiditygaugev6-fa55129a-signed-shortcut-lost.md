---
id: liquiditygaugev6-fa55129a-signed-shortcut-lost
format: 2
title: Gauge token holders moving to real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xfa55129abc65a3ca0649d91f00df0a954fd722b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts move to real code to approve spenders directly; permit will not accept their
  signatures.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the signature are a non-zero owner and the caller's deadline
  for:
  - what
- id: permit-nonce
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: after the signature permit writes the allowance and bumps the owner's nonce, with no cap
  for:
  - what
- id: kill-rate-only
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: the kill flag only zeroes the CRV rate in the checkpoint
  for:
  - what
- id: approve
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unused-1271
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  line: 28
  has: 'def isValidSignature(_hash: bytes32, _signature: Bytes[65]) -> bytes32: view'
  says: an ERC-1271 interface is declared; permit (lines 533-579) does not call it
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  has: 2c4d74fc
  absent: true
  says: nor that selector shifted left one bit
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - evidence-1
- id: approve-sel
  selector: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - evidence-2
- id: deposit-credit
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit credits the depositor's balance
  for:
  - notes
- id: withdraw-pays
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP to the caller with no signature
  for:
  - notes
- id: supply
  call: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: ctor
  source: '0xfa55129abc65a3ca0649d91f00df0a954fd722b4'
  file: LiquidityGaugeV6.vy
  line: 169
  has: 'def __init__(_lp_token: address):'
  says: the gauge sets its own state in a constructor; there is no initializer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa55129a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token holders moving to real code
    lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573) and never calls ERC1271 (only declared, :27-28); approve (:513-530) sets the same allowance directly; no other card for this address"
  claims: "2c4f2b54242d8ca717d038b5a119660a778ecc974d020644906107f086f3ea60"
related: []
---

## What happens

This gauge's deposit token takes approvals by direct call or by ECDSA-signed permit; permit is live with no pause or kill switch, but no gauge tokens exist yet. Permit never asks ERC-1271: a holder whose account takes real code loses it and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xfa55129abc65a3ca0649d91f00df0a954fd722b4#code) accepts a signature only if ecrecover returns the owner (line 573); its ERC-1271 interface is never called.
- [approve](https://etherscan.io/address/0xfa55129abc65a3ca0649d91f00df0a954fd722b4#code) sets the caller's allowance with no signature (lines 513-530).

## Reviewer notes

### Mechanism

permit (lines 533-579) checks owner non-zero (558) and the deadline (559), builds the EIP-712 digest with the owner's nonce (561-572), requires ecrecover(digest, v, r, s) == _owner (573), then writes the allowance (575) and bumps the nonce (576). No pause, phase or cap is on the path; is_killed is read only in _checkpoint to zero the CRV rate (237-243). The ERC1271 interface (27-28) is declared but never called, despite the docstring (547). approve (513-530), increaseAllowance and decreaseAllowance set the same allowance from msg.sender with no signature. The path is live at the block and no function can close it. The gauge is deployed with a constructor (168-202), not behind a proxy. totalSupply() is 0 at the block: nobody holds gauge tokens yet, so permit has nothing to approve today but stays callable. Deposits are credited to the depositor (425) and withdraw returns the LP to the caller (459).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the interface is declared but permit never calls it, and selector 0x1626ba7e (plain or shifted) is absent from the runtime code.
- Ruled out: an implementation not in use: the gauge sets its own state in a constructor and has no initializer; its runtime code is not a blueprint.
- Ruled out: a kill switch closing permit: is_killed only zeroes the CRV rate in _checkpoint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
