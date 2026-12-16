---
id: contract-cdba9a28-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: A signed request passes only with the account's own key, so its holder must act before moving the
  account to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdba9a285d81d1d80f79dc74953a19b340a7e329'
  code: bytecode
  code_url: https://etherscan.io/address/0xcdba9a285d81d1d80f79dc74953a19b340a7e329#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: own
  call: '0xdd305391fde6d6867cb0de02f4847ce010ce265c'
  data: '0x3bc2936600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bcf603128cc3b054052df5ded76f4888bf361c7e74cc61e866cb6092191b70905eb42338dffada81fa95d912accdbe6169108dd7e826f9c018f9310bf5c637e91b'
  is: 0x
  override:
    '0xdd305391fde6d6867cb0de02f4847ce010ce265c':
      code: '0xef0100cdba9a285d81d1d80f79dc74953a19b340a7e329'
  says: with only the delegation set on the account, the call with its own key's signature returns
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xdd305391fde6d6867cb0de02f4847ce010ce265c'
  data: '0x3bc2936600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d6e98b9732245796dc4d3f1cc8e89d7fe282a374a73d31f8823df27165829a391533d0c7615ef24b8d3f94124bee224e91fa05cfe2d13203661aa4037975f0851c'
  reverts_with: bad signer
  override:
    '0xdd305391fde6d6867cb0de02f4847ce010ce265c':
      code: '0xef0100cdba9a285d81d1d80f79dc74953a19b340a7e329'
  says: the same call with another key's signature reverts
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
- who: rb-0xcdba9a28, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was agree, with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own call returns and other call reverts with \"bad signer\" with only the signature changed on an account holding the delegation; every card sentence matches these two reads"
  claims: "f51a1be1d91a985d9778fe5f16a81ec6a6e8f07d28cac234100a7ae77ab1bed8"
related: []
---

## What happens

An account given only this delegation accepts a signed request carrying its own key's signature and refuses the same request signed by another key.

## Evidence

- [Code](https://etherscan.io/address/0xcdba9a285d81d1d80f79dc74953a19b340a7e329#code): the same call returns for the account's own key and reverts for another key.

## Reviewer notes

### Mechanism

Checks own and other call an account whose code is set to the delegation to this address with the same data but the signature; own returns, other reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 differential was run; the card says nothing about signers with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
