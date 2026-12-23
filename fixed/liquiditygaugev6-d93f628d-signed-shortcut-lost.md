---
id: liquiditygaugev6-d93f628d-signed-shortcut-lost
format: 2
title: Gauge token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xd93f628dd9e09edfe83ad676c9e446460a066615#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: owner-nonzero
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit's first guard is a non-zero owner, not a stored flag
  for:
  - what
- id: deadline
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit's second guard is the signer's own deadline, not a stored window
  for:
  - what
- id: approve
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit takes the pool's LP token from the depositor
  for:
  - what
- id: deposit-credit
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits gauge tokens to the depositor
  for:
  - what
- id: killed-scope
  source: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  file: LiquidityGaugeV6.vy
  line: 237
  has: 'gauge_is_killed: bool = self.is_killed'
  says: the kill flag is read in the CRV checkpoint, not in permit
  for:
  - notes
- id: code
  code: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  is: contract
  bytes: 10725
  says: the address holds the full gauge runtime code
  for:
  - notes
- id: no1271
  bytecode: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  has: 1626ba7e
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector does not appear in shifted form either
  for:
  - evidence-1
  - what
- id: sel-permit
  selector: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
- id: sel-approve
  selector: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - evidence-2
  - what
- id: factory
  call: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  fn: factory()(address)
  args: []
  is: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  says: the gauge was set up at this address by its factory
  for:
  - notes
- id: name
  call: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  fn: name()(string)
  args: []
  is: Curve.fi usdc/DMUSD Gauge Deposit
  says: the gauge's own constructor state is set at this address
  for:
  - notes
- id: supply
  call: '0xd93f628dd9e09edfe83ad676c9e446460a066615'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no gauge tokens are issued at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d93f628d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token permit stops working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks only ecrecover == owner (LiquidityGaugeV6.vy:573), no 1271 call in code; approve (527) sets the same allowance directly; no flag guards permit (558-576)"
  claims: "a493736598bad866c9af1760bdb7c018db640748c4d852602735058cab70e58e"
related: []
---

## What happens

This gauge issues gauge tokens for deposits of a pool's LP token; none are issued at the block. Its permit, which no flag or pause guards, lets a holder approve a spender by ECDSA signature. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xd93f628dd9e09edfe83ad676c9e446460a066615#code) sets an allowance only when ecrecover returns the named owner; it asks no account through ERC-1271.
- [approve](https://etherscan.io/address/0xd93f628dd9e09edfe83ad676c9e446460a066615#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (lines 533-579) checks that the owner is not zero (558) and the deadline (559), builds the EIP-2612 digest with the owner's nonce, and requires ecrecover of it to equal the owner (573); it then sets allowance[owner][spender] (575) and bumps the nonce (576). No stored flag, pause, phase or cap is read on this path; the nonce only orders the owner's own signatures. approve (527) and increaseAllowance (593) set the same allowance by a direct call from the holder. The address is a gauge instance: factory() and name() return its own setup, and its runtime code is the full gauge, not a blueprint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 27-28) and the docstring of permit claims support, but no code calls it; the selector 0x1626ba7e and its shifted form 0x2c4d74fc are absent from the runtime code.
- Ruled out: the kill flag as a guard: is_killed is read only in the CRV checkpoint (line 237) and never in permit.
- Ruled out: an unused implementation: factory() and name() show the gauge was set up at this address by its factory, so this address is the one in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
