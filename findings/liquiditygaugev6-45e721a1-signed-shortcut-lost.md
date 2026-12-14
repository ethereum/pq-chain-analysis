---
id: liquiditygaugev6-45e721a1-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x45e721a1ebe544c488915edb78a68b010e7a2aae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of permit once the holder's account takes real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: killed
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: valid
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x94f0a705cf75dc2422f5b831eac16def07a7abb290575330cb0e13793ec95398'
  - '0x0ff916375d2d473ba9a2d60cebf80641920e3f36abbacaa2bee9a88927368cda'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x94f0a705cf75dc2422f5b831eac16def07a7abb290575330cb0e13793ec95398'
  - '0x94f0a705cf75dc2422f5b831eac16def07a7abb290575330cb0e13793ec95398'
  reverts: true
  says: permit refuses a junk signature for this owner
  for:
  - justification
  - what
- id: stub
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x94f0a705cf75dc2422f5b831eac16def07a7abb290575330cb0e13793ec95398'
  - '0x94f0a705cf75dc2422f5b831eac16def07a7abb290575330cb0e13793ec95398'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x45e721a1ebe544c488915edb78a68b010e7a2aae'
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
- who: r-45e721a1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve LiquidityGaugeV6 permit is ECDSA-only (ERC-1271 declared, never
    called), direct approve open; the refuter agrees (one check''s wording corrected after).'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5b08ac58bb007c1970bd4e8a1c7d9f3679df4d05ce94561999365b75a7580135"
related: []
---

## What happens

This Curve gauge token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No token exists yet here, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x45e721a1ebe544c488915edb78a68b010e7a2aae#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the deadline (line 559), builds the EIP-712 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. Despite the docstring mentioning ERC-1271, no isValidSignature call is made. approve (line 514) sets the allowance for msg.sender directly. totalSupply is zero at the block; is_killed is false and does not gate deposit or permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but permit never calls it; stub shows an owner whose code answers the magic value is still refused.
- Ruled out: a closed path: totalSupply is zero, but deposit is open to anyone and is_killed (false) only stops CRV emissions, so the path can come into use.
- Ruled out: a rated issue: no fixed gas amount and no signature held by another party is rechecked later; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
