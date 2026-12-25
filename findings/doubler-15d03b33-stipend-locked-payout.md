---
id: doubler-15d03b33-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x15d03b33f8abd63059655b98c586f975ffc63401"
  name: "Doubler"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15d03b33f8abd63059655b98c586f975ffc63401#code
  proxy_of:
  copies: 4
  family: '0x6a418f2ae93295f3126c2fd64166397b9b33bf2512e62e092849cd055128544d'
  upgradeable: "no"
  admin: "0x4f691fb14282fd40517511b47d33fed39dbd6a69"
value:
  usd: 750
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0x15d03b33f8abd63059655b98c586f975ffc63401'
  file: Doubler.sol
  line: 34
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x15d03b33f8abd63059655b98c586f975ffc63401'
  file: Doubler.sol
  line: 47
  has: 'participants[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x734f691fb14282fd40517511b47d33fed39dbd6a6931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af161200052611fe051734f691fb14282fd40517511b47d33fed39dbd6a693103612020526040612000f3'
    '0x15d03b33f8abd63059655b98c586f975ffc63401':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000004f691fb14282fd40517511b47d33fed39dbd6a69'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000018fae27693b40000'
  says: 'with one 1 ETH entry in storage, 3 more by a third party pay the first participant 1.8 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x734f691fb14282fd40517511b47d33fed39dbd6a6931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007315d03b33f8abd63059655b98c586f975ffc634015af161200052611fe051734f691fb14282fd40517511b47d33fed39dbd6a693103612020526040612000f3'
    '0x15d03b33f8abd63059655b98c586f975ffc63401':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000004f691fb14282fd40517511b47d33fed39dbd6a69'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
    '0x4f691fb14282fd40517511b47d33fed39dbd6a69':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0x15d03b33f8abd63059655b98c586f975ffc63401'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'nobody has entered'
  for: [evidence-2, notes]
- id: standin-code
  code: '0x4f691fb14282fd40517511b47d33fed39dbd6a69'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x15d03b33f8abd63059655b98c586f975ffc63401']
  is: 500000000000000000
  says: 'the contract holds 0.5 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() pays the queue head by unchecked send; nobody has entered yet and the 0.5 ETH is in no counter; checks pass at block 26,660,000."
  claims: "c48f490ba965eb54e79d3dbcce320262f367ecf801e7873865f2261c6dbfe19d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "1fcb49ca336006aacad9ad6e3b7b85ce0c0155e8cf4593640d3c83700d27d142"
related: []
---

## What happens

Doubler is a queue: each entry lines its sender up for 1.8 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x15d03b33f8abd63059655b98c586f975ffc63401#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x15d03b33f8abd63059655b98c586f975ffc63401#code) holds 0.5 ETH, none of it owed to anyone: nobody has joined the queue yet, and joining is open.

## Reviewer notes

### Mechanism

enter() (also the fallback) takes 1 ETH or more, stores msg.sender (line 34) and, once the pot exceeds twice the head's entry, sends the head 1.8 times its entry (line 47) without checking the result; the pot is lowered and payoutIdx advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract. The 0.5 ETH came with the deployment and is in no counter, so no function pays it out.

At the block: no participants, balance 0.5 ETH. Dormant: nobody is owed anything until someone enters with 1 ETH, which is open to anyone. The stand-in participant in the simulated call is 0x4f691fb1 (no code), the owner.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender and storage set as after one 1 ETH entry by a stand-in participant: later entries pay it while it has no code, and pay nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
