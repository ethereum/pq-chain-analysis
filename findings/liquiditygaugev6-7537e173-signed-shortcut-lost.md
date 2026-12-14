---
id: liquiditygaugev6-7537e173-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for such a holder; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7537e173755d29b33019e3d02acf8a43ecaf1787#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call, or move the holder's account to real code only after finishing signed permits.
evidence_level: source
checks:
- id: rec
  source: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: live
  call: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9df72e9d9c569a2cb996a822bac09e8bf0e6d0efcb4acbbd5e76a15f31450ace36847f5f62efea299a9b047c40b4d15e232a0fa70510472645a3975e7b46a5c5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit with a valid signature of a throwaway owner returns true
  for:
  - what
- id: livestub
  call: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9df72e9d9c569a2cb996a822bac09e8bf0e6d0efcb4acbbd5e76a15f31450ace36847f5f62efea299a9b047c40b4d15e232a0fa70510472645a3975e7b46a5c5'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call with ERC-1271-answering code at the owner gives the same result
  for:
  - notes
- id: direct
  call: '0x7537e173755d29b33019e3d02acf8a43ecaf1787'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '5'
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: 'true'
  says: approve by the owner succeeds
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
- who: r-0x7537e173, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: line 573 compares ecrecover to _owner; live permit call returns true, killed false, supply 0; direct approve by the owner succeeds, so only the signed path is lost"
  claims: "f4500740f355bbd681bc48cee3b4df3d10996cf30a7eed57fc18dd2a3047c52a"
related: []
---

## What happens

The gauge's permit accepts a valid owner signature by comparing the ecrecover result with the owner. Total supply is 0 and the killed flag reads false; a valid signature is accepted today. An owner whose account takes real code is no longer recovered; approve by the owner still works.

## Evidence

- [permit](https://etherscan.io/address/0x7537e173755d29b33019e3d02acf8a43ecaf1787#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

rec shows the permit compares the ecrecover result with the owner. live shows a valid signature of a throwaway key is accepted; livestub shows the same call with ERC-1271-answering code at the owner gives the same result today. direct shows approve by the owner works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed flag read by supply and killed; live shows the signed path runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
