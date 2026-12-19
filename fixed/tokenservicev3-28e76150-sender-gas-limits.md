---
id: tokenservicev3-28e76150-sender-gas-limits
format: 2
title: TokenServiceV3 calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e761500e7fd17b5b0a21a1ead29a8e22d73170'
  name: TokenServiceV3
  code: verified
  code_url: https://etherscan.io/address/0xbdae358dc3b0389a5532d011a8b4098ffda11836#code
  proxy_of: '0xbdae358dc3b0389a5532d011a8b4098ffda11836'
  copies: 1
  upgradeable: 'yes'
  admin: '0xebcd4960aaf2ef38798c9fedf3764cb48d89eb61'
value:
  usd: 622663
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 3,100 more gas yet failed at
  its 819,620 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x6492f7dd22485797255899983bbc5b9566ca19917b180dc5d16ea1d3b5b62284'
  to: '0x28e761500e7fd17b5b0a21a1ead29a8e22d73170'
  ok: true
  says: a real transaction from 0xa900092b2562235081d9a775aa2a26cd1b19c425 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x6492f7dd22485797255899983bbc5b9566ca19917b180dc5d16ea1d3b5b62284'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x6492f7dd22485797255899983bbc5b9566ca19917b180dc5d16ea1d3b5b62284'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x6492f7dd22485797255899983bbc5b9566ca19917b180dc5d16ea1d3b5b62284'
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
  - '0x28e761500e7fd17b5b0a21a1ead29a8e22d73170'
  is: '621622180738'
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
- who: r-28e76150, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: TokenServiceV3 calls sent with tight gas limits fail under EIP-8151. A real transaction to TokenServiceV3
    succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender''s
    gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what fails, not the
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 3,100 more gas yet failed
    at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6e7ca4a0960cdc3c563e8c3aa434c5868d1a397ddb5305e86c20bd67e306c515"
related: []
---

## What happens

A real transaction to TokenServiceV3 succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x6492f7dd22485797255899983bbc5b9566ca19917b180dc5d16ea1d3b5b62284) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x6492f7dd from 0xa900092b (gas limit 819,620) used 796,914 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 800,014, 3,100 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
