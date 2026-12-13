---
id: contract-2a2aabf1-sender-gas-limits
format: 2
title: Calls sent here with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a2aabf10b9c9bb5c2e13ff2a74d48dafdb723d8'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a2aabf10b9c9bb5c2e13ff2a74d48dafdb723d8#code
  proxy_of: '0x40e75bef09bbfd5272f4f0cf4f22f1edd6c30250'
  copies: 1
  admin: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
value:
  usd: 16
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 21,700 more gas and went 7,390 above
  its 390,366 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x3bbbf57a2c67f5be0cbee487faef06a49b076aa331012802cb61ebc61682add5'
  to: '0x2a2aabf10b9c9bb5c2e13ff2a74d48dafdb723d8'
  ok: true
  says: a real transaction from 0x69369bb6335181d3175d7e6bbfdbbb8ddda24cd3 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x3bbbf57a2c67f5be0cbee487faef06a49b076aa331012802cb61ebc61682add5'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x3bbbf57a2c67f5be0cbee487faef06a49b076aa331012802cb61ebc61682add5'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x3bbbf57a2c67f5be0cbee487faef06a49b076aa331012802cb61ebc61682add5'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a2aabf10b9c9bb5c2e13ff2a74d48dafdb723d8'
  is: '8842294950000000'
  says: the contract holds this ETH at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a2aabf1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Calls sent here with tight gas limits fail under EIP-8151. A real transaction to this contract
    succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender''s
    gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what fails, not the
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 21,700 more gas and went 7,390
    above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this ETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "3a3cbd11b4c7a38a152dde75c52c0c9fb6b3d84d4086fcfd1a57fd680d45cfc5"
related: []
---

## What happens

A real transaction to this contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x3bbbf57a2c67f5be0cbee487faef06a49b076aa331012802cb61ebc61682add5) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x3bbbf57a from 0x69369bb6 (gas limit 390,366) used 376,056 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 397,756, 21,700 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
