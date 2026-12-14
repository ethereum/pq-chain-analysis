---
id: contract-5326b6d7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops for such holders while approve from the holder still works; the signed path is live.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x5326b6d70842ac2f391e393c373164fe8af390b9#code
  copies: 68
  family: 0350702207820996cd1cd6fe26cfe51e
  upgradeable: 'no'
  admin: '0xed96c1519060d8ef03310cc19c1235cc069dff93'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before moving their account to real code.
evidence_level: bytecode
checks:
- id: valid-sig
  call: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x99189f5fe0970dbe0bb07ecc69b8f7de613cb8f3'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x7ece47b700a76edec014a0a4f6ee70306fb24d6a250b1870a6cf4d31d845438c'
  - '0x766f0926de193476e8297ee9e0747c40ecca2a1789d3cdb1a0a2ceaea31f9075'
  says: a valid signature by an account with no code is accepted by permit (call succeeds)
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: stub-bad
  call: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x99189f5fe0970dbe0bb07ecc69b8f7de613cb8f3'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x7ece47b700a76edec014a0a4f6ee70306fb24d6a250b1870a6cf4d31d845438c'
  - '0x766f0926de193476e8297ee9e0747c40ecca2a1789d3cdb1a0a2ceaea31f9075'
  reverts: true
  override:
    '0x99189f5fe0970dbe0bb07ecc69b8f7de613cb8f3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with a stub answering the ERC-1271 magic value at the owner, a signature recovering to another address reverts
  for:
  - justification
  - what
- id: plain-bad
  call: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x99189f5fe0970dbe0bb07ecc69b8f7de613cb8f3'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x7ece47b700a76edec014a0a4f6ee70306fb24d6a250b1870a6cf4d31d845438c'
  - '0x766f0926de193476e8297ee9e0747c40ecca2a1789d3cdb1a0a2ceaea31f9075'
  reverts: true
  says: the same call without the stub reverts
  for:
  - justification
  - what
- id: approve
  call: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  from: '0x99189f5fe0970dbe0bb07ecc69b8f7de613cb8f3'
  is: true
  says: approve from the holder returns true
  for:
  - action
  - justification
- id: supply
  call: '0x5326b6d70842ac2f391e393c373164fe8af390b9'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: total supply is 1000000000000000000000
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5326b6d7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only, approve works; live (supply nonzero, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a valid sig (valid-sig), reverts for a mismatched sig with and without an ERC-1271 stub (stub-bad, plain-bad); approve works (approve); supply read (supply); path live."
  claims: "a8dbf376389a1ba9afa6c6f994b05cd3c60a2c2906b27ed8947c290f68faa157"
related: []
---

## What happens

A permit signed by an account without code is accepted; a signature that recovers to another address reverts, also when the owner's account answers the ERC-1271 magic value. Total supply is 1000000000000000000000 at the block, so the permit path has holders.

## Evidence

- [Permit](https://etherscan.io/address/0x5326b6d70842ac2f391e393c373164fe8af390b9#code) accepts a valid signature at the block.
- [Total supply](https://etherscan.io/address/0x5326b6d70842ac2f391e393c373164fe8af390b9#readContract) is 1000000000000000000000 at the block.

## Reviewer notes

### Mechanism

valid-sig shows permit runs for a valid signature; stub-bad and plain-bad are the same call with and without a stub at the owner, and both revert; approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 68 addresses run this code.
- Ruled out: stub-bad against plain-bad: an owner whose account answers the magic value does not change the result.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
