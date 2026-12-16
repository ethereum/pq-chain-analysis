---
id: contract-d77044fe-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: 'Notice only: it works while the account keeps the delegation, and it refuses another key''s signature.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd77044fe8c9fcbc033ec67b560c879fa869b751e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd77044fe8c9fcbc033ec67b560c879fa869b751e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account delegated to this logic; do not replace the delegation with real code.
evidence_level: bytecode
checks:
- id: own
  call: '0x885f7ea5429ce7c78fef7efa12bfc57097f2dc80'
  data: '0x57b7d72900000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000004123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415b37852aa5dfcdad317d1e00e3a239e03ec4deca8e3411178d977ad48ca01b340c496034e7bdcc558c2c2018addc90a256debfd76c7afedc81fa25a1b51e599c1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x885f7ea5429ce7c78fef7efa12bfc57097f2dc80':
      code: '0xef0100d77044fe8c9fcbc033ec67b560c879fa869b751e'
    '0x00000000000000000000000000000000000000bb':
      code: '0x5f3560e01c63a9059cbb146018575a5f19035f5260205ff35b60015f5260205ff3'
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  is: 0x
  says: an account given the delegation accepts the call signed by its own key (v=27)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x885f7ea5429ce7c78fef7efa12bfc57097f2dc80'
  data: '0x57b7d72900000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000412345678000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041df1a6362bec2ba4499658f0f4916922fa82f38b84fb978f861dc116ef4bc8ae851d0f298340f69e50ae9a29a908c008cbe9cf98c298dc1baa7fcff2be2e461fa1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x885f7ea5429ce7c78fef7efa12bfc57097f2dc80':
      code: '0xef0100d77044fe8c9fcbc033ec67b560c879fa869b751e'
    '0x00000000000000000000000000000000000000bb':
      code: '0x5f3560e01c63a9059cbb146018575a5f19035f5260205ff35b60015f5260205ff3'
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  reverts_with: '0x05312688'
  says: the same account refuses the same call signed by another key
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
- who: r-0xd77044fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own returns 0x and other reverts 0x05312688 on one account given the delegation, differing only in the signing key; this backs every sentence of the card"
  claims: "07a348adf1da2fdb11b559873ae69fe70fdc7149e7eabff6898ccf1945783d6f"
related: []
---

## What happens

An account given this delegation accepts a signed call that its own key signed. The same call signed by another key is refused. An EIP-7702 delegation to this code keeps working.

## Evidence

- [The delegate code](https://etherscan.io/address/0xd77044fe8c9fcbc033ec67b560c879fa869b751e#code) accepts the account's own-key signature and refuses another key's.

## Reviewer notes

### Mechanism

own and other run one call to a throwaway account whose code is set to the delegation, with stub code at the token and target addresses given in the call. The calls differ only in the key that signed: the own key's call returns, the other key's reverts with 0x05312688.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wider claim: the checks show one account given only this delegation and one own-key signature with v=27; they show nothing about a real account's use or about other signed entries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
