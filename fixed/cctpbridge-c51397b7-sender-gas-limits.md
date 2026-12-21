---
id: cctpbridge-c51397b7-sender-gas-limits
format: 2
title: CctpBridge calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc51397b75b783e31469bfaade79913f3f82210d6'
  name: CctpBridge
  code: verified
  code_url: https://etherscan.io/address/0xc51397b75b783e31469bfaade79913f3f82210d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01a494079dcb715f622340301463ce50cd69a4d0'
value:
  usd: 27
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 6,200 more gas and went 3,730 above
  its 166,603 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0xd4f4c8b1b1b8697b96de27e5bd1373c2490c45e016f102d07e8e1e4f5a09649d'
  to: '0xc51397b75b783e31469bfaade79913f3f82210d6'
  ok: true
  says: a real transaction from 0xb7c522adb3429e2c7474df324c7a3744a5803414 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0xd4f4c8b1b1b8697b96de27e5bd1373c2490c45e016f102d07e8e1e4f5a09649d'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0xd4f4c8b1b1b8697b96de27e5bd1373c2490c45e016f102d07e8e1e4f5a09649d'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xd4f4c8b1b1b8697b96de27e5bd1373c2490c45e016f102d07e8e1e4f5a09649d'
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
  - '0xc51397b75b783e31469bfaade79913f3f82210d6'
  is: '17684738'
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
- who: r-c51397b7, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: CctpBridge calls sent with tight gas limits fail under EIP-8151. A real transaction to CctpBridge
    succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender''s
    gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what fails, not the
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 6,200 more gas and went 3,730
    above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "401209fcbcddea2566d8a361a82fb3958eee4dbb010ac05be207a3d3387a9fa5"
related: []
---

## What happens

A real transaction to CctpBridge succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0xd4f4c8b1b1b8697b96de27e5bd1373c2490c45e016f102d07e8e1e4f5a09649d) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0xd4f4c8b1 from 0xb7c522ad (gas limit 166,603) used 164,133 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 170,333, 6,200 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
