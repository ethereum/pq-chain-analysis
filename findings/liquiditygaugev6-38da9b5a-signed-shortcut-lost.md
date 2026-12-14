---
id: liquiditygaugev6-38da9b5a-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set allowances with approve from the holder's own account before moving that account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: valid
  call: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xc1eaa5a748d2a64391155ad3e1fd55a40df77634ed3dacf84949137ecc4bcede'
  - '0x365f213d841d71a38aa7ce26e2244971edec89557a66751c5549cf77b80109d3'
  is: true
  says: a valid permit signed by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused when the owner has no code
  for:
  - notes
- id: stub
  call: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is zero
  for:
  - what
- id: deposit
  source: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  file: LiquidityGaugeV6.vy
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit, lines 407 to 430, pulls the depositor's own LP tokens into the gauge; these lines read no kill
    flag
  lines:
  - 407
  - 430
  for:
  - what
  - whose
- id: withdraw
  source: '0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the holder who deposited them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38da9b5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7cbba2248fd13460ecf82e3f35f263d3a9520b94ee151c8e50df82fb83e85cd1"
related: []
---

## What happens

This Curve gauge's deposit token accepts a permit only if ECDSA recovers the owner; it never asks the owner through ERC-1271. A holder whose account takes real code loses permit; approve from the holder still works. No gauge token exists yet, so the path is dormant; deposits stay open.

## Evidence

- [permit](https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code) requires ecrecover to equal the owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) checks the deadline (line 559), builds the EIP-712 digest and asserts ecrecover(digest) == _owner (line 573). The ERC1271 interface is declared (line 27) and named in a docstring, but permit never calls it. approve (line 527) sets the allowance for msg.sender without a signature. deposit (line 430) pulls the depositor's LP tokens and withdraw (line 459) returns them to the holder. totalSupply is 0 at the block and the gauge holds no LP tokens. is_killed is false; it only zeroes the CRV rate in _checkpoint (lines 237-243) and gates neither permit nor deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with an owner whose code answers the ERC-1271 magic value, a junk signature is still refused (stub).
- Ruled out: a stub permit: a valid signature by a throwaway key is accepted (valid), a junk one refused (nostub).
- Ruled out: a kill switch closing the path: is_killed is false and only zeroes CRV emissions.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery (Vyper's ecrecover builtin), and no replays are listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
