---
id: liquiditygaugev6-6e5c4601-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only through ecrecover; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6e5c4601d45a7c21d3a839639a0ae500226c735e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve directly, before moving the account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: decl
  source: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the function is called permit
  for:
  - evidence-1
- id: ecr
  source: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x94965fd7eb9d7a46f41135611eca46f689329c29'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 57896044618658097711785492504343953926634992332820282019728792003956564819968
  - 27
  - '0xfdc816f54c50a9b8a04e656aa5b66e96c4021b9f2f8d0174919332dd873acf1b'
  - '0x51a73bf6f850325bc669d4020328d2f900ee43afeb4dc7e4a8d0e6112a06211a'
  is: true
  says: a valid owner signature is accepted
  for:
  - action
  - justification
  - what
- id: magic
  call: '0x94965fd7eb9d7a46f41135611eca46f689329c29'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  override:
    '0x94965fd7eb9d7a46f41135611eca46f689329c29':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub answers the ERC-1271 magic value
  for:
  - notes
- id: stub
  call: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x94965fd7eb9d7a46f41135611eca46f689329c29'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 57896044618658097711785492504343953926634992332820282019728792003956564819968
  - 27
  - '0xfdc816f54c50a9b8a04e656aa5b66e96c4021b9f2f8d0174919332dd873acf1b'
  - '0xfdc816f54c50a9b8a04e656aa5b66e96c4021b9f2f8d0174919332dd873acf1b'
  override:
    '0x94965fd7eb9d7a46f41135611eca46f689329c29':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with an owner answering the magic value, a bad signature still reverts
  for:
  - justification
  - what
- id: approve
  call: '0x6e5c4601d45a7c21d3a839639a0ae500226c735e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x94965fd7eb9d7a46f41135611eca46f689329c29'
  is: true
  says: the holder's direct approve works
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
- who: r-0x6e5c4601, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 path; stub with magic-value owner still reverts, direct approve works; supply 0 and killed false read."
  claims: "89dca514ed65f5deb95c7cf04ee37bac0aad41765ff2118214fd687959a8a874"
related: []
---

## What happens

Total supply is 0 and the killed flag reads false. permit accepts a valid ECDSA signature and does not ask an owner whose code answers ERC-1271. An owner whose account takes real code is not recovered, so permit fails; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x6e5c4601d45a7c21d3a839639a0ae500226c735e#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr shows permit recovers the signer with ecrecover and compares it to the owner. valid shows a valid signature is accepted for an owner without code; stub shows the same call with an owner whose code returns the ERC-1271 magic value (magic) and a bad signature reverts. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: stub reverts for an owner answering the magic value (magic).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
