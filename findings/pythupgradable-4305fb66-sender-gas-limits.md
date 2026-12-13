---
id: pythupgradable-4305fb66-sender-gas-limits
format: 2
title: Pyth contract calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4305fb66699c3b2702d4d05cf36551390a4c69c6'
  name: PythUpgradable
  code: verified
  code_url: https://etherscan.io/address/0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0#code
  proxy_of: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 6
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 9,300 more gas and went 6,826 above
  its 167,138 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0xfaecdc452e81a39f6061f81c81965ae4cff3ea9e3ecc3663ee76f7b00ba6d9db'
  to: '0x4305fb66699c3b2702d4d05cf36551390a4c69c6'
  ok: true
  says: a real transaction from 0x9b69f7e125055b6fa621f10367806c4f0d64ea46 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0xfaecdc452e81a39f6061f81c81965ae4cff3ea9e3ecc3663ee76f7b00ba6d9db'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0xfaecdc452e81a39f6061f81c81965ae4cff3ea9e3ecc3663ee76f7b00ba6d9db'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xfaecdc452e81a39f6061f81c81965ae4cff3ea9e3ecc3663ee76f7b00ba6d9db'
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
  - '0x4305fb66699c3b2702d4d05cf36551390a4c69c6'
  is: '3416000000000004'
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
- who: r-4305fb66, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Pyth contract calls sent with tight gas limits fail under EIP-8151. A real transaction to Pyth
    contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its
    sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what fails,
    not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 9,300 more gas and went
    6,826 above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this ETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e7ae25f973a4bfe8fa3c4ca0441861a3f81702d5131becd7d7a1e615404f8286"
related: []
---

## What happens

A real transaction to Pyth contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0xfaecdc452e81a39f6061f81c81965ae4cff3ea9e3ecc3663ee76f7b00ba6d9db) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0xfaecdc45 from 0x9b69f7e1 (gas limit 167,138) used 164,664 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 173,964, 9,300 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
