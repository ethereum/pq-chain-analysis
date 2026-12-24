---
id: contract-ac20148c-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their CMME tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xac20148c408b64f53a9bfa51f9726bec4f04d14d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xac20148c408b64f53a9bfa51f9726bec4f04d14d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82a4014c8a486e5ebaf4bda57a61709b0ff82c3c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Redeem before the account moves to code; a delegated account can clear its delegation first and then redeem.'
evidence_level: onchain
checks:
- id: exit
  selector: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  fn: redeem()
  says: the code has redeem(), which pays users
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-amount
  call: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  data: '0xbe040fb0'
  from: '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6'
  override:
    '0x9f949124e2a23492005a9bb937acb29bda2cab9e':
      code: '0x5f3560e01c8063a9059cbb1461004857806323b872dd1461004857806342842e0e14610048578063b88d4fde1461004857806340c10f191461004857640df84758005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000009f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c600000000000000000000000000000000000000000000000000000006fc23ac00'
  says: 'redeem sends 0x9f724e54 300 CMME: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  data: '0xbe040fb0'
  from: '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  data: '0xbe040fb0'
  from: '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6'
  override:
    '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  data: '0x959499b6'
  from: '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6'
  override:
    '0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6': *id002
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x9f949124e2a23492005a9bb937acb29bda2cab9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  is: 60000000000
  says: the contract holds 600 CMME
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xac20148c408b64f53a9bfa51f9726bec4f04d14d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem refuses a coded caller and pays an uncoded one; all 6 registered accounts were read from state; 3 can redeem 600 CMME."
  claims: "b6c7f81d8b96f4a8257ec77c1d78aa502e4ac2c6efa43c326d3fa75f7870fc84"
related: []
---

## What happens

This investment contract holds CMME tokens for 3 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [redeem](https://etherscan.io/address/0xac20148c408b64f53a9bfa51f9726bec4f04d14d#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x9f724e54e1afabaa5926bb44a3f7a4d8e1d8f1c6) that is owed 300 CMME can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit read the caller's code size and compare the caller with tx.origin, then send CMME to the caller. By their public signatures, where one is known, no other function pays a user.

At the block, 3 users can take out 600 CMME in all through redeem; none of them has code. The contract holds 600 CMME. CMME has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0x9f724e54, which has no code, can call redeem, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (6 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
