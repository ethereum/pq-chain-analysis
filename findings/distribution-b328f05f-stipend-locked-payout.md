---
id: distribution-b328f05f-stipend-locked-payout
format: 2
title: 'Queue pays depositors only by a send its distributor makes'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the distributor pays the queue, by unchecked send; a coded depositor is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954"
  name: "distribution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92"
value:
  usd: 1032
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; no other function pays it.'
evidence_level: source
checks:
- id: record
  source: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  file: distribution.sol
  line: 215
  has: 'Deposite memory newDeposite = Deposite(msg.sender, msg.value, now, 0);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  file: distribution.sol
  line: 242
  has: 'deposites[currentPaymentIndex].depositor.send(toSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x438007b9492813ab0e3940833e1f4ca2d9af9ab4d7bac8ee96b62c1050c4d14f'
  to: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  ok: true
  says: 'the real payout, in block 6,619,239'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92'
  data: '0x00000000'
  from: '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92'
  at: 6619238
  override:
    '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92':
      code: '0x3415600657005b7366e70c7f9cb226eb110911ecf38baa4a969a6c0f31611fe0527f91c05b0b00000000000000000000000000000000000000000000000000000000610000527f0000271000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073b328f05fa01cc2f9add1ed05c5636e7d9c9b99545af161200052611fe0517366e70c7f9cb226eb110911ecf38baa4a969a6c0f3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000010a741a462780000'
  says: 'the distributor''s call pays a queued depositor 1.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92'
  data: '0x00000000'
  from: '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92'
  at: 6619238
  override:
    '0xce9f27afdd4c277c2b3895f6a9bef580b85c0d92':
      code: '0x3415600657005b7366e70c7f9cb226eb110911ecf38baa4a969a6c0f31611fe0527f91c05b0b00000000000000000000000000000000000000000000000000000000610000527f0000271000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073b328f05fa01cc2f9add1ed05c5636e7d9c9b99545af161200052611fe0517366e70c7f9cb226eb110911ecf38baa4a969a6c0f3103612020526040612000f3'
    '0x66e70c7f9cb226eb110911ecf38baa4a969a6c0f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  call: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  fn: currentPaymentIndex()(uint256)
  is: 130
  says: 'deposit 130, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head
  call: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  fn: deposites(uint256)(address,uint256,uint256,uint256)
  args: [130]
  is: ['0x83b477f41ebe8f3059175e0046b5d5c927ccce0d', 10000000000000000000, 1540719282, 0]
  says: 'it put in 10 ETH and is unpaid'
  for: [evidence-2, notes]
- id: percent
  call: '0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954'
  fn: percent()(uint256)
  is: 120
  says: 'a deposit is paid 120%'
  for: [evidence-2, notes]
- id: head-code
  code: '0x83b477f41ebe8f3059175e0046b5d5c927ccce0d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954']
  is: 688139087611868860
  says: 'the contract holds 0.6881 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: distribute pays queued depositors by unchecked send in order, skipping a coded one and marking it paid; checks pass at block 26,660,000."
  claims: "84f2917d17d6ec7d518f3c16e0a10e5c89cc422b70e114a30b714356e990961a"
related: []
---

## What happens

This queue lines each deposit up for 1.2 times what it paid, and only the operator's distribute call pays it, in order, with send. A depositor whose account has code that can't take the 2,300-gas stipend is marked as paid and passed over, and its payout stays in the contract.

## Evidence

- [distribute](https://etherscan.io/address/0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954#code) is for the distributor alone; it pays the queue in order with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0xb328f05fa01cc2f9add1ed05c5636e7d9c9b9954#code) holds 0.6881 ETH; deposit 130 is next in line, owed 12 ETH, so new deposits must come first.

## Reviewer notes

### Mechanism

The fallback stores msg.sender and the amount (line 215). distribute(numIterations), only for distributorWallet, pays the wallets their fees and then, while the balance exceeds the next payout, sends deposits their payout in order (line 242); a comment there says a failed send is skipped on purpose. If the depositor's code needs more than 2,300 gas the send fails, the deposit is marked paid, and the ETH goes to those behind it. The owner can change the wallets and limits, not the queue.

At the block: currentPaymentIndex 130; the next is 0x83b477f4 (no code), 10 ETH in, 12 ETH owed; balance 0.6881 ETH. Dormant: deposits of about 12 ETH, open to anyone, must come first. The distributor and owner is 0xce9f27af.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout, with a stand-in for its sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: no function withdraws the ETH or skips a deposit.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
