---
id: x2-7b878869-stipend-locked-payout
format: 2
title: "x2 pays queued depositors only by sends a later depositor triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7b878869b9971e0c94ca66d8e6c1488fa97158ab"
  name: "x2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7b878869b9971e0c94ca66d8e6c1488fa97158ab#code
  proxy_of:
  copies: 2
  family: '0x20ca2e5b0a04422eaff9179f2075646d06c13465272caed98d64e60b1295e9ab'
  upgradeable: "no"
  admin: "0x14584576c3c55c70cd55c73a20bd730fd10bd070"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a queued depositor's account free of code that can't take 2,300 gas until it is paid; the owner can only take fees."
evidence_level: source
checks:
- id: record
  source: '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab'
  file: x2.sol
  line: 164
  has: Deposit memory newDeposit = Deposit(msg.sender, msg.value, msg.value.mul(percent).div(100), now, 0);
  says: each depositor is stored as msg.sender
  for:
  - what
  - evidence-1
- id: push
  source: '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab'
  file: x2.sol
  line: 179
  has: deposits[currentPaymentIndex].depositor.send(deposits[currentPaymentIndex].payout);
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a7640000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af1612000526000600060006000670de0b6b3a7640000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d41': '0x00000000000000000000000000000000000000000000000014d1120d7b160000'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d42': '0x0000000000000000000000000000000000000000000000000000000069430580'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000014d1120d7b160000'
  says: with one 1 ETH deposit in storage, two more by a third party pay that depositor 1.5 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a7640000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af1612000526000600060006000670de0b6b3a7640000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d41': '0x00000000000000000000000000000000000000000000000014d1120d7b160000'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d42': '0x0000000000000000000000000000000000000000000000000000000069430580'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x6000600060006000670de0b6b3a7640000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af1612000527f4c5822e4000000000000000000000000000000000000000000000000000000006000526020612020600460006000737b878869b9971e0c94ca66d8e6c1488fa97158ab5af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 1 ETH deposit is accepted: the deposit count goes to 1'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab'
  fn: getDepositsCount()(uint256)
  is: 0
  says: nobody has deposited
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b878869b9971e0c94ca66d8e6c1488fa97158ab'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: standin-code
  code: '0x491bb449745c12b4f73bdc088ec7089f8605db0d'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b5e9f0ad611154bf8f135c85683981dd5ac84a943f737b878869b9971e0c94ca66d8e6c1488fa97158ab3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xb5e9f0ad, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3fd-0734-717c-921a-8160f8a4b3ef, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeDeposit takes exactly 1 ETH and pays the queue head 150% by an unchecked 2,300-gas send that a coded payee misses; the owner takes 10% per deposit and can transfer ownership."
  claims: "f66874f9959996f58fc128ece2d675ae602f946d399d5af5ccc0b947d6be78bf"
related: []
---

## What happens

x2 is an empty queue that still takes deposits: each deposit of exactly 1 ETH lines its sender up for 150% back, and later deposits pay the head with send. A depositor whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x7b878869b9971e0c94ca66d8e6c1488fa97158ab#code) queues each depositor and pays the queue head with an unchecked send in a later depositor's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x7b878869b9971e0c94ca66d8e6c1488fa97158ab#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

The fallback calls makeDeposit (lines 161-183), which takes exactly 1 ETH, queues msg.sender for 150% of it (line 164), pays the owner 10% (line 175), and when the balance covers the head's payout marks it paid and sends it (lines 178-179) without checking the result, then advances currentPaymentIndex (line 181). A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0xb5e9f0ad611154bf8f135c85683981dd5ac84a94, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source; the line numbers refer to it.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one 1 ETH deposit by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only receive 10% of each deposit and transfer ownership.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
