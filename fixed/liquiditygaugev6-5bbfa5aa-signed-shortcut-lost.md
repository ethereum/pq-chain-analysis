---
id: liquiditygaugev6-5bbfa5aa-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for such holders while approve still works; total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve instead of permit before moving their account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid-sig
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 99999999999
  - 27
  - '0x6701b2a7cfda848556d3872c23aec09d19a4408b5867284c0f7fdb5097d3eeb8'
  - '0x38192189523ca1434f466e746eaa9694723b5bcbb415acb53c590c871b7e7472'
  says: a valid signature by a key with no code makes permit return true
  is: true
  for:
  - notes
- id: stub-bad
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 99999999999
  - 28
  - '0x6701b2a7cfda848556d3872c23aec09d19a4408b5867284c0f7fdb5097d3eeb8'
  - '0x38192189523ca1434f466e746eaa9694723b5bcbb415acb53c590c871b7e7472'
  says: with a stub answering the ERC-1271 magic value at the owner, a signature recovering to another address still
    reverts
  reverts: true
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: plain-bad
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 99999999999
  - 28
  - '0x6701b2a7cfda848556d3872c23aec09d19a4408b5867284c0f7fdb5097d3eeb8'
  - '0x38192189523ca1434f466e746eaa9694723b5bcbb415acb53c590c871b7e7472'
  says: the same call without the stub also reverts
  reverts: true
  for:
  - what
- id: approve
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  is: true
  says: approve from the holder returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - evidence-2
  - justification
  - what
- id: killed
  call: '0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e'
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
- who: r-0x5bbfa5aa, the row's refuter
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
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub and plain bad-signature calls both revert, approve returns true, totalSupply 0, is_killed false."
  claims: "227b3a01815c653bbc790fdf2f263500cc8634bc5a04ec76c188a942a6c5dade"
related: []
---

## What happens

permit accepts a signature only when ECDSA recovery returns the owner's address. An owner with code that answers the ERC-1271 magic value changes nothing; approve from the holder works. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e#code) compares the recovered address with the owner.
- [Total supply](https://etherscan.io/address/0x5bbfa5aaf3fc821590de3ea707eb234bb1ce805e#readContract) is 0 at the block.

## Reviewer notes

### Mechanism

ecrec shows the comparison; valid-sig shows permit runs for a valid signature; stub-bad and plain-bad are the same call with and without a stub at the owner, and both revert; approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub-bad against plain-bad: an owner with code answering the magic value does not change the result.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
