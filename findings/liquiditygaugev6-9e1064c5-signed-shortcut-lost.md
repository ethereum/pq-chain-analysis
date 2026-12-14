---
id: liquiditygaugev6-9e1064c5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses permit only; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the account itself before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46'
  - '0x00000000000000000000000000000000000000b2'
  - 1000
  - 2000000000
  - 27
  - '0x2c2e2fb0eb820fe21543dbfe180fc43eb08632fec332435e784e329fcc9ef0a4'
  - '0x7d14a99d032380546133d5e6f37eb80dc282415674dc0e5579c1c5cc97732ded'
  is: true
  says: a valid signature by a throwaway key with no code is accepted
  for:
  - what
- id: wrong-nostub
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46'
  - '0x00000000000000000000000000000000000000b2'
  - 1000
  - 2000000000
  - 28
  - '0x2c2e2fb0eb820fe21543dbfe180fc43eb08632fec332435e784e329fcc9ef0a4'
  - '0x7d14a99d032380546133d5e6f37eb80dc282415674dc0e5579c1c5cc97732ded'
  reverts: true
  says: a bad signature reverts
  for:
  - what
- id: wrong-stub
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46'
  - '0x00000000000000000000000000000000000000b2'
  - 1000
  - 2000000000
  - 28
  - '0x2c2e2fb0eb820fe21543dbfe180fc43eb08632fec332435e784e329fcc9ef0a4'
  - '0x7d14a99d032380546133d5e6f37eb80dc282415674dc0e5579c1c5cc97732ded'
  override:
    '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve-stub
  call: '0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - 1000
  from: '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46'
  override:
    '0x6c5ff8c176a21b6bcb031fb785d4721ab65e7b46':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve succeeds from an account that has that code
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
- who: r-0x9e1064c5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); wrong-stub reverts with ERC-1271 code at owner; approve works from code; supply 0, killed false read."
  claims: "593ca0f60b6a840b8d8608b0488d6a2844daac6d6a06e60070d9675c43a4120e"
related: []
---

## What happens

The permit function accepts a signature only when ECDSA recovers the owner's own address. Total supply reads 0 and the killed flag reads false; a valid signature is accepted. A holder whose account takes real code loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0x9e1064c5c3dd9eca6dccf6e9a4acb39f13e4ae0c#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

ecr reads the comparison of the recovered address with the owner in permit. wrong-nostub and wrong-stub are the same call with a bad signature, without and with ERC-1271-answering code at the owner: both revert. good shows a valid signature of a key with no code is accepted. approve-stub shows approve works from an owner with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: wrong-stub reverts as wrong-nostub does, though the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
