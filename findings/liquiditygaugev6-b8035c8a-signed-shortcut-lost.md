---
id: liquiditygaugev6-b8035c8a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit rests on ECDSA recovery alone; the holder's direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6#code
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
- id: title
  source: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: recover
  source: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit's signature test is the recovery compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permitok
  call: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x0bba0bee2eba607762e5d2bd02774833685ba7bc2eaa1687765ff3d87b5b8de1'
  - '0x3d0d0ec4545ba4f240522c7f9666a441d3ef97576207ed713541de5b568b64f2'
  is: true
  says: a valid signature by a key with no code is accepted
  for:
  - what
- id: permitstub
  call: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa7a1c2b00c3b11bd786127f29a21a15b255aa3ea7fdb3032072f6cd354a8c946'
  - '0x1ba79680082c6d40108027b7498685e364b4737178571d88fab5770a0080d727'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'owner address holding code that answers the magic value, signature by another key: refused'
  for:
  - justification
  - what
- id: permitnostub
  call: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa7a1c2b00c3b11bd786127f29a21a15b255aa3ea7fdb3032072f6cd354a8c946'
  - '0x1ba79680082c6d40108027b7498685e364b4737178571d88fab5770a0080d727'
  reverts: true
  says: 'same call with no code at the owner: refused alike'
  for:
  - what
- id: approvestub
  call: '0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same account holding that code calls approve and it succeeds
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
- who: r-0xb8035c8a, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) only checks ecrecover==owner, permitstub/permitnostub revert alike, permitok accepts a valid signature (live), approvestub succeeds"
  claims: "9db11864bb781234e5bc791d4744d2bb5f3ee6823ab0eed06333426ed884363e"
related: []
---

## What happens

The gauge's permit accepts a signature only if ECDSA recovery returns the owner, and it never asks the owner's account. A holder whose account takes real code can no longer sign a permit; the holder's own approve call still works. Total supply reads 0, and a valid permit signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xb8035c8aeefe37a43195da5259d1fb3f06cfc0b6#code) ends in an ECDSA recovery compared with the owner.

## Reviewer notes

### Mechanism

recover: the permit's only signature test is the recovery compared with the owner. permitstub vs permitnostub: an owner address holding code that answers the ERC-1271 magic value is refused exactly as one without code, so the account is not asked. permitok: a valid signature is accepted. approvestub: approve from that account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signature branch for owners with code: permitstub and permitnostub revert alike, so none was reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
