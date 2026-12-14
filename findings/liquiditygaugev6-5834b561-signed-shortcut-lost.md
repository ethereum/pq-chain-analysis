---
id: liquiditygaugev6-5834b561-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit signatures from an account with real code would fail; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5834b561f0d5b28fa93d2785f37cac68302b5aed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving an account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  file: LiquidityGaugeV6.vy
  says: permit accepts a signature only if ecrecover returns the owner
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  file: LiquidityGaugeV6.vy
  says: approve sets the allowance for the caller with no signature
  lines:
  - 513
  - 530
  has: def approve(
  for:
  - action
  - what
- id: validnocode
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1E2f507C76D8b9076b3c6B85127ADb2B67e5b5eD'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '2000000000'
  - '28'
  - '0xc78e2f749ec6ed898fcdea611a58ddbf860c1e2bf758937e9d232d08023a9937'
  - '0x6449ab8006d2a33077a5bca81ef02570002a20e6a5a4ef3878838c1ba7f7e0b8'
  says: a valid signature from an owner with no code is accepted
  is: true
  for:
  - what
- id: wrongnocode
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1E2f507C76D8b9076b3c6B85127ADb2B67e5b5eD'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '2000000000'
  - '28'
  - '0x6449ab8006d2a33077a5bca81ef02570002a20e6a5a4ef3878838c1ba7f7e0b8'
  - '0xc78e2f749ec6ed898fcdea611a58ddbf860c1e2bf758937e9d232d08023a9937'
  says: a wrong signature from an owner with no code reverts
  reverts: true
  for:
  - justification
  - what
- id: wrongstub
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1E2f507C76D8b9076b3c6B85127ADb2B67e5b5eD'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '2000000000'
  - '28'
  - '0x6449ab8006d2a33077a5bca81ef02570002a20e6a5a4ef3878838c1ba7f7e0b8'
  - '0xc78e2f749ec6ed898fcdea611a58ddbf860c1e2bf758937e9d232d08023a9937'
  says: the same wrong signature still reverts when the owner has code answering the ERC-1271 magic value
  reverts: true
  override:
    '0x1e2f507c76d8b9076b3c6b85127adb2b67e5b5ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approvedirect
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x1E2f507C76D8b9076b3c6B85127ADb2B67e5b5eD'
  is: true
  says: approve works by a direct call from the holder
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: bal
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1E2f507C76D8b9076b3c6B85127ADb2B67e5b5eD'
  is: '0'
  says: the signer reads a balance of 0
  for:
  - what
- id: killed
  call: '0x5834b561f0d5b28fa93d2785f37cac68302b5aed'
  fn: is_killed()(bool)
  is: false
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
- who: r-0x5834b561, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); wrongstub shows an ERC-1271 stub changes nothing; direct approve works; supply 0 and killed false read."
  claims: "7744e39f3ed1293d95016fbe24515c4b1d33c99ba098aa5d2d550e0d515d3b31"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner, and never asks the owner's account. A holder can still approve a spender with a direct approve call. Total supply is 0 and no one holds a balance at the block; the killed flag reads false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x5834b561f0d5b28fa93d2785f37cac68302b5aed#code) accepts a signature only when ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows the permit check compares the ecrecover result with the owner. wrongnocode and wrongstub run the same call with a wrong signature; the owner's account answering the ERC-1271 magic value in wrongstub changes nothing. validnocode accepts a valid signature. approvedirect shows the direct approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with real code: wrongstub reverts with the stub in place, as wrongnocode does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
