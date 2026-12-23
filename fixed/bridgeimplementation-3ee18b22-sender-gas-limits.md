---
id: bridgeimplementation-3ee18b22-sender-gas-limits
format: 2
title: Wormhole token bridge calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  name: BridgeImplementation
  code: verified
  code_url: https://etherscan.io/address/0x381752f5458282d317d12c30d2bd4d6e1fd8841e#code
  proxy_of: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  copies: 1
value:
  usd: 271199398
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 40,300 more gas and went 32,888 above
  its 303,653 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x2b26d4ed5f6cfc17d65a5c91b0feee280259145a9fc1e47f5c9d69b9d09817f3'
  to: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  ok: true
  says: a real transaction from 0x08bb17cf80ed16483efa0217480c94c233dd9900 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x2b26d4ed5f6cfc17d65a5c91b0feee280259145a9fc1e47f5c9d69b9d09817f3'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x2b26d4ed5f6cfc17d65a5c91b0feee280259145a9fc1e47f5c9d69b9d09817f3'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x2b26d4ed5f6cfc17d65a5c91b0feee280259145a9fc1e47f5c9d69b9d09817f3'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whose
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  is: '48661498388110000000000'
  says: the Wormhole token bridge holds this WETH at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ee18b22, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Wormhole token bridge calls sent with tight gas limits fail under EIP-8151. A real transaction
    to Wormhole token bridge succeeded today; replayed under EIP-8151, where each signature recovery costs more,
    it reverts at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s
    limit is what fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 40,300
    more gas and went 32,888 above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Wormhole token bridge holds this WETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "dd9a4e89cbe5267bac2d8ee3276572be754542653f9fce95719f3067351d079b"
related: []
---

## What happens

A real transaction to Wormhole token bridge succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x2b26d4ed5f6cfc17d65a5c91b0feee280259145a9fc1e47f5c9d69b9d09817f3) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x2b26d4ed from 0x08bb17cf (gas limit 303,653) used 296,241 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 336,541, 40,300 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
