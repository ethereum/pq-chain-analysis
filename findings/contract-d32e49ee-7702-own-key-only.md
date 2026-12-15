---
id: contract-d32e49ee-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: 'A notice: a signed call is accepted for the account''s own key and refused for a different signature.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd32e49ee2ff16116855ab436efd789cc73ecbb84'
  code: bytecode
  code_url: https://etherscan.io/address/0xd32e49ee2ff16116855ab436efd789cc73ecbb84#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ed59587af8d7e156707539b9a4a22e7b3cac1a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0xd32e49ee2ff16116855ab436efd789cc73ecbb84'
  has: 63fa7b71ab
  says: the runtime code compares the call's selector with the entry's
  for:
  - evidence-1
- id: own
  call: '0xce7d0f06d724df2c4582680704152016756d67c6'
  data: '0xfa7b71ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d32e49ee2ff16116855ab436efd789cc73ecbb84000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041384ea7e18a9138b87d729f124192d2f4e6f433524d3b18895bce5ceee154ed242a8da74adfaffe216bef51328ed62bcc8cdeef2b621ed0915e0784086ea635c91c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xce7d0f06d724df2c4582680704152016756d67c6':
      code: '0xef0100d32e49ee2ff16116855ab436efd789cc73ecbb84'
  says: on an account given this delegation, the call with the account's own key's signature returns
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xce7d0f06d724df2c4582680704152016756d67c6'
  data: '0xfa7b71ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d32e49ee2ff16116855ab436efd789cc73ecbb84000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414c1d690aaa97693bf91ecff1256c7c2872a6c8a3a7e30f606d08b63a2ff28ee77f5815159e793d140656838310f5efba67672780210af50e7dc81bf7f521cd191c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  override:
    '0xce7d0f06d724df2c4582680704152016756d67c6':
      code: '0xef0100d32e49ee2ff16116855ab436efd789cc73ecbb84'
  says: the same call with a different signature reverts
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xd32e49ee, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action is empty: a notice must say what to do first; title claims a check against the account
    itself, which the differential (random-looking r,s vs own sig) does not show; state (live/dormant) is not stated
    from guards read'
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    from the account''s own key and refuses a different signature (bytecode-level differential, found with a local
    fork trace) (candidate, bytecode evidence: unverified code); the refuter disagreed on three points the reader
    resolved: an empty action is allowed on a candidate, the neutral title is the one every accepted PQ-20 bytecode
    card uses and its claim is scoped to the differential, and the card states no live or dormant state; kept for
    the verifier to judge.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own returns and other reverts (0x5cd5d233) on an account given this delegation; they differ only in signature bytes (offsets 843-968); claims are scoped to these calls."
  claims: "22cc616477e86ce185781141fd41912c1c039a4a17bc47896211e1b0fce0fe7f"
related: []
---

## What happens

With a throwaway account given only this delegation, a signed call carrying that account's own key's signature returns. The same call with a different signature reverts.

## Evidence

- [Unverified code](https://etherscan.io/address/0xd32e49ee2ff16116855ab436efd789cc73ecbb84#code) takes a signed call that the account's own key can sign.

## Reviewer notes

### Mechanism

entry shows the runtime code compares the call selector; own and other differ only in the signature bytes, on an account whose code is the delegation to this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Only the one different signature tried is shown refused (other); nothing wider is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
