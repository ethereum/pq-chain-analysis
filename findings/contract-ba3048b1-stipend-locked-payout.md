---
id: contract-ba3048b1-stipend-locked-payout
format: 2
title: "This queue pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xba3048b17d1e8c1412ea29af9af795786065b5f9"
  name: copypaste
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba3048b17d1e8c1412ea29af9af795786065b5f9#code
  proxy_of:
  copies: 4
  family: "0x3ebf95461454a9a03cd1be9ab6eb4c9a7cfe8bb94d80fd6f467116554f520bf2"
  upgradeable: "no"
  admin: "0xe115816138e9d0ab30e1a080edeb3bf787c733f4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; nothing else moves its ETH."
evidence_level: bytecode
checks:
- id: entry
  selector: '0xba3048b17d1e8c1412ea29af9af795786065b5f9'
  fn: enter()
  says: the code has enter(), the function that queues and pays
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0527fe97dcb62000000000000000000000000000000000000000000000000000000006000526000600060046000670429d069189e000073ba3048b17d1e8c1412ea29af9af795786065b5f95af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xba3048b17d1e8c1412ea29af9af795786065b5f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001bc16d674ec8000'
  says: with one 0.1 ETH entry in storage, a third party's 0.3 ETH entry pays that participant 0.125 ETH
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0527fe97dcb62000000000000000000000000000000000000000000000000000000006000526000600060046000670429d069189e000073ba3048b17d1e8c1412ea29af9af795786065b5f95af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xba3048b17d1e8c1412ea29af9af795786065b5f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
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
      code: '0x7fe97dcb6200000000000000000000000000000000000000000000000000000000600052600060006004600067016345785d8a000073ba3048b17d1e8c1412ea29af9af795786065b5f95af1612000527fa2f9eac6000000000000000000000000000000000000000000000000000000006000526000602052602061202060246000600073ba3048b17d1e8c1412ea29af9af795786065b5f95af1506040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000219ab540356cbb839cbe05303d7705fa'
  says: a 0.1 ETH entry is accepted and stored as participant 0
  for:
  - what
  - evidence-2
  - notes
- id: count
  storage: '0xba3048b17d1e8c1412ea29af9af795786065b5f9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nobody has entered
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba3048b17d1e8c1412ea29af9af795786065b5f9'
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
      code: '0x735a437d94843541d5cb83221a4a4b253de30b97b73f73ba3048b17d1e8c1412ea29af9af795786065b5f93f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x5a437d94, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: enter() takes any amount up to 10 ETH, pays the head 125% by an unchecked 2,300-gas send that a coded payee misses, and the owner only changes the owner; fees go out at each entry."
  claims: "6520ff990ceadbc6527bf70d2076839ab80905f1e77d382e705119e9281de513"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "35f877876fe33b80871ba1868a76af428be0ca8a91f8af7cacbfe496c38e8218"
related: []
---

## What happens

This empty queue still takes entries: each entry lines its sender up for 125% of it (at most 10 ETH counts), and later entries pay the head with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xba3048b17d1e8c1412ea29af9af795786065b5f9#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xba3048b17d1e8c1412ea29af9af795786065b5f9#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) takes any amount (at most 10 ETH counts), stores msg.sender and its amount, adds the entry to the pool counter less a 10% fee sent to the owner (the first entry goes to the counter in full), and while the counter exceeds 125% of the head's amount sends it that by a CALL that forwards only the 2,300-gas stipend and whose result is dropped. The counter is lowered and payoutIdx advances either way. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0x5a437d94843541d5cb83221a4a4b253de30b97b7, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows source for this code; Sourcify and Routescan have none, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one 0.1 ETH entry by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only change the owner; the fees are sent to it at each entry.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: corrected: enter() takes any amount (no 0.01 ETH minimum; at most 10 ETH counts) and the first entry goes to the pool in full; confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
