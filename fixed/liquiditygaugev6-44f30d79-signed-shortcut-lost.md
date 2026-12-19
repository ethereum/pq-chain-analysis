---
id: liquiditygaugev6-44f30d79-signed-shortcut-lost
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
  address: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x44f30d79f62a3d5340030d64806cd73239889f07#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders from the account itself instead of signing a permit once it has real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: killed
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed
  for:
  - what
- id: lpbal
  call: '0x3a65cbaebbfecbea5d0cb523ab56fdbda7ff9aaa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44f30d79f62a3d5340030d64806cd73239889f07'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: rewardbal
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44f30d79f62a3d5340030d64806cd73239889f07'
  is: 345882
  says: the gauge holds 345,882 wei of crvUSD
  for:
  - notes
- id: valid
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x5a1347f9137c9059e34e48e24637f6bd84ca02472974de3254fc45996b80d730'
  - '0x048cf84e935670f8b48a22b3073d485fc3c88985d739b4c93b5c5b8df145e09c'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5a1347f9137c9059e34e48e24637f6bd84ca02472974de3254fc45996b80d730'
  - '0x5a1347f9137c9059e34e48e24637f6bd84ca02472974de3254fc45996b80d730'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5a1347f9137c9059e34e48e24637f6bd84ca02472974de3254fc45996b80d730'
  - '0x5a1347f9137c9059e34e48e24637f6bd84ca02472974de3254fc45996b80d730'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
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
- id: killrate
  source: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: 'if gauge_is_killed:'
  says: killing the gauge sets its CRV reward rate to zero
  for:
  - what
- id: deposit
  call: '0x44f30d79f62a3d5340030d64806cd73239889f07'
  data: '0xb6b55f250000000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0x
  says: a deposit call succeeds while the gauge is killed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44f30d79, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: is_killed gates neither deposit nor permit (only the CRV rate), so the path is not dormant;
    say instead that the gauge is killed and holds no deposits today, but anyone can still deposit and permit; action:
    empty, though a notice must say what to do first; e.g. ''Approve the spender from the account itself instead
    of signing a permit once it has code'' (the card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve LiquidityGaugeV6 permit is ECDSA-only, direct approve open.
    Refuter''s two objections (killed flag does not make the path dormant; empty action) were fixed by the author.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "dcf1a08b31e33727f03457426cfa8d83b82d52a6cb5da5f0b366c3f46e0c24dd"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. The gauge is killed and holds no deposits, but anyone can still deposit and use permit.

## Evidence

- [permit](https://etherscan.io/address/0x44f30d79f62a3d5340030d64806cd73239889f07#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) builds the EIP-2612 digest with the owner's nonce and asserts at line 573 that ecrecover returns the owner, then sets the allowance. There is no ERC-1271 call despite the docstring. approve (lines 514-530) sets the allowance for msg.sender directly. At block 26,438,999 is_killed is true and totalSupply is 0; a permit signed by a throwaway key for this domain still passes, and the same call with a junk signature reverts with or without an owner whose code returns the ERC-1271 magic value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the stub check reverts with an owner whose code answers the magic value, and line 573 is the only signature check.
- Ruled out: the kill flag closing permit or deposits: it only zeroes the CRV rate (killrate); the valid and deposit checks succeed at the block.
- Ruled out: user deposits held: totalSupply is 0 and the LP token balance of the gauge is 0 (lpbal); it holds 345,882 wei of crvUSD reward dust (rewardbal), whose owner is not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
