---
id: contract-86868492-withdraw-needs-no-code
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
  address: "0x86868492f9dd0e1dddd19e01e39786187bd36472"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86868492f9dd0e1dddd19e01e39786187bd36472#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82a4014c8a486e5ebaf4bda57a61709b0ff82c3c"
value:
  usd: 15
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
  selector: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  fn: redeem()
  says: the code has redeem(), which gives an investment back
  for:
  - what
  - evidence-1
  - justification
  - action
- id: amount
  call: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  data: '0xbe040fb0'
  from: '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c'
  override:
    '0x9f949124e2a23492005a9bb937acb29bda2cab9e':
      code: '0x5f3560e01c63a9059cbb1461001c57651d77262e92205f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000007d1500a3024d85f1f43f0a51d7dad5da7eb30c000000000000000000000000000000000000000000000000000000174876e800'
  says: 'redeem sends 0x007d1500 1,000 CMME: with the token replaced by code that echoes a transfer, the call returns that transfer'
  for:
  - what
  - evidence-2
  - notes
- id: plain
  call: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  data: '0xbe040fb0'
  from: '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c'
  is: 0x
  says: an account without code can take its tokens out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  data: '0xbe040fb0'
  from: '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c'
  override:
    '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c': &id001
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: also-1
  call: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  data: '0x959499b6'
  from: '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c'
  override:
    '0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c': *id001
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
  - '0x86868492f9dd0e1dddd19e01e39786187bd36472'
  is: 32397578900000
  says: the contract holds 323,975.79 CMME
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x86868492f9dd0e1dddd19e01e39786187bd36472'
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
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse a coded caller; 723 users can redeem 530,900 CMME and the contract holds 323,975.79 CMME."
  claims: "f864d98d37f572d6017b511dc0320c15c13636f87af9bccc425ad934421d0dfe"
related: []
---

## What happens

This investment contract holds CMME tokens for 723 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [redeem](https://etherscan.io/address/0x86868492f9dd0e1dddd19e01e39786187bd36472#code) refuses any caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x007d1500a3024d85f1f43f0a51d7dad5da7eb30c) can redeem 1,000 CMME today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit both read the caller's code size and compare the caller with tx.origin, then send CMME to the caller. By their public signatures, where one is known, no other function pays a user. withdrwProfit (its spelling) lets an admin send CMME to itself; nothing obliges it to pay a user.

At the block, 723 users can each redeem an investment, 530,900 CMME in all; none of them has code. The contract holds 323,975.79 CMME, less than that, so not all of them can be paid. It also holds 0.01 ETH, which is what the value on this card counts: CMME has no price source here. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0x007d1500, which has no code, can redeem, and is refused once it has one byte of code.
- The amount each user can redeem was read by running redeem as that user with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 723 accounts; none has code at 26,699,774.
