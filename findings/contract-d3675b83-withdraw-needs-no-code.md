---
id: contract-d3675b83-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take ETH out of this investment contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd3675b837dda3d5f69d1098efd66eea2b3a8b373"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd3675b837dda3d5f69d1098efd66eea2b3a8b373#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x81d9caadee4fdc3363c196d64425352953d3f21c"
value:
  usd: 49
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
  selector: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  fn: redeem()
  says: the code has redeem(), the users' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  data: '0x76e8424f000000000000000000000000ab8355114e0383729f18f0b7c71174b96ca8cfe70000000000000000000000000000000000000000000000000000000000000000'
  from: '0xab8355114e0383729f18f0b7c71174b96ca8cfe7'
  is: '0x000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000001550f7dca700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001550f7dca700000000000000000000000000000000000000000000000000000000886c98b7600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000886c98b76000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001550f7dca70000000000000000000000000000000000000000000000000000000000005db3025700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000a3032373632383439303400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a3336353231303635393000000000000000000000000000000000000000000000'
  says: 0xab835511 has 0.00615 ETH on record
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  data: '0xbe040fb0'
  from: '0xab8355114e0383729f18f0b7c71174b96ca8cfe7'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  data: '0xbe040fb0'
  from: '0xab8355114e0383729f18f0b7c71174b96ca8cfe7'
  override:
    '0xab8355114e0383729f18f0b7c71174b96ca8cfe7': &id001
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  is: 32802000000000000
  says: the contract holds 0.032802 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: also-1
  call: '0xd3675b837dda3d5f69d1098efd66eea2b3a8b373'
  data: '0x959499b6'
  from: '0xab8355114e0383729f18f0b7c71174b96ca8cfe7'
  override:
    '0xab8355114e0383729f18f0b7c71174b96ca8cfe7': *id001
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse a coded caller; no other function pays a user."
  claims: "3b78bb47e4d5b8d0146fba03d4a4edcfd318298e469c3de2f8a6a879a992ca52"
related: []
---

## What happens

This investment contract pays users back in redeem and pays their profits in withdrawProfit. Both refuse a caller that has code. A user whose account moves to code can no longer take ETH out.

## Evidence

- [redeem](https://etherscan.io/address/0xd3675b837dda3d5f69d1098efd66eea2b3a8b373#code) refuses any caller that has code, with "sorry humans only".
- [The only user](https://etherscan.io/address/0xab8355114e0383729f18f0b7c71174b96ca8cfe7) that has 0.00615 ETH on record can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit both compare the caller with tx.origin and read its code size, and pay the caller what is on record for it, or what the contract holds when that is less. By their public signatures, where one is known, no other function pays a user.

At the block, 1 user has 0.00615 ETH of released investments and profits on record; it has no code. The contract holds 0.032802 ETH and pays at most what it holds. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xab835511, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and what the contract's own view says it can take out and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
