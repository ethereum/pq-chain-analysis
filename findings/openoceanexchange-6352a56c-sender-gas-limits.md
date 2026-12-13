---
id: openoceanexchange-6352a56c-sender-gas-limits
format: 2
title: OpenOcean exchange calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6352a56caadc4f1e25cd6c75970fa768a3304e64'
  name: OpenOceanExchange
  code: verified
  code_url: https://etherscan.io/address/0xe29b6b6e96befe1e9c6f948bcb5a3f71058bda9b#code
  proxy_of: '0xe29b6b6e96befe1e9c6f948bcb5a3f71058bda9b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc979fec5bf053d0d52cada4cfe1c25737731502d'
value:
  usd: 23
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more gas yet failed at
  its 569,500 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x1e87e24eb1631b3585ad87fdb7d7702b62ae91071fb61b59040b15b571b8a7c6'
  to: '0x6352a56caadc4f1e25cd6c75970fa768a3304e64'
  ok: true
  says: a real transaction from 0x184f86ee7c85f41881bc5721a0486bba0dcff9c0 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x1e87e24eb1631b3585ad87fdb7d7702b62ae91071fb61b59040b15b571b8a7c6'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x1e87e24eb1631b3585ad87fdb7d7702b62ae91071fb61b59040b15b571b8a7c6'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x1e87e24eb1631b3585ad87fdb7d7702b62ae91071fb61b59040b15b571b8a7c6'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whose
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6352a56caadc4f1e25cd6c75970fa768a3304e64'
  is: '574718249999998976'
  says: the contract holds this DAI at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6352a56c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: OpenOcean exchange calls sent with tight gas limits fail under EIP-8151. A real transaction to
    OpenOcean exchange succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts
    at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what
    fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more
    gas yet failed at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this DAI at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0b22bcbddc0ddda7f32987ef0bbd16ccc7abe7f0dc7f5037047ccc8f3bfa2d96"
related: []
---

## What happens

A real transaction to OpenOcean exchange succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x1e87e24eb1631b3585ad87fdb7d7702b62ae91071fb61b59040b15b571b8a7c6) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x1e87e24e from 0x184f86ee (gas limit 569,500) used 480,450 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 486,650, 6,200 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
