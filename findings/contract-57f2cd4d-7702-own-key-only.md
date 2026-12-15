---
id: contract-57f2cd4d-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: The account's own key's signature passes and a different one fails, so its holder must act before
  moving to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57f2cd4d51553202b0472613c33a4a39ee9ff4a2'
  code: bytecode
  code_url: https://etherscan.io/address/0x57f2cd4d51553202b0472613c33a4a39ee9ff4a2#code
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
  data: '0x4b28ceed0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410c2c78d092088b5a5b827e1459a4b9ce169b71d59e115bf05b112ddbc8fe01ac3a4ed6a87dbd02ca601c7a8315b2c6e58d34ef289cc8b81405db6d65ac3d8cb41c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xdd305391fde6d6867cb0de02f4847ce010ce265c':
      code: '0xef010057f2cd4d51553202b0472613c33a4a39ee9ff4a2'
  says: with only the delegation set on the account, the call with a signature made with the account's own key returns
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xdd305391fde6d6867cb0de02f4847ce010ce265c'
  data: '0x4b28ceed0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ec6a9290a6513b2604b6cb83dc66ef05f8593b42187d14f21b0681d4c5f0b7d115e94067a207fe2fca390b5c97301a424a41e08404af21a577c49530dfa466601b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0xdd305391fde6d6867cb0de02f4847ce010ce265c':
      code: '0xef010057f2cd4d51553202b0472613c33a4a39ee9ff4a2'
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
- who: r-0x57f2cd4d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own and other calls differ only in the signature: one returns 0x, the other reverts 0x8baa579f, at the block, with only the delegation set; the path ran, so it is live"
  claims: "ff8928df42a30bf5f1be9bd4dc67238c6108a8fc9bf55b282aae808841989f46"
related: []
---

## What happens

An account given only this delegation accepts a signed request made with the account's own key and refuses the same request with a different signature.

## Evidence

- [Code](https://etherscan.io/address/0x57f2cd4d51553202b0472613c33a4a39ee9ff4a2#code): the same call returns with the account's own key's signature and reverts with a different signature.

## Reviewer notes

### Mechanism

Checks own and other call an account whose code is set to the delegation to this address with the same data but the signature; own returns, other reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 differential was run; the card says nothing about signers with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
