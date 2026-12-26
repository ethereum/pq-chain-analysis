---
id: contract-ae6733ec-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their CMME tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then withdrawProfit and redeem, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xae6733ec673bc211b3f6959dbd5c377e1a439769"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xae6733ec673bc211b3f6959dbd5c377e1a439769#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7dab4f7b8e72e907d2778883c2bfa6c14fa79e28"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  fn: withdrawProfit()
  says: the code has withdrawProfit(), which pays users
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-amount
  call: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  data: '0x959499b6'
  from: '0x1a185eb880827b6bcee9b6982907535dcd3935d4'
  override:
    '0x9f949124e2a23492005a9bb937acb29bda2cab9e':
      code: '0x5f3560e01c8063a9059cbb1461004757806323b872dd1461004757806342842e0e14610047578063b88d4fde1461004757806340c10f19146100475763347e6a605f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000001a185eb880827b6bcee9b6982907535dcd3935d4000000000000000000000000000000000000000000000000000000003473bc00'
  says: 'withdrawProfit sends 0x1a185eb8 8.8 CMME: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  data: '0x959499b6'
  from: '0x1a185eb880827b6bcee9b6982907535dcd3935d4'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  data: '0x959499b6'
  from: '0x1a185eb880827b6bcee9b6982907535dcd3935d4'
  override:
    '0x1a185eb880827b6bcee9b6982907535dcd3935d4': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  data: '0xbe040fb0'
  from: '0x1a185eb880827b6bcee9b6982907535dcd3935d4'
  override:
    '0x1a185eb880827b6bcee9b6982907535dcd3935d4': *id002
  reverts_with: sorry humans only
  says: redeem refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x9f949124e2a23492005a9bb937acb29bda2cab9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
  is: 880700000
  says: the contract holds 8.807 CMME
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xae6733ec673bc211b3f6959dbd5c377e1a439769'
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawProfit and redeem refuse a coded caller; all 1,586 registered accounts were read from state; 1,204 can withdrawProfit 153,210.48 CMME."
  claims: "ee4938535eda55ebde5746251f7ff188c5c3175788a428c46cfd8f193157e296"
related: []
---

## What happens

This investment contract holds CMME tokens for 1,415 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [withdrawProfit](https://etherscan.io/address/0xae6733ec673bc211b3f6959dbd5c377e1a439769#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x1a185eb880827b6bcee9b6982907535dcd3935d4) that is owed 8.8 CMME can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawProfit and redeem read the caller's code size and compare the caller with tx.origin, then send CMME to the caller. By their public signatures, where one is known, no other function pays a user.

At the block, 1,204 users can take out 153,210.48 CMME in all through withdrawProfit; none of them has code. The contract holds 8.807 CMME, less than that, so only 129 users owed no more than it holds can be paid. Each user's redemption is larger than the contract's balance, so redeem pays none of the 1,409 users it owes. CMME has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0x1a185eb8, which has no code, can call withdrawProfit, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (1586 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1204 accounts; none has code at 26,699,774.
