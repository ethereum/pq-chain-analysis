---
id: contract-40c1288e-7702-own-key-only
format: 2
title: Signed batch calls are checked against the account's own key
status: candidate
severity: INFORMATIONAL
justification: Under a delegation to this code the account's own key signs; another key's signature reverts.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40c1288eeff145bb8b0dba192f9cab5597b86bf0'
  code: bytecode
  code_url: https://etherscan.io/address/0x40c1288eeff145bb8b0dba192f9cab5597b86bf0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation to this code, so the account's own key keeps signing batches.
evidence_level: bytecode
checks:
- id: ownok
  call: '0xd4e50d784f5eba94fc2b79dd8c77858eb80d4963'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e3c9e93c5a158866ec5d763d8d3067c373a2e00b3ae22e7432291a1531c2e47a6cc907e69b89e7d828d9dec39ace4a9593f41a5a8a30ef3d48919e0f73bfce981b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xd4e50d784f5eba94fc2b79dd8c77858eb80d4963':
      code: '0xef010040c1288eeff145bb8b0dba192f9cab5597b86bf0'
  says: a batch signed by the delegated account's own key runs without reverting
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0xd4e50d784f5eba94fc2b79dd8c77858eb80d4963'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041451e9749101bb4d185834a9d2723fa548ac2f3e908d9596158704eb4691e2d5d6d816007f98101ebb366c4f614b3a062375e2a16a736269474e269ccf00969da1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0xd4e50d784f5eba94fc2b79dd8c77858eb80d4963':
      code: '0xef010040c1288eeff145bb8b0dba192f9cab5597b86bf0'
  says: the same batch signed by another key reverts
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: ownok (returns 0x) and other (reverts 0x8baa579f) use identical calldata and delegation override except the signature bytes, backing the own-key-only claim."
  claims: "b26f78fd94f3f5529f0813357767317540ab97dd1257954205f3b913b188178a"
related: []
---

## What happens

Given an EIP-7702 delegation to this code, a signed batch of calls runs when the account's own key signed it. The same batch signed by another key reverts.

## Evidence

- [Code page](https://etherscan.io/address/0x40c1288eeff145bb8b0dba192f9cab5597b86bf0#code): a batch signed by the delegated account's own key runs.
- [Code page](https://etherscan.io/address/0x40c1288eeff145bb8b0dba192f9cab5597b86bf0#code): the same batch signed by another key reverts.

## Reviewer notes

### Mechanism

ownok and other call the same signed-batch entry on a throwaway account given the delegation; only the signing key differs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: not tested, nothing is claimed about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
