---
id: liquiditygaugev6-29b45b63-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from that holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29b45b633b0c281245055d6713f167818e73e38c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x29b45b633b0c281245055d6713f167818e73e38c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves; permit no longer accepts their signatures.
evidence_level: source
checks:
- id: ecrec
  source: '0x29b45b633b0c281245055d6713f167818e73e38c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x29b45b633b0c281245055d6713f167818e73e38c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x60D3d471A85147214dB3eE88ffBd78Af9fCE7233'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x95bf646299999bdd2a8007c9817605d73830b2c4aefd85b138615a0b9ea7db01'
  - '0x38d26d9240ad27188c93c88807c79fe83ebf560cd5f84eb225dd9f3c9be0f1e5'
  is: true
  says: a valid signature by a fresh key is accepted
  for:
  - what
- id: stub
  call: '0x29b45b633b0c281245055d6713f167818e73e38c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x60D3d471A85147214dB3eE88ffBd78Af9fCE7233'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x95bf646299999bdd2a8007c9817605d73830b2c4aefd85b138615a0b9ea7db01'
  - '0x95bf646299999bdd2a8007c9817605d73830b2c4aefd85b138615a0b9ea7db01'
  reverts: true
  override:
    '0x60d3d471a85147214db3ee88ffbd78af9fce7233':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a junk signature is refused even when the owner's code answers the ERC-1271 magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x29b45b633b0c281245055d6713f167818e73e38c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x60D3d471A85147214dB3eE88ffBd78Af9fCE7233'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: killed
  call: '0x29b45b633b0c281245055d6713f167818e73e38c'
  fn: is_killed()(bool)
  is: true
  says: the gauge is marked killed
  for:
  - what
- id: supply
  call: '0x29b45b633b0c281245055d6713f167818e73e38c'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token supply is 0
  for:
  - what
- id: lpbal
  call: '0xc03fef1c425956a3cd5762022e511e0d4148b3d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29b45b633b0c281245055d6713f167818e73e38c'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: deposit
  source: '0x29b45b633b0c281245055d6713f167818e73e38c'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposited LP tokens are credited to the depositor's balance
  for:
  - whose
- id: withdraw
  source: '0x29b45b633b0c281245055d6713f167818e73e38c'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP tokens to the holder
  for:
  - whose
- id: killrate
  source: '0x29b45b633b0c281245055d6713f167818e73e38c'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: a killed gauge sets its CRV rate to zero
  for:
  - what
- id: depguard
  source: '0x29b45b633b0c281245055d6713f167818e73e38c'
  file: LiquidityGaugeV6.vy
  lines:
  - 405
  - 433
  has: assert _addr != empty(address)
  says: deposit's guard is a nonzero recipient; it reads no kill flag
  for:
  - what
- id: lpsupply
  call: '0xc03fef1c425956a3cd5762022e511e0d4148b3d6'
  fn: totalSupply()(uint256)
  is: 20000000000000000000000
  says: the LP token has 20,000 units outstanding (18 decimals)
  for:
  - what
- id: lpdec
  call: '0xc03fef1c425956a3cd5762022e511e0d4148b3d6'
  fn: decimals()(uint8)
  is: 18
  says: the LP token has 18 decimals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29b45b63, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: killing only zeroes CRV rewards; deposits stay open (20,000 LP outstanding), so say the
    gauge is killed and holds no deposits today, but anyone can still deposit, rather than implying the kill closes
    the path (the card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: gauge permit is ECDSA-only, direct approve open. The refuter''s objection
    is resolved: the card now says the killed gauge stays open to deposits.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9cee3406200d336b42f79929dbc7e264018c4ffdb62b9593039333a8c28c4122"
related: []
---

## What happens

This Curve gauge token accepts a permit only if ECDSA recovers the owner; it never asks ERC-1271. Holders whose accounts take real code lose permit; approve still works. The gauge is killed and holds no deposits today, but deposits stay open: 20,000 of its LP token exist.

## Evidence

- [permit](https://etherscan.io/address/0x29b45b633b0c281245055d6713f167818e73e38c#code) requires ecrecover to equal the owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the deadline (line 559), builds the EIP-712 digest with the stored domain separator and asserts ecrecover(digest) == _owner (line 573), then sets the allowance. An ERC1271 interface is declared (line 27) and the docstring says smart contract wallets are supported, but permit never calls it. approve sets the allowance for msg.sender with no signature. deposit credits the LP tokens to the depositor's balance (line 425) and withdraw returns them to the holder (line 459). At the block is_killed is true, which only sets the CRV rate to zero in _checkpoint (lines 241-243); deposit checks only a nonzero recipient (line 414). totalSupply is 0 and the gauge holds no LP token, while the LP token has 20,000 units outstanding, so anyone holding them can deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with an owner whose code answers the magic value, a junk signature still reverts (stub), while a valid signature by a fresh key is accepted (valid).
- Ruled out: a path closed for good: the kill only zeroes the CRV rate (lines 241-243); deposit's only guard is a nonzero recipient (line 414) and permit has no kill guard, so holders can appear again.
- Ruled out: a gas fault: the recovery is a plain ecrecover with all gas; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
