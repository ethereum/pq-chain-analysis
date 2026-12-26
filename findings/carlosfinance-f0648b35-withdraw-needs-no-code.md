---
id: carlosfinance-f0648b35-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot withdraw their ETH from this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a depositor moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8"
  name: "CarlosFinance"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
- id: gate
  source: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  file: CarlosFinance.sol
  line: 374
  has: require(!address(msg.sender).isContract(), "only humans");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  file: CarlosFinance.sol
  line: 33
  has: size := extcodesize(account)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  file: CarlosFinance.sol
  line: 383
  has: msg.sender.send(amount);
  says: the exit pays the depositor
  for:
  - what
  - notes
- id: plain-stake
  call: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  data: '0x70a082310000000000000000000000008e20fba15d21fec2d3bd988b82409a727cd4ad6c'
  is: '0x0000000000000000000000000000000000000000000000000c0168a1da0c49f4'
  says: 0x8e20fba1 has a balance of 0.865088 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000022d1928bb21ddf'
  from: '0x8e20fba15d21fec2d3bd988b82409a727cd4ad6c'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000022d1928bb21ddf'
  from: '0x8e20fba15d21fec2d3bd988b82409a727cd4ad6c'
  override:
    '0x8e20fba15d21fec2d3bd988b82409a727cd4ad6c':
      code: '0x00'
  reverts_with: only humans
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
  - '0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8'
  is: 9800576547298783
  says: the contract holds 0.00980058 ETH
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller and pays an uncoded depositor; no other function returns a deposit."
  claims: "075b40714fbd22d23daec976817790aad55538f932fd7c8f2e7786193fdcc39b"
related: []
---

## What happens

This contract takes ETH deposits that earn interest and gives them back only in withdraw, which refuses a caller that has code. A depositor whose account moves to code can no longer take its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xf0648b356a3bc9d85ef50c9391ece4262bfa4aa8#code) refuses any caller that has code, with "only humans".
- [A depositor](https://etherscan.io/address/0x8e20fba15d21fec2d3bd988b82409a727cd4ad6c) that has a balance of 0.865088 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw refuses a caller with code, takes the amount off the caller's balance and sends it. It sends only what the contract can cover: the send fails silently when the amount is larger than what it holds. No other function gives a deposit back.

At the block, 2 depositors have balances of 0.866167 ETH in all, before interest; none of them has code. The contract holds 0.00980058 ETH, and the executed call asks for all of it. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x8e20fba1, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its balance and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
