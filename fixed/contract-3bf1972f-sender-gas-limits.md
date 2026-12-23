---
id: contract-3bf1972f-sender-gas-limits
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
  address: '0x3bf1972f51fb148a3d2acd181188795586f37b98'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bf1972f51fb148a3d2acd181188795586f37b98#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd6fc891b922718242b1e00e1cefff35327d094a2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 3,300 more gas yet failed at
  its 203,489 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x03b90cfb692f157d39cfe02f105c759289b7dbb1b2bbafa5bc84005a8c132897'
  to: '0x3bf1972f51fb148a3d2acd181188795586f37b98'
  ok: true
  says: a real transaction from 0x5b5b6751828abe40ddaab5d2db06a1100933bda1 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x03b90cfb692f157d39cfe02f105c759289b7dbb1b2bbafa5bc84005a8c132897'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x03b90cfb692f157d39cfe02f105c759289b7dbb1b2bbafa5bc84005a8c132897'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x03b90cfb692f157d39cfe02f105c759289b7dbb1b2bbafa5bc84005a8c132897'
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
- who: r-3bf1972f, the row's refuter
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
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 3,300 more gas yet failed
    at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

A real transaction to this contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x03b90cfb692f157d39cfe02f105c759289b7dbb1b2bbafa5bc84005a8c132897) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x03b90cfb from 0x5b5b6751 (gas limit 203,489) used 184,810 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 188,110, 3,300 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
