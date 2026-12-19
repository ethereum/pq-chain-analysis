---
id: crossminttreasury-a66b23d9-sender-gas-limits
format: 2
title: CrossmintTreasury calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa66b23d9a8a46c284fa5b3f2e2b59eb5cc3817f4'
  name: CrossmintTreasury
  code: verified
  code_url: https://etherscan.io/address/0x75161367fcac81482706d119ceedf8ef9a26fb8b#code
  proxy_of: '0x75161367fcac81482706d119ceedf8ef9a26fb8b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 60729
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 9,300 more gas yet failed at
  its 513,584 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x0dcf84832cd75231a3e560cef56a5471f78bd9da557a30091d0e15441d386fd3'
  to: '0xa66b23d9a8a46c284fa5b3f2e2b59eb5cc3817f4'
  ok: true
  says: a real transaction from 0xf73644da46ab85da864fc4284322f489134ee82c to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x0dcf84832cd75231a3e560cef56a5471f78bd9da557a30091d0e15441d386fd3'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x0dcf84832cd75231a3e560cef56a5471f78bd9da557a30091d0e15441d386fd3'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x0dcf84832cd75231a3e560cef56a5471f78bd9da557a30091d0e15441d386fd3'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whose
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa66b23d9a8a46c284fa5b3f2e2b59eb5cc3817f4'
  is: '55864165445'
  says: the contract holds this USDC at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a66b23d9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: CrossmintTreasury calls sent with tight gas limits fail under EIP-8151. A real transaction to
    CrossmintTreasury succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts
    at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what
    fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 9,300 more
    gas yet failed at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "dfb73e563814d0d7b33a82f5507c33eb1ce3aad5dfd16db019cecf3b813d7f09"
related: []
---

## What happens

A real transaction to CrossmintTreasury succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x0dcf84832cd75231a3e560cef56a5471f78bd9da557a30091d0e15441d386fd3) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x0dcf8483 from 0xf73644da (gas limit 513,584) used 492,060 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 501,360, 9,300 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
