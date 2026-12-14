---
id: liquiditygaugev6-3db8e7a9-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: 'Holders: approve spenders with approve() from the account itself once it takes real code; signed permits
  stop working.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the approval only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  file: LiquidityGaugeV6.vy
  lines:
  - 425
  - 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit credits the depositor and pulls the LP tokens into the gauge
  for:
  - what
  - whose
- id: withdraw
  source: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the depositor
  for:
  - whose
- id: name
  call: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  fn: name()(string)
  is: Curve.fi ALPHUSDT Gauge Deposit
  says: the gauge names itself the Curve ALPHUSDT gauge
  for:
  - what
- id: lp
  call: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  fn: lp_token()(address)
  is: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  says: the gauge's LP token
  for:
  - what
- id: killed
  call: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed; the flag only stops CRV emissions
  for:
  - what
- id: supply
  call: '0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's deposit total is 0
  for:
  - what
- id: lpsupply
  call: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP token's total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3db8e7a9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''holds users'' LP deposits'' is false at the block (gauge holds 0 LP, totalSupply 0)
    and contradicts what-3; it should say the gauge takes users'' LP deposits. (the card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve ALPHUSDT gauge permit is ECDSA-only, direct approve open. The
    refuter''s objection is resolved: what-1 now says the gauge takes (not holds) users'' LP deposits.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8037b3ddd128a0d617c25533bd01a8b71e366e28c4cb44c48507044f2b01c6f6"
related: []
---

## What happens

This Curve ALPHUSDT gauge takes users' LP deposits and offers a permit checked only with ECDSA. A holder whose account takes real code loses permit but can still call approve(); an EIP-7702 delegation still works. No flag gates permit; the gauge holds no deposits and its LP token has no supply.

## Evidence

- [permit](https://etherscan.io/address/0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da#code) accepts the approval only if ecrecover returns the owner; it never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x3db8e7a9d8f3784feb9369512e2c0ced0d8c69da#code) sets the caller's allowance by direct call, with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner at line 573, then sets the allowance. The ERC1271 interface is declared (line 27) but never called: the ERC-1271 selector 0x1626ba7e is absent from the runtime code. Under EIP-8151 ecrecover returns nothing for an owner with real code, so its permit reverts. approve (lines 514-530) sets allowance[msg.sender] directly, so the holder keeps the same act. is_killed (set_killed, lines 752-760) only zeroes CRV emissions in _checkpoint (lines 237-248); it does not gate permit, deposit or withdraw, and it is false at the block. deposit credits balanceOf[_addr] and pulls the LP token from the caller; withdraw returns LP tokens to msg.sender: the money held is users' LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (line 573) and selector 0x1626ba7e is absent from the bytecode, so the owner ruling on ECDSA-then-ERC-1271 does not apply.
- Ruled out: a rated issue: no fixed gas is given to ecrecover (Vyper builtin forwards gas) and no stored signature is re-checked later; the dossier lists no replays.
- Ruled out: a closed path: is_killed is false and does not gate permit; the gauge is not a proxy and its code hash matches the dossier.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
