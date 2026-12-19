---
id: contract-2173f6ec-sender-gas-limits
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
  address: '0x2173f6ece25768e7efc5199f70f8783d88ba63c8'
  code: bytecode
  code_url: https://etherscan.io/address/0x2173f6ece25768e7efc5199f70f8783d88ba63c8#code
  proxy_of: '0xe764b4d69465455a4fead62c0a6937bec8323c3f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd557aeaf1e0cb3d226bff3b7a10c2cda9da081e7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 48,700 more gas and went 36,639 above
  its 624,732 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x51e845dd46e10ac4c2ed7bb3240ff05f5b68868b59d14e7d2f8905eec926230c'
  to: '0x2173f6ece25768e7efc5199f70f8783d88ba63c8'
  ok: true
  says: a real transaction from 0x43a8a728e2514edeae8e0c9fab8b79fb5e4ecd5f to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x51e845dd46e10ac4c2ed7bb3240ff05f5b68868b59d14e7d2f8905eec926230c'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x51e845dd46e10ac4c2ed7bb3240ff05f5b68868b59d14e7d2f8905eec926230c'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x51e845dd46e10ac4c2ed7bb3240ff05f5b68868b59d14e7d2f8905eec926230c'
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
- who: r-2173f6ec, the row's refuter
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
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 48,700 more gas and went 36,639
    above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

A real transaction to this contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x51e845dd46e10ac4c2ed7bb3240ff05f5b68868b59d14e7d2f8905eec926230c) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x51e845dd from 0x43a8a728 (gas limit 624,732) used 612,671 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 661,371, 48,700 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
