---
id: liquiditygaugev6-40fba6b5-signed-shortcut-lost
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
  address: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x40fba6b5a72b0725785c8c482367abe7ffd49b93#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly from the holder's address after moving it to real code; permit no longer accepts
  its signature.
evidence_level: source
checks:
- id: ecrec
  source: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  fn: symbol()(string)
  is: hemBTCUSDT-gauge
  says: the token's symbol is hemBTCUSDT-gauge
  for:
  - what
- id: valid
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x41baebf3ba73c510ec5b55b20434449da4907cea1bc11182426118191ebda454'
  - '0x7466304f6a0cc533e0a1f25f58a9240a1f8c3818f572a29cd144b2c4f5890c74'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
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
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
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
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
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
- id: supply
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is 0
  for:
  - what
- id: killed
  call: '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: lpbal
  call: '0xce355f62296e96aae9f053f4ccb5965fc54dcd1d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40fba6b5a72b0725785c8c482367abe7ffd49b93'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40fba6b5, the row's refuter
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
  claims: "060cf1348a46f69d60a6713954acaab9168565298210383a13d9323d0252931c"
related: []
---

## What happens

The hemBTCUSDT gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. No gauge token exists yet, so the path is dormant; the gauge is not killed.

## Evidence

- [permit](https://etherscan.io/address/0x40fba6b5a72b0725785c8c482367abe7ffd49b93#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) checks owner and deadline, builds the EIP-712 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573); the ERC1271 interface is declared but never called on this path. approve (line 514) sets the allowance for msg.sender with no signature. totalSupply is 0 and the gauge holds no LP tokens at the block; is_killed is false, which only stops CRV emissions in _checkpoint and gates neither deposit nor permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub check shows an owner whose code answers the magic value is still refused, and line 573 is the only check.
- Ruled out: a fault that breaks by itself: no gas amount is fixed for the recovery and the family has no failing replay.
- Ruled out: a copy elsewhere: the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
