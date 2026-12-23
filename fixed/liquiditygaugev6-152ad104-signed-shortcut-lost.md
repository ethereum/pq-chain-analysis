---
id: liquiditygaugev6-152ad104-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only an ECDSA recovery; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x152ad1044935675cb31e0d4b205fcbd4c4507d65#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: onchain
checks:
- id: recover
  source: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: oksig
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '99999999999'
  - '27'
  - '0x3572f246c3e921076e591ff22664ce99c02d5d33146df5255bdaef77e8dcbb8f'
  - '0x14883807c432ff77f58cc2b7a36c225641ee14462843f2349d74b7f367c4dc82'
  is: 'true'
  says: a valid ECDSA permit signature of an account with no code is accepted
  for:
  - justification
  - what
- id: nostub
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: an invalid signature is refused when the owner has no code
  for:
  - notes
- id: no1271
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same invalid signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: 'true'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve works from an owner that has code
  for:
  - justification
  - what
- id: supply
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x152ad1044935675cb31e0d4b205fcbd4c4507d65'
  fn: is_killed()(bool)
  args: []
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
- who: r-0x152ad104, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; no1271/nostub revert alike, direct approve works, supply 0, is_killed false."
  claims: "c95aa6e634bef2ebd7ecf6b63188bbecf00989737403bb0b17c00b7674fe114f"
related: []
---

## What happens

The gauge token's permit accepts a signature only if ECDSA recovery returns the owner; a valid signature is accepted at the block. A holder whose account takes real code is never asked through ERC-1271, but approve still works for it. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x152ad1044935675cb31e0d4b205fcbd4c4507d65#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

recover shows the permit's check is an ecrecover equality with the owner. oksig shows a valid signature is accepted. no1271 shows the same garbage-signature call reverts with and without ERC-1271-answering code at the owner (nostub), so the owner is not asked. direct shows approve works from the owner. supply and killed show the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 and nostub revert alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
