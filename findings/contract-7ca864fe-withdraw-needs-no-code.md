---
id: contract-7ca864fe-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7ca864fef0e099e919c3fdbd7365069e6617047a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7ca864fef0e099e919c3fdbd7365069e6617047a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdb1f445feaee8928f29fd205834d63c0bec574d2"
value:
  usd: 15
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
  selector: '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
  fn: withdraw(uint256)
  says: the code has withdraw(uint256), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
  data: '0x2bcf161c00000000000000000000000041443d583ddc209b678be2ff9aa1f82aaed434be'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x41443d58 is owed 0.01 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0x41443d583ddc209b678be2ff9aa1f82aaed434be'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0x41443d583ddc209b678be2ff9aa1f82aaed434be'
  override:
    '0x41443d583ddc209b678be2ff9aa1f82aaed434be':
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
  - '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x7ca864fef0e099e919c3fdbd7365069e6617047a'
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
  claims: "917bdbe53d01cb034b5ce41db7645ba504226ae8c5fc6be91de74e2ebd52efb1"
related: []
---

## What happens

This game keeps what players have earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x7ca864fef0e099e919c3fdbd7365069e6617047a#code) refuses any caller that has code, with "sorry humans only".
- [The only player](https://etherscan.io/address/0x41443d583ddc209b678be2ff9aa1f82aaed434be) that is owed 0.01 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw compares the caller with tx.origin, reads its code size, and pays the caller the amount it asks for out of its rewards. By their public signatures, where one is known, no other function pays a player.

At the block, 1 player is owed 0.01 ETH; it has no code. The contract holds 0.01 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0x41443d58, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
