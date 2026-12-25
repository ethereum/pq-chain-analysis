---
id: contract-2a9d3ab0-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2a9d3ab026f85a8901882aea9173de98a9033701"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2a9d3ab026f85a8901882aea9173de98a9033701#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8779d4f3c008f44fe448d9663b801370b49e521a"
value:
  usd: 192
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0x2a9d3ab026f85a8901882aea9173de98a9033701'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x2a9d3ab026f85a8901882aea9173de98a9033701'
  data: '0xe2eb41ff000000000000000000000000ac1a55536b7483390ae31f1eb728f8c683f28233'
  is: '0x000000000000000000000000ac1a55536b7483390ae31f1eb728f8c683f28233000000000000000000000000000000000000000000000000008700cc75770000000000000000000000000000000000000000000000000000008e1bc9bf040000000000000000000000000000000000000000000000000000008700cc7577000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 0xac1a5553 is owed about 0.038 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x2a9d3ab026f85a8901882aea9173de98a9033701'
  data: '0x3ccfd60b'
  from: '0xac1a55536b7483390ae31f1eb728f8c683f28233'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x2a9d3ab026f85a8901882aea9173de98a9033701'
  data: '0x3ccfd60b'
  from: '0xac1a55536b7483390ae31f1eb728f8c683f28233'
  override:
    '0xac1a55536b7483390ae31f1eb728f8c683f28233':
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
  - '0x2a9d3ab026f85a8901882aea9173de98a9033701'
  is: 128000000000000000
  says: the contract holds 0.128 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x2a9d3ab026f85a8901882aea9173de98a9033701'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller and pays an uncoded player; no other function reaches the player balance."
  claims: "e86f4a90e01a8ff8308e7dac5e82d9a1c95eb4d14e77121edbc164f4361e3690"
related: []
---

## What happens

This game keeps what players have won and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x2a9d3ab026f85a8901882aea9173de98a9033701#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xac1a55536b7483390ae31f1eb728f8c683f28233) that is owed about 0.038 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the caller its recorded balance. The owner has ownerWithdraw and kill, by their names a way to take ETH out and to end the contract; nothing obliges it to pay a player.

At the block, 3 players are owed 0.095 ETH in all; none of them has code. The contract holds 0.128 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xac1a5553, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
