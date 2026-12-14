---
id: liquiditygaugev6-3b3582df-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless permit breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: after the signature check permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-in
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - what
  - whose
- id: deposit-credit
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: each deposit is credited to the depositor's balance
  for:
  - what
  - whose
- id: withdraw-out
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP tokens to the depositor
  for:
  - whose
- id: killed
  call: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: lp
  call: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  fn: lp_token()(address)
  is: '0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff'
  says: the gauge's LP token is the fxUSD/USDaf pool token
  for:
  - what
- id: supply
  call: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge's total deposits are 0 at the block
  for:
  - what
- id: lp-held
  call: '0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  is: 0
  says: the gauge holds 0 LP tokens at the block
  for:
  - what
- id: author
  source: '0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: lp-name
  call: '0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff'
  fn: name()(string)
  is: fxUSD/USDaf
  says: the LP token is named fxUSD/USDaf
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b3582df, the row's refuter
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
  claims: "9a8412706fbd4a6512f2b43caee2f7128eab427f9ad6061f9ca23286a4f670d0"
related: []
---

## What happens

This Curve gauge holds users' fxUSD/USDaf LP deposits; at the block it holds none. Its permit needs an ECDSA signature that recovers to the holder, and no guard closes it. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) requires the ECDSA signer to equal the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). There is no code-size branch and no ERC-1271 call; the ERC1271 interface (line 27) is declared and the docstring mentions it, but permit never calls it. approve (lines 514-530) sets allowance[msg.sender][_spender] directly, so a holder with real code keeps the same act by a direct call. is_killed (false at the block) only zeroes CRV emission in _checkpoint (lines 237-247); it does not gate permit, deposit or withdraw. The contract has no proxy and no upgrade function; the gauge holds LP tokens deposited by users (deposit line 430) and returns them on withdraw (line 459).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit calls only ecrecover (line 573); the ERC1271 interface at line 27 is never called.
- Ruled out: a dormant path: permit has no killed or paused guard; is_killed is false and gates only CRV emission.
- Ruled out: use: the address emitted one log, in its creation transaction at block 26,302,213 (read in 2,000-block windows to block 26,438,999), so no deposit, approval or permit has happened; totalSupply is 0 at the block.
- Ruled out: a rated issue: nothing breaks with nobody migrating; no fixed gas amount is given to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
