---
id: liquiditygaugev6-319b3ec2-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754#code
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
  source: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply of the gauge token is 0
  for:
  - what
- id: killed
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  fn: is_killed()(bool)
  is: true
  says: the gauge is marked killed
  for:
  - what
- id: valid
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x572636f660ff124ec825affa62c29f5b1915d32bb31e240cd613ec771692a54f'
  - '0x03e5651ca4f6b90b062003e1985201065367f51772a61052a1996afecc0e258e'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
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
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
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
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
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
- id: killrate
  source: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: a killed gauge sets its CRV rate to 0
  for:
  - what
- id: dep0
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  fn: deposit(uint256)()
  args:
  - '0'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: ''
  says: a deposit call succeeds while the gauge is killed
  for:
  - what
- id: unkill
  source: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  file: LiquidityGaugeV6.vy
  lines:
  - 758
  - 760
  has: self.is_killed = _is_killed
  says: the factory admin can set the killed flag
  for:
  - notes
- id: admin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187'
  says: the factory's admin address
  for:
  - notes
- id: unkillcall
  call: '0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754'
  fn: set_killed(bool)()
  args:
  - 'false'
  from: '0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187'
  is: ''
  says: set_killed(false) from the factory admin succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-319b3ec2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the gauge is itself the token (supply 0, not absent) and being killed only stops CRV
    emissions; deposits stay open and the factory admin can unkill, so the card must not call the path dormant (the
    card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: gauge permit is ECDSA-only, direct approve open. The refuter''s objection
    is resolved: the card now says the killed gauge stays open to deposits and permit.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d5a380d70c25681beabac8cd4a9b9fdb87bcaec68e96762d09f71da81524d80c"
related: []
---

## What happens

The gauge token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code loses permit, but its own approve still works. The gauge is killed (no CRV rewards) and holds no deposits, but permit and deposits stay open.

## Evidence

- [permit](https://etherscan.io/address/0x319b3ec2945ee430d8418ae6e9e1e6f8abbbb754#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the owner is non-zero and the deadline (line 559), builds the EIP-2612 digest and asserts ecrecover equals the owner (line 573). The ERC-1271 interface is declared but never called, despite the docstring. approve (line 514) sets the allowance for msg.sender directly. totalSupply is 0 and is_killed is true at the block; killing sets the CRV rate to 0 (lines 241-243) and does not touch permit, approve or deposit (deposit(0) succeeds). The factory admin, a contract at the block, can call set_killed (lines 758-760); a simulated set_killed(false) from it succeeds. The code hash read matches the dossier's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value is still refused; isValidSignature is declared in an interface but never called.
- Ruled out: a rated issue: no fixed gas on the recovery (Vyper ecrecover forwards gas), and no signature held by another party is rechecked later.
- Ruled out: a closed path: killing only zeroes the CRV rate; deposit(0) succeeds and the factory admin can unkill the gauge.

### Questions

- Whose money would this gauge hold? It holds nothing at the block (total supply 0); by design it would hold users' deposited LP tokens, but no check here shows a deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
