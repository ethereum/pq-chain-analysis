---
id: contract-735a2a58-sender-gas-limits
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
  address: '0x735a2a58f646cb7a40b8fed3f521215ae2c365f6'
  name: "StorageHyperEVM"
  code: verified
  code_url: https://etherscan.io/address/0x735a2a58f646cb7a40b8fed3f521215ae2c365f6#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more gas yet failed at
  its 186,621 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0xa4a5b4de71f4a23080582424a032d5a80139fea91769fc19765981c6f6be575c'
  to: '0x735a2a58f646cb7a40b8fed3f521215ae2c365f6'
  ok: true
  says: a real transaction from 0x39ace7e33c2d8c720ac7b843fb3444188e88311e to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0xa4a5b4de71f4a23080582424a032d5a80139fea91769fc19765981c6f6be575c'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0xa4a5b4de71f4a23080582424a032d5a80139fea91769fc19765981c6f6be575c'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xa4a5b4de71f4a23080582424a032d5a80139fea91769fc19765981c6f6be575c'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-735a2a58, the row's refuter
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
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more gas yet failed
    at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the study's published replay shows the real transaction reverting at its sender's gas limit under EIP-8151 and succeeding with 300,000 more gas"
  claims: "ef32862b958d79cbb15419a39a3e711117fafd95c00ff7d9a15dfc479e4c5397"
related: []
---

## What happens

A real transaction to this contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0xa4a5b4de71f4a23080582424a032d5a80139fea91769fc19765981c6f6be575c) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0xa4a5b4de from 0x39ace7e3 (gas limit 186,621) used 179,982 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 186,182, 6,200 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
