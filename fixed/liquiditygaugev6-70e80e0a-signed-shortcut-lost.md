---
id: liquiditygaugev6-70e80e0a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer approve by signature; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, and do not rely on permit
  afterwards.
evidence_level: source
checks:
- id: permitdecl
  source: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function declaration
  for:
  - evidence-1
- id: ecrec
  source: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is accepted only if ECDSA recovery equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2000000000000000000000000000000000000002'
  - 1000
  - 4000000000
  - 28
  - '0x9e6f47d7ba13f6577f1d9e1a62f7ebe4f17ef0449d690af32d3328c3ca20f180'
  - '0x32e25bc9514b242e3508ae998189a11ed0e2604aa1f8c8284043c3058cc16601'
  says: a correct signature by a throwaway key is accepted
  is: 'true'
  for:
  - justification
  - what
- id: badsig
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2000000000000000000000000000000000000002'
  - 1000
  - 4000000000
  - 28
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x32e25bc9514b242e3508ae998189a11ed0e2604aa1f8c8284043c3058cc16601'
  says: a wrong signature reverts
  reverts: true
  for:
  - what
- id: stub
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2000000000000000000000000000000000000002'
  - 1000
  - 4000000000
  - 28
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x32e25bc9514b242e3508ae998189a11ed0e2604aa1f8c8284043c3058cc16601'
  says: the same wrong signature still reverts when the owner has code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: approve
  call: '0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2000000000000000000000000000000000000002'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: the direct approve from the same account works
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
- who: r-0x70e80e0a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; valid/badsig/stub/approve calls and supply 0, is_killed false read as stated."
  claims: "69e5628a04bdf8293134ab61def84a5472b1534fc8cd2418ec2badee306b96a3"
related: []
---

## What happens

The gauge token accepts a permit only if ECDSA recovery returns the owner. Total supply reads 0 and the killed flag reads false; a valid signature is accepted. A holder whose account takes real code stops being recovered, so its permit fails; a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x70e80e0ada57af6a6040132ffb6ca3e5adf87b9f#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

permitdecl shows the permit declaration and ecrec the recovery compared with the owner. valid shows a correct signature accepted; badsig and stub show a wrong signature reverts both with and without an ERC-1271-answering stub at the owner, so no such check is seen. approve shows the direct approve from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stub reverts like badsig for the same wrong signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
