---
id: contract-0e280419-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed approvals only; it can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e280419c5dc8ece223273da34df9288a334fc14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token's total supply is not zero, so holders exist
  for:
  - what
- id: live
  call: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b4965d793b8e6204480ee9277c620efda50e45f47043f613a49ceac153412972502cd8dc154e05aecd7f5ba617a8b4f7e16385022cfaf4f03c59278156c4db3b2'
  is: ''
  says: a permit signed by a throwaway key for its own address is accepted today and returns without reverting
  for:
  - evidence-1
  - justification
  - what
- id: noerc
  call: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b4965d793b8e6204480ee9277c620efda50e45f47043f613a49ceac153412972502cd8dc154e05aecd7f5ba617a8b4f7e16385022cfaf4f03c59278156c4db3b2'
  reverts: true
  says: the same permit naming an owner with no code and a signature that does not recover to it reverts
  for:
  - what
- id: stub
  call: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b4965d793b8e6204480ee9277c620efda50e45f47043f613a49ceac153412972502cd8dc154e05aecd7f5ba617a8b4f7e16385022cfaf4f03c59278156c4db3b2'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the identical call with the owner given code that answers the ERC-1271 magic value still reverts: the owner
    is never asked'
  for:
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the permit function
  for:
  - what
- id: no1271
  bytecode: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  call: '0x0e280419c5dc8ece223273da34df9288a334fc14'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's own approve call succeeds with no signature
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
- who: r-0x0e280419, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): the permit accepts a valid
    signature and never asks the owner through ERC-1271, approve works; live (supply nonzero); refuter agreed, no
    objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: supply, live permit, noerc vs stub (both revert), no1271 absent and the direct approve each back their sentence; permit is stated live from the accepted live call"
  claims: "54ea68851e2a48617d01432dc0918447266fcc9ee52dbd1dc4ab5a7fbe26b506"
related: []
---

## What happens

The token's total supply is not zero, and its permit accepts a valid ECDSA signature. Permit never asks an owner through ERC-1271: an owner given code that answers the magic value is still refused. A holder whose account takes real code can no longer sign permits, but can still approve directly.

## Evidence

- [Code page](https://etherscan.io/address/0x0e280419c5dc8ece223273da34df9288a334fc14#code): unverified bytecode, read by calls with and without an ERC-1271 stub at the owner.

## Reviewer notes

### Mechanism

Checks live and live-versus-stub show permit executes for a valid signature; noerc and stub differ only by code at the named owner and both revert; no1271 shows no ERC-1271 selector; approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub and no1271 show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
