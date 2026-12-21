---
id: liquiditygaugev6-a3316d13-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; a holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa3316d1319df5b2d1a025c4992673ec0fae97745#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly with approve before moving the account to real code.
evidence_level: source
checks:
- id: src-permit
  source: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's only signature check compares ecrecover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - 100
  - 4102444800
  - 27
  - '0x0b5a4f63c6c510a80febcca2e9f7cc5ce6a81ef15303cba7bf0a6cea0702bbc4'
  - '0x43ec3c298ed4070c99dd815addfb6bbe80654da1797bae1c34dab24dbe46adbc'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nocode
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 100
  - 4102444800
  - 27
  - '0x0b5a4f63c6c510a80febcca2e9f7cc5ce6a81ef15303cba7bf0a6cea0702bbc4'
  - '0x43ec3c298ed4070c99dd815addfb6bbe80654da1797bae1c34dab24dbe46adbc'
  reverts: true
  says: the same signature for another owner with no code reverts
  for:
  - what
- id: stub
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 100
  - 4102444800
  - 27
  - '0x0b5a4f63c6c510a80febcca2e9f7cc5ce6a81ef15303cba7bf0a6cea0702bbc4'
  - '0x43ec3c298ed4070c99dd815addfb6bbe80654da1797bae1c34dab24dbe46adbc'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call with ERC-1271-answering code at that owner reverts too
  for:
  - what
- id: approve
  call: '0xa3316d1319df5b2d1a025c4992673ec0fae97745'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 100
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: the holder's direct approve returns true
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
- who: r-0xa3316d13, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:571) only asserts ecrecover == _owner; valid accepted, ERC-1271 stub owner reverts like no-code; approve works; supply 0, killed false."
  claims: "9c7e3539050e121708a69bcd3ce4f5dc00caed4d34441add7cff4c07e94de434"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner; it has no other signature check. Total supply is 0 and the killed flag reads false; a valid signature is accepted. An owner address holding code that answers ERC-1271 is refused like any other; approve by the holder works.

## Evidence

- [permit](https://etherscan.io/address/0xa3316d1319df5b2d1a025c4992673ec0fae97745#code) accepts only an ecrecover match.

## Reviewer notes

### Mechanism

src-permit shows permit comparing ecrecover to the owner with no other signature check; stub and nocode show the same refusal for an owner address with and without ERC-1271-answering code; valid shows a signature by a throwaway key accepted; approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: stub reverts the same as nocode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
