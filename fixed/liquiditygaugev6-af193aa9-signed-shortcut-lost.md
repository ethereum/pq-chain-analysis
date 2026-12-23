---
id: liquiditygaugev6-af193aa9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit works only through ecrecover; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: fn
  source: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the function named permit is declared here
  for:
  - what
- id: rec
  source: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: nopermit1271
  bytecode: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x3fc5566293efac71ad0056af7f401530b5eb027a9af4a0a7b38ad00e52e17bf8'
  - '0x37d790562ca7553fad9d5a044a47aaa44cf667844ee54ce039929270d05e7a73'
  is: 'true'
  says: permit accepts a valid signature of its owner
  for:
  - what
- id: other
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x3fc5566293efac71ad0056af7f401530b5eb027a9af4a0a7b38ad00e52e17bf8'
  - '0x37d790562ca7553fad9d5a044a47aaa44cf667844ee54ce039929270d05e7a73'
  reverts: true
  says: the same signature for another owner is refused
  for:
  - what
- id: stub
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x3fc5566293efac71ad0056af7f401530b5eb027a9af4a0a7b38ad00e52e17bf8'
  - '0x37d790562ca7553fad9d5a044a47aaa44cf667844ee54ce039929270d05e7a73'
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner address that holds code answering the ERC-1271 magic value is refused on a bad signature
  for:
  - what
- id: approve
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xaf193aa9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == owner with no ERC-1271 branch (selector absent, stub refused); valid check passes, so the path is live; approve works."
  claims: "f21fb809116d5c270eb8379e6635a5f5840831a4b356298159c03dbedaea8da9"
related: []
---

## What happens

permit approves a spender only if ecrecover returns the owner. It never asks the owner's account through ERC-1271, so a holder whose account takes real code can no longer sign a permit. The holder's own approve call still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xaf193aa92ae726ab1bd87b57a7574ad0549f1e76#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

rec shows the compare of the recovery with the owner; nopermit1271 shows the code holds no ERC-1271 selector; valid and other show permit passing for the owner's signature and failing for another owner; stub shows an owner address that holds code answering the magic value is refused on a bad signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: nopermit1271 and stub show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
