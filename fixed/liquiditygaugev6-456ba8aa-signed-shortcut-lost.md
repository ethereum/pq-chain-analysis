---
id: liquiditygaugev6-456ba8aa-signed-shortcut-lost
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
  address: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature before moving the holder's account
  to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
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
  call: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is 0
  for:
  - what
- id: valid
  call: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xafd57e655a79375541a610b5bb8a312ea499cf01c38d5e4f9e1e16e1794ba59e'
  - '0x0180ab49a66ba39992d9ca25bf814988d883f5fac0ecfaf2fcbe06f6d6425298'
  is: true
  says: a valid permit signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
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
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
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
  - justification
  - what
- id: approve
  call: '0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2'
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
- who: r-456ba8aa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve LiquidityGaugeV6 permit is ECDSA-only (ERC-1271 declared, never
    called), direct approve open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "eb97454366b892a53b528d7e84e0a8562382375989f1343c8d73d23cd9ef8a9b"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. No gauge token exists yet at this address, so the signed path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x456ba8aa2aa07c26a6b5d5a6a029ab754fb851c2#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the deadline, builds the EIP-712 digest with the owner's nonce and asserts that ecrecover of (v, r, s) equals the owner (line 573), then sets the allowance. Despite the docstring mentioning ERC-1271, no isValidSignature call exists on the path. approve (lines 514-530) sets the allowance for msg.sender without a signature. totalSupply is 0 at the block, so no holder has a balance to approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared but never called; a junk signature is refused even when the owner's code answers the magic value (stub).
- Ruled out: a gas fixed in the code: the runtime code's call to precompile 1 forwards all remaining gas (GAS before STATICCALL at offset 0x1161); no constant.
- Ruled out: a kill switch closing the path: is_killed only stops CRV emissions in the checkpoint and does not gate permit or deposits.
- Ruled out: a proxy or other copies: the code runs here directly (upgradeable no) and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
