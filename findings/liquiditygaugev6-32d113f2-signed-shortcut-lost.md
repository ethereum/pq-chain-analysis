---
id: liquiditygaugev6-32d113f2-signed-shortcut-lost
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
  address: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x32d113f2edf491cbf1947898a3c2a1e949dfbecd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to use approve from the account
  instead.
evidence_level: source
checks:
- id: ecrec
  source: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: lpheld
  call: '0xfcca47ddd4336f08835005d912124b472ed29448'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  is: '19019563928973432892'
  says: the gauge holds 19.02 ynUSDx/USD LP tokens
  for:
  - what
- id: supply
  call: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  fn: totalSupply()(uint256)
  is: '19019563928973432892'
  says: 19.02 gauge tokens exist
  for:
  - what
- id: valid
  call: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xe6631233a700cd42dadb54c6f78c9ddf6b86f65f9e229d092ea028d9439eeb6a'
  - '0x4a1c54218e260d1447edb3859eb80453282480b7fa6408c9419c4fb0d4b4181e'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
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
  says: a junk signature is refused even when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x32d113f2edf491cbf1947898a3c2a1e949dfbecd'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32d113f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: value.usd is 0, so value.whose must stay empty (AGENTS.md); the card should not show ''users''
    funds''. (the card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve ynUSDx gauge permit is ECDSA-only, direct approve open. The
    refuter''s objection is resolved: whose is empty at value.usd 0 (AGENTS.md line 124).'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "40806ef41602bcbee7c846cdde368ec19c722c18327122e85b160f72756374f9"
related: []
---

## What happens

This Curve gauge holds 19.02 LP tokens deposited for its holders and accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. Permit is live: only a deadline guards it. A holder whose account takes real code loses permit, but approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x32d113f2edf491cbf1947898a3c2a1e949dfbecd#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) checks the owner is non-zero and the deadline (line 559), builds the EIP-2612 digest and asserts ecrecover(digest) == _owner (line 573); the declared ERC1271 interface is never called. approve (line 527) sets the allowance of msg.sender directly. deposit credits balanceOf[_addr] (line 424) and pulls the LP tokens from the caller (line 430), so the 19.02 LP tokens the gauge holds back the 19.02 gauge tokens of its holders. is_killed is false at the block; it only stops CRV emissions (set_killed, line 752) and does not gate permit or deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub call shows a junk signature is refused even when the owner's code answers the magic value, and line 573 has no other branch.
- Ruled out: a dormant path: totalSupply is 19.02 tokens at the block and permit has no pause; is_killed (false) gates only CRV emissions.
- Ruled out: a fixed gas amount or a failure under EIP-8151 alone: ecrecover is called as a builtin with all gas; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
