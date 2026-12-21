---
id: liquiditygaugev6-e1750a89-signed-shortcut-lost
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
  address: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xe1750a89efd12fdd5743f93abff18f5410d39d29#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecrec
  source: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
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
  source: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: the only other guard on permit is the deadline
  for:
  - what
- id: deposit
  source: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  file: LiquidityGaugeV6.vy
  lines:
  - 407
  - 416
  has: assert _addr != empty(address)
  says: deposit has no guard other than a non-zero recipient
  for:
  - what
- id: supply
  call: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: lpbal
  call: '0xb2ee8f9622c5a480928836c0575df7d150f72d98'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  is: 0
  says: the gauge holds none of its LP token, the only token it ever received
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  is: 0
  says: the gauge holds no ETH
  for:
  - notes
- id: valid
  call: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x76fff2e9b5b33cabe038cab3d3a05da7dc0e2a7a60df17abe0079f16999ee46b'
  - '0x3eafa7552bb93fc2deeade650a7f69fc606209d13acd76d0958fe65cf2a2cd3b'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x76fff2e9b5b33cabe038cab3d3a05da7dc0e2a7a60df17abe0079f16999ee46b'
  - '0x76fff2e9b5b33cabe038cab3d3a05da7dc0e2a7a60df17abe0079f16999ee46b'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x76fff2e9b5b33cabe038cab3d3a05da7dc0e2a7a60df17abe0079f16999ee46b'
  - '0x76fff2e9b5b33cabe038cab3d3a05da7dc0e2a7a60df17abe0079f16999ee46b'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xe1750a89efd12fdd5743f93abff18f5410d39d29'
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
- who: r-e1750a89, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiquidityGaugeV6 token: permit passes only when ECDSA recovers the owner (line 573); the declared
    ERC-1271 interface is never called (an owner whose code returns the magic value is refused); a holder whose
    account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; dormant (no supply yet, gauge not
    killed); any LP holder can deposit and make it live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; stub check refused, approve (line 527) works; totalSupply 0 states the path dormant"
  claims: "b7a5f741aad03f96977ae0cf45b2ef687d5536cb73becb101bbb1db23c3feb07"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code loses permit, but approve from the holder still works. No gauge token exists at the block, so the path is dormant; any LP holder can deposit and make it live.

## Evidence

- [permit](https://etherscan.io/address/0xe1750a89efd12fdd5743f93abff18f5410d39d29#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline (line 559), builds the EIP-712 digest with the owner's nonce and asserts ecrecover equals the owner (line 573), then sets the allowance. There is no ERC-1271 call. approve (line 527) sets the allowance for msg.sender directly. deposit (lines 407-432) is open to anyone holding the LP token; totalSupply is 0 at the block, and the gauge holds neither ETH nor LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value is still refused; the isValidSignature interface declared at line 28 is never called by permit.
- Ruled out: a pause or kill on permit: permit has only the owner and deadline guards; is_killed (false at the block) affects only CRV emissions.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
