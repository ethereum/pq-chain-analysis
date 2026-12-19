---
id: liquiditygaugev6-0e266267-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals stop for holders whose accounts take real code; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0e2662672adc42bb73d39196f9f557c11b4fccf9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrecover
  source: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA recovery to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: 'total supply is 0: nobody holds gauge tokens yet'
  for:
  - what
- id: valid
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  - '99999999999'
  - '28'
  - '0x3181ed2297a0ea3ca5f58db592ba644c5701dda2cc5dc2fe10ec3bdb56d81e59'
  - '0x5b545435dcc8cf30fab9f30e900aacc874fa197c29e60b26c9b51a485ce66a87'
  is: 'true'
  says: permit runs and succeeds for a valid signature of its owner
  for:
  - what
- id: nostub
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  - '99999999999'
  - '28'
  - '0x3181ed2297a0ea3ca5f58db592ba644c5701dda2cc5dc2fe10ec3bdb56d81e59'
  - '0x5b545435dcc8cf30fab9f30e900aacc874fa197c29e60b26c9b51a485ce66a87'
  reverts: true
  says: the same signature with another owner is refused
  for:
  - notes
- id: stub
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  - '99999999999'
  - '28'
  - '0x3181ed2297a0ea3ca5f58db592ba644c5701dda2cc5dc2fe10ec3bdb56d81e59'
  - '0x5b545435dcc8cf30fab9f30e900aacc874fa197c29e60b26c9b51a485ce66a87'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with code at the owner that answers the ERC-1271 magic value is still refused
  for:
  - justification
  - what
- id: approve
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: the direct approve works from a holder's own address
  for:
  - justification
  - what
- id: killed
  call: '0x0e2662672adc42bb73d39196f9f557c11b4fccf9'
  fn: is_killed()(bool)
  args: []
  is: 'true'
  says: the killed flag is true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0e266267, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: dormancy is stated from supply 0 alone; the gauge is killed yet deposit is unguarded
    so tokens can still be minted; action: empty; should tell the holder to use approve or rotate before migrating
    (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; total supply is 0 and the killed flag is read; a reviewer rejected the first card (an unbacked claim
    about what deposit checks) and the author narrowed it to supply and the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub with ERC-1271 code at owner still reverts, approve works; supply 0 and is_killed true state the path's state."
  claims: "c3b22894476a1ff44f74ad4551308c3aa4c5aca69c2e86bba96f01f174acdf68"
related: []
---

## What happens

permit accepts a signed approval only if ECDSA recovery returns the owner. A holder whose account takes real code is not asked through ERC-1271; approve still works. Total supply is 0 and no one holds a balance at the block; the gauge's killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x0e2662672adc42bb73d39196f9f557c11b4fccf9#code) compares the ECDSA recovery with the owner.

## Reviewer notes

### Mechanism

ecrecover shows permit compares the recovery with the owner. valid shows permit succeeds for a valid owner signature. nostub and stub give the same refusal with and without ERC-1271-answering code at the owner. approve shows the direct path. supply and killed give the state: total supply is 0 and the killed flag value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub refuses the same call that nostub refuses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
