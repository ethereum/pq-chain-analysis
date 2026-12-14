---
id: liquiditygaugev6-16a3a047-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ecrecover only; a holder can still approve directly. Total supply
  is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x16a3a047fc1d388d5846a73acdb475b11228c299#code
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
- id: ecrec
  source: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x258f4Ed0560E290A95066D9deE3628F2F179302B'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0x970911aa273e75bbe675f883ed6e8967b23a88de0b24161033194d48b53eec75'
  - '0x491a818c442d1025f7de8fffc2d66491e39ef2f94c1eb2a8e46034048d7e198b'
  is: 'true'
  says: a valid signature of an owner with no code is accepted
  for:
  - what
- id: stubrev
  call: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x258f4Ed0560E290A95066D9deE3628F2F179302B'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x258f4ed0560e290a95066d9dee3628f2f179302b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with the owner holding code that answers the ERC-1271 magic value, a bad signature is still refused
  for:
  - justification
  - what
- id: approve
  call: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x258f4Ed0560E290A95066D9deE3628F2F179302B'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - justification
  - what
- id: supply
  call: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x16a3a047fc1d388d5846a73acdb475b11228c299'
  fn: is_killed()(bool)
  args: []
  is: 'true'
  says: is_killed reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x16a3a047, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''no other check'' is wrong: permit also asserts owner nonzero and deadline; say no other
    signature check; action: left empty; could say holders approve directly (gauge killed, supply 0) (the card was
    edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag true; the refuter''s objection (the card said ''no other check'' although permit
    also asserts a non-zero owner and a deadline) was fixed by the author.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit line 573 asserts ecrecover == owner; stubrev shows ERC-1271 stub owner still refused; approve works; supply 0 and is_killed true state the path as dormant."
  claims: "db26c9f44c961fa7b2cc60dd8e4b1608590c9b39ab487ec3ca234695079c0381"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner, and it has no other signature check. A holder whose account takes real code loses permit but can still approve directly. Total supply is 0 and is_killed reads true.

## Evidence

- [permit](https://etherscan.io/address/0x16a3a047fc1d388d5846a73acdb475b11228c299#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec reads the permit line that compares the ecrecover result with the owner. valid shows a valid signature of a key with no code is accepted. stubrev shows an owner with code answering the ERC-1271 magic value is still refused on a bad signature. approve shows the direct call works. supply and killed read the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubrev: no ERC-1271 branch answers for an owner with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
