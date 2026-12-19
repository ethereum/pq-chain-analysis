---
id: liquiditygaugev6-fd8dae88-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xfd8dae8824a5c056a02a03226f23a8faa40be5c9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge token holders that permit stops working once their account takes real code, and to use approve
  instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ECDSA recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance and bumps its nonce
  for:
  - evidence-1
  - what
- id: owner-nonzero
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: 'permit''s first guard: the owner is not the zero address'
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit's second guard is the signed deadline, an argument, not stored state
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: increase
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  lines:
  - 592
  - 593
  has: self.allowance[msg.sender][_spender] = allowance
  says: increaseAllowance is a second direct way to raise the caller's allowance
  for:
  - what
- id: deposit
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  lines:
  - 424
  - 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit credits the depositor with gauge tokens
  for:
  - what
- id: withdraw
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the caller's LP tokens, so what the gauge holds is its depositors'
  for:
  - what
- id: team
  source: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  file: LiquidityGaugeV6.vy
  line: 179
  has: concat("Curve.fi ", symbol, " Gauge Deposit")
  says: the constructor names the gauge token Curve.fi ... Gauge Deposit
  for:
  - project
  - what
- id: name
  call: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  fn: name()(string)
  args: []
  is: Curve.fi crvGenETH Gauge Deposit
  says: the token's on-chain name, set by the constructor at this address, names Curve.fi
  for:
  - project
  - what
- id: supply
  call: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: permit-sel
  selector: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  has: 1626ba7e
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xfd8dae8824a5c056a02a03226f23a8faa40be5c9'
  has: 0b135d3f
  absent: true
  says: nor the selector in its shifted form
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fd8dae88, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Curve gauge permit stops working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover == _owner (LiquidityGaugeV6.vy:573) with no stored guard, approve/increaseAllowance (514-527, 592-593) do the same act directly; no 1271 bytes"
  claims: "f89c572e3321de414d5b5d95685ab17e7b07b4446059f6b16eda1958dc60a276"
related: []
---

## What happens

This Curve gauge issues gauge tokens for LP deposits; none exist yet. Its live permit sets an allowance when the holder's ECDSA signature recovers to the holder, with no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfd8dae8824a5c056a02a03226f23a8faa40be5c9#code) sets the allowance once ecrecover returns the owner; it also checks the owner, deadline and nonce.
- [approve](https://etherscan.io/address/0xfd8dae8824a5c056a02a03226f23a8faa40be5c9#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) asserts the owner is not zero and the deadline has not passed, builds the EIP-2612 digest with the stored nonce, requires ecrecover(digest) to equal _owner (line 573), then writes allowance[_owner][_spender] and bumps the nonce. No pause, kill flag or other stored guard sits on this path: is_killed only zeroes CRV emissions in _checkpoint, so the path is live. approve (lines 514-530) and increaseAllowance (lines 583-597) write the same allowance for msg.sender. totalSupply is 0 at the block, so no holder has a balance yet. name() answers through the address, so the constructor ran here and the code is not a blueprint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 28) and a docstring claims support (line 547), but permit never calls it, and the runtime code holds neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a closed or dormant path: permit has no stored guard besides the per-owner nonce, and no function pauses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
