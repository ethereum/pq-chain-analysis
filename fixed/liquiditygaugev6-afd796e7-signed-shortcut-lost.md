---
id: liquiditygaugev6-afd796e7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for an owner that moves to real code; the owner's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xafd796e7c579ee49851dba31ad9eec4abdc0f31a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of a permit before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: recover
  source: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - '0x1c'
  - '0xe65461f1738adac4186308ddededdbc62f937fb18389d0153ae5e60f77905ebd'
  - '0x78fd81200def31a472cfb1e1cdb56347e32dff8329bd27e65011611026e595fa'
  is: 'true'
  says: a valid signature by the owner is accepted by permit
  for:
  - what
- id: bad
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - '0x1b'
  - '0x8b2a1e657718fa94100ee8cdf18a729e82d8bf3e98f199a4b2f803a9865a8fda'
  - '0x56360feba845926f0448f2acab6fc09327be5118925248ea974ffbd119c7635d'
  reverts: true
  says: a signature by another key is refused
  for:
  - what
- id: stub
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - '0x1b'
  - '0x8b2a1e657718fa94100ee8cdf18a729e82d8bf3e98f199a4b2f803a9865a8fda'
  - '0x56360feba845926f0448f2acab6fc09327be5118925248ea974ffbd119c7635d'
  override:
    '0x1a642f0e3c3af545e7acbd38b07251b3990914f1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with the same bad signature, an owner address that holds code returning the magic value is still refused
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  is: 'true'
  says: the holder's own approve call works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xafd796e7c579ee49851dba31ad9eec4abdc0f31a'
  fn: is_killed()(bool)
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
- who: r-0xafd796e7, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); good/bad/stub/approve calls confirm it; no kill guard in permit, and the good call succeeds, so the path is live."
  claims: "3a6f3287121679a6a8af207eb3776f0f239b3863400eef61dad65ce3cfed9435"
related: []
---

## What happens

Permit sets an allowance when the signature recovers to the owner. An owner address holding code that returns the magic value is still refused. The holder's own approve works. Total supply reads 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xafd796e7c579ee49851dba31ad9eec4abdc0f31a#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

recover shows the equality test; good and bad show a valid and a wrong signature; stub shows the wrong signature is still refused when the owner address holds code returning the magic value; approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: the owner's code returning the magic value changes nothing, so no ERC-1271 path answers for owners with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
