---
id: contract-5d34493e-stipend-locked-payout
format: 2
title: "Doubler pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5d34493ef839239346d31877cae1afa05420af3b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5d34493ef839239346d31877cae1afa05420af3b#code
  proxy_of:
  copies: 4
  family: "0x6a418f2ae93295f3126c2fd64166397b9b33bf2512e62e092849cd055128544d"
  upgradeable: "no"
  admin: "0xb41bde3553f31330b4f17f375658d51befb165f3"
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
- id: entry
  selector: '0x5d34493ef839239346d31877cae1afa05420af3b'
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0527fe97dcb620000000000000000000000000000000000000000000000000000000060005260006000600460006729a2241af62c0000735d34493ef839239346d31877cae1afa05420af3b5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x5d34493ef839239346d31877cae1afa05420af3b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000018fae27693b40000'
  says: with one 1 ETH entry in storage, a third party's 3 ETH entry pays that participant 1.8 ETH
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0527fe97dcb620000000000000000000000000000000000000000000000000000000060005260006000600460006729a2241af62c0000735d34493ef839239346d31877cae1afa05420af3b5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x5d34493ef839239346d31877cae1afa05420af3b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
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
      code: '0x7fe97dcb62000000000000000000000000000000000000000000000000000000006000526000600060046000670de0b6b3a7640000735d34493ef839239346d31877cae1afa05420af3b5af1612000527f35c1d3490000000000000000000000000000000000000000000000000000000060005260006020526020612020602460006000735d34493ef839239346d31877cae1afa05420af3b5af1506040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000219ab540356cbb839cbe05303d7705fa'
  says: a 1 ETH entry is accepted and stored as participant 0
  for:
  - what
  - evidence-2
  - notes
- id: count
  storage: '0x5d34493ef839239346d31877cae1afa05420af3b'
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
  - '0x5d34493ef839239346d31877cae1afa05420af3b'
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
      code: '0x7315d03b33f8abd63059655b98c586f975ffc634013f735d34493ef839239346d31877cae1afa05420af3b3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x15d03b33, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: Doubler enter() takes 1 ETH entries and pays the head 1.8 ETH by an unchecked 2,300-gas send that a coded payee misses; the first entry goes to fees and the owner only takes fees or changes owner."
  claims: "dc3420c1a119dc526bd8e790ee0f86439a003809c0c8906bab003de609c0cd7d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "8e411175190f2765fe779d6335f3fee62fdd0c31b8945cbf2a0b6c72f66b5366"
related: []
---

## What happens

Doubler is an empty queue still open to entries: each of 1 ETH or more lines its sender up for 1.8 times that, and later entries pay the head with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x5d34493ef839239346d31877cae1afa05420af3b#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x5d34493ef839239346d31877cae1afa05420af3b#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) takes 1 ETH or more, stores msg.sender and its deposit, and once the pool counter exceeds twice the head's deposit sends the head 1.8 times that deposit by a CALL that forwards only the 2,300-gas stipend and whose result is dropped. The counter is lowered and payoutIdx advances either way. The first entry goes to the owner's fees in full. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0x15d03b33f8abd63059655b98c586f975ffc63401, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows source for this code; Sourcify and Routescan have none, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one 1 ETH entry by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
