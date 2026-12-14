---
id: liquiditygaugev6-89cb140f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit is ecrecover-only, so a holder whose account takes real code loses it; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89cb140f8ff35633d44224400604173d9482b114'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x89cb140f8ff35633d44224400604173d9482b114#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly instead of signing a permit before moving the account to real code.
evidence_level: onchain
checks:
- id: pfn
  source: '0x89cb140f8ff35633d44224400604173d9482b114'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - evidence-1
- id: sig
  source: '0x89cb140f8ff35633d44224400604173d9482b114'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x15021aA1E7ce5389455f4De05C27FE4483F5f99e'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xec645172c6d0bcad5fd709014bb51618f8d372b8ca5ee144f411d399c5aee5c2'
  - '0x11fce0fc772357a4a6b3493e3af99f7f0a66e3d7f5c30b5313c515d42a9481d6'
  says: a valid signature of a throwaway key is accepted today
  is: true
  for:
  - what
- id: bad
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x15021aA1E7ce5389455f4De05C27FE4483F5f99e'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xec645172c6d0bcad5fd709014bb51618f8d372b8ca5ee144f411d399c5aee5c2'
  - '0x11fce0fc772357a4a6b3493e3af99f7f0a66e3d7f5c30b5313c515d42a9481d6'
  says: a wrong signature is refused
  reverts: true
  for:
  - what
- id: stub
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x15021aA1E7ce5389455f4De05C27FE4483F5f99e'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xec645172c6d0bcad5fd709014bb51618f8d372b8ca5ee144f411d399c5aee5c2'
  - '0x11fce0fc772357a4a6b3493e3af99f7f0a66e3d7f5c30b5313c515d42a9481d6'
  says: the same wrong signature is still refused when the owner holds code answering the ERC-1271 magic value
  reverts: true
  override:
    '0x15021aa1e7ce5389455f4de05c27fe4483f5f99e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: direct
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x15021aA1E7ce5389455f4De05C27FE4483F5f99e'
  is: true
  says: a holder approves a spender directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x89cb140f8ff35633d44224400604173d9482b114'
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
- who: r-0x89cb140f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub with ERC-1271 code reverts like bad, live signature accepted, approve works directly; supply 0, killed false."
  claims: "a440d0371e444994cc9b7c163b197507678535ebb750684ad456795f4534abb2"
related: []
---

## What happens

Its permit accepts a signature only when ecrecover returns the owner, with no ERC-1271 branch. An owner address that holds code and answers the ERC-1271 magic value is still refused. Total supply is 0 and the killed flag reads false; approve works directly.

## Evidence

- [permit](https://etherscan.io/address/0x89cb140f8ff35633d44224400604173d9482b114#code) asserts that ecrecover returns the owner.

## Reviewer notes

### Mechanism

sig shows the recovery compared with the owner; live accepts a valid signature of a throwaway key; bad and stub revert alike for a wrong signature, the stub owner answering the magic value; direct shows approve from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub reverts like bad, so the code holder is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
