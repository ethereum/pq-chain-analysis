---
id: bank-6f3eb623-stipend-locked-payout
format: 2
title: "Bank's closing call wipes a depositor whose account refuses its payment"
status: confirmed
severity: INFORMATIONAL
justification: "The manager's call returns most deposits by unchecked send and clears them; a coded depositor loses its deposit."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6f3eb623960f61833cb42ec81455cf99fe76f7a8"
  name: "Bank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f3eb623960f61833cb42ec81455cf99fe76f7a8#code
  proxy_of:
  copies: 2
  family: '0x61ce5a271ed060b0ac8e965a20b1a9961913e82c49f1508e1c74e58dd396ba74'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Depositors should withdraw before their account takes code that can't take 2,300 gas; decay clears what it could not pay."
evidence_level: source
checks:
- id: entry
  selector: '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8'
  fn: decay()
  says: the code has decay(), the manager's closing call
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
      code: '0x341561000757005b6020611fc060006000670de0b6b3a7640000736f3eb623960f61833cb42ec81455cf99fe76f7a85af161200052736f3eb623960f61833cb42ec81455cf99fe76f7a86000527f54fac9190000000000000000000000000000000000000000000000000000000060205273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060246000600073ee291517c6290faf94dee71647c27b9737b2a2d25af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xee291517c6290faf94dee71647c27b9737b2a2d2':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000002'
        '0xa7c5ba7114a813b50159add3a36832908dc83db71d0b9a24c2ad0f83be958207': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x9adb202b1492743bc00c81d33cdc6423fa8c79109027eb6a845391e8fc1f0481': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xabdd952789b2b2e7fdab53e9583ee5da047f3d213858c209c7fa375b3bdfe62d': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: with one 0.1 ETH deposit stored behind a later one, the manager's decay returns it 0.1 ETH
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
      code: '0x341561000757005b6020611fc060006000670de0b6b3a7640000736f3eb623960f61833cb42ec81455cf99fe76f7a85af161200052736f3eb623960f61833cb42ec81455cf99fe76f7a86000527f54fac9190000000000000000000000000000000000000000000000000000000060205273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060246000600073ee291517c6290faf94dee71647c27b9737b2a2d25af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xee291517c6290faf94dee71647c27b9737b2a2d2':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
    '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000002'
        '0xa7c5ba7114a813b50159add3a36832908dc83db71d0b9a24c2ad0f83be958207': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x9adb202b1492743bc00c81d33cdc6423fa8c79109027eb6a845391e8fc1f0481': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xabdd952789b2b2e7fdab53e9583ee5da047f3d213858c209c7fa375b3bdfe62d': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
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
      code: '0x341561000757005b7fd0e30db00000000000000000000000000000000000000000000000000000000060005260206120006004600067016345785d8a0000736f3eb623960f61833cb42ec81455cf99fe76f7a85af1507fbbd4e8c9000000000000000000000000000000000000000000000000000000006000526020612020600460006000736f3eb623960f61833cb42ec81455cf99fe76f7a85af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 0.1 ETH deposit is accepted: the deposit count goes to 1'
  for:
  - what
  - evidence-2
  - notes
- id: manager
  call: '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8'
  fn: manager()(address)
  is: '0xee291517c6290faf94dee71647c27b9737b2a2d2'
  says: the manager is 0xee291517
  for:
  - evidence-2
  - notes
- id: count
  call: '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8'
  fn: numDeposits()(uint256)
  is: 0
  says: nobody has deposited
  for:
  - evidence-2
  - notes
- id: manager-nonce
  nonce: '0xee291517c6290faf94dee71647c27b9737b2a2d2'
  is: 549
  says: the manager has sent 549 transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f3eb623960f61833cb42ec81455cf99fe76f7a8'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73baa43006db572fbe2d49439ee32f72723b3d0e883f736f3eb623960f61833cb42ec81455cf99fe76f7a83f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xbaa43006, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show Bank empty yet accepting a 0.1 ETH deposit, and the manager's decay pays a stored depositor 0.1 ETH by send while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "c8f7b7d4a90cca3ca1a29d65955fce2b9a028b80d33a0268a14a7202dc30f251"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "91eaa43b279a54f04e8751876ad74cb051ce2701faaaa31476ae5d52d12948f6"
related: []
---

## What happens

Bank is an unused savings game that still takes deposits. Its manager can close it with decay, which sends every depositor but the latest its balance with send and clears it. If a depositor's account has code that can't take the 2,300-gas stipend, the send fails unnoticed and the ETH stays.

## Evidence

- [decay](https://etherscan.io/address/0x6f3eb623960f61833cb42ec81455cf99fe76f7a8#code) is for the manager alone; it sends each stored depositor but the latest its balance and clears the record without checking the result.
- [The contract](https://etherscan.io/address/0x6f3eb623960f61833cb42ec81455cf99fe76f7a8#code) holds nothing at the block and nobody has deposited, but it still accepts a deposit.

## Reviewer notes

### Mechanism

deposit stores msg.sender from slot 1 up. decay, only for the manager and only 90 seconds after the last deposit, goes through depositor slots 0 to numDeposits - 1, sends each its balance and sets balance and profit to 0. A failed send is not noticed. The latest depositor is skipped. A depositor's own withdraw pays its caller by send and keeps the record if that fails; the manager can run decay first.

Dormant: nobody is owed anything until someone deposits, which is open to anyone; the manager 0xee291517 then has to act. Its key has sent transactions and is presumed live. The contract runs the code of 0xbaa43006db572fbe2d49439ee32f72723b3d0e88, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: verified; the path was read in it.
- Executed as read-only calls, with stand-ins for the accounts that act. Two deposits are stored, the stand-in's first, and the manager runs decay. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim after decay: none for a depositor decay reached.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
