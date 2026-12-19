---
id: liquiditygaugev6-4112130a-signed-shortcut-lost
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
  address: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4112130ac3d7c200a7adbd4d01bdb6546c222007#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  file: LiquidityGaugeV6.vy
  line: 414
  has: assert _addr != empty(address)
  says: deposit refuses only the zero address as recipient
  for:
  - what
- id: supply
  call: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is zero
  for:
  - what
- id: valid
  call: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x30e50f0a428664d49a335ac020d1b0022b8721690d48a3154bcbb104e1dc6617'
  - '0x1bb78fe6f3a3c36cefef3ab4611b86f6afbb2a76d065b74884377694f50afd60'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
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
  - justification
  - what
- id: stub
  call: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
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
  call: '0x4112130ac3d7c200a7adbd4d01bdb6546c222007'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4112130a, the row's refuter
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
  claims: "79c22138260747e4d5e0752d8d9b5bcf21f65b2e1caa4657588cc02dd66f8751"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. No gauge token exists yet at this address, so the path is dormant until someone deposits.

## Evidence

- [permit](https://etherscan.io/address/0x4112130ac3d7c200a7adbd4d01bdb6546c222007#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the deadline, builds the EIP-712 digest and asserts that ecrecover returns the owner (line 573); there is no ERC-1271 call although the comment and an interface declaration mention it. valid: a signature by a throwaway key passes. nostub/stub: a junk signature reverts with and without an owner whose code answers the ERC-1271 magic value. approve: the holder can still approve directly. supply: totalSupply is zero at the block; deposit has only a zero-address guard (line 414), so tokens can appear again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub check shows an owner whose code answers the magic value is still refused; line 573 is the only signature check.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature held by another party is checked later; permit is the only recovery.
- Ruled out: proxy or copy: the code hash read at the block matches the dossier, the address is no proxy and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
