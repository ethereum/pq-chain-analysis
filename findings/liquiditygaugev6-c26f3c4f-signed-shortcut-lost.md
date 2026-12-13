---
id: liquiditygaugev6-c26f3c4f-signed-shortcut-lost
format: 2
title: Gauge permit stops working for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; a direct approve still works, and no shares exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xc26f3c4f14e90649260a19896e27674ba188862e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders whose accounts will take real code to use approve instead of permit.
evidence_level: source
checks:
- id: name
  source: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract is titled LiquidityGaugeV6
  for:
  - notes
- id: recover
  source: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  file: LiquidityGaugeV6.vy
  lines:
  - 526
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b0'
  - 1
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: true
  says: a direct approve from a holder returns true
  for:
  - action
  - justification
  - what
- id: permit-live
  call: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - 1
  - 4102444800
  - 27
  - '0x9e32ee216225d9ce1059b38cf052ec5013ebeee86fff1c23ea0a4fb136dacb25'
  - '0x772b65a93bf7e3cab587ab86ef7659ce27aba4348efd9e1a3e66e1e93bc13a56'
  is: true
  says: permit executes for the owner's own valid signature
  for:
  - notes
- id: stub-asked
  call: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000c0'
  - '0x00000000000000000000000000000000000000b0'
  - 1
  - 4102444800
  - 27
  - '0x9e32ee216225d9ce1059b38cf052ec5013ebeee86fff1c23ea0a4fb136dacb25'
  - '0x772b65a93bf7e3cab587ab86ef7659ce27aba4348efd9e1a3e66e1e93bc13a56'
  override:
    '0x00000000000000000000000000000000000000c0':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts: true
  says: with ERC-1271-answering code at the owner, a signature that does not recover to it still reverts
  for:
  - evidence-1
  - justification
  - what
- id: stub-control
  call: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000c0'
  - '0x00000000000000000000000000000000000000b0'
  - 1
  - 4102444800
  - 27
  - '0x9e32ee216225d9ce1059b38cf052ec5013ebeee86fff1c23ea0a4fb136dacb25'
  - '0x772b65a93bf7e3cab587ab86ef7659ce27aba4348efd9e1a3e66e1e93bc13a56'
  reverts: true
  says: the same call with no code at the owner reverts too
  for:
  - what
- id: supply
  call: '0xc26f3c4f14e90649260a19896e27674ba188862e'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no shares exist at the block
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
- who: r-0xc26f3c4f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573), ERC-1271 stub still reverts, approve takes no signature (526-527), permit-live shows path live, totalSupply 0."
  claims: "f98162a2581619c06ee1bcb78807759e41ab391eab49e1a233cbed0cacf3aef9"
related: []
---

## What happens

A holder can approve a spender by a signed permit or by a direct approve call. Permit accepts only what ecrecover returns as the owner; it never asks the owner's account. An owner whose account takes real code loses permit, not approve. No shares exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xc26f3c4f14e90649260a19896e27674ba188862e#code) requires ecrecover to equal the owner and has no other signature path.

## Reviewer notes

### Mechanism

recover: the permit requires ecrecover to equal the owner. permit-live: a valid signature of a throwaway key passes. stub-asked: an owner with code that answers the ERC-1271 magic value still fails, as stub-control (same call, no code) does. approve-src and approve-call: the direct path takes no signature. supply: no shares exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub-asked shows an owner with code that answers the magic value is not accepted, same as stub-control.
- Ruled out: a closed path: permit-live shows the function runs for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
