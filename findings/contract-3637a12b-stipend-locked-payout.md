---
id: contract-3637a12b-stipend-locked-payout
format: 2
title: "DynamicPyramid pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf#code
  proxy_of:
  copies: 5
  family: "0x6291d69f86f62322716234e4ab2d3449eca5bf0c3a31d6b69e332c708d5e6940"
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
action: "Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; the owner can only take fees."
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1612000526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1612000526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000029a2241af62c0000'
  says: with one 1 ETH entry in storage, 3 more by a third party pay the first participant 3 ETH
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1612000526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1612000526000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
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
      code: '0x6000600060006000670de0b6b3a7640000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1612000527fa26dbf26000000000000000000000000000000000000000000000000000000006000526020612020600460006000733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf5af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 1 ETH entry is accepted: the participant count goes to 1'
  for:
  - what
  - evidence-2
  - notes
- id: count
  storage: '0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nobody has entered
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf'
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
      code: '0x7324ec083b6a022099003e3d035fed48b9a58296e53f733637a12b5e49a96d6d7bb7d02574f4ad8f628eaf3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x24ec083b, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The fallback takes 1 ETH entries and pays the head by an unchecked 2,300-gas send that a coded payee misses; the owner only takes fees, tunes the fee and multiplier, or changes owner."
  claims: "523988b1b9538c092b6fc4424e9fc738016f91df5a1707dec78d6b1176e21297"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "75c0d8571b3ca60d1a1262ecf7466b23bcae5a26f061ad588b07b3e64a4615c3"
related: []
---

## What happens

DynamicPyramid is an empty queue still open to entries: each of 1 ETH or more lines its sender up for up to 3 times that, and later entries pay the head with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x3637a12b5e49a96d6d7bb7d02574f4ad8f628eaf#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

The fallback takes 1 ETH or more, stores msg.sender with a payout of three times its entry (two times after 10 entries, 1.5 after 25; the owner can set 1.2 to 3), and while the pool exceeds the head's payout sends it by a CALL that forwards only the 2,300-gas stipend and whose result is dropped. The pool is lowered and the payout order advances either way. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0x24ec083b6a022099003e3d035fed48b9a58296e5, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows source for this code; Sourcify and Routescan have none, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one 1 ETH entry by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collected fees, change the owner, and tune the fee and the multiplier.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
