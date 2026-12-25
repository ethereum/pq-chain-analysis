---
id: dynamicpyramid-6b62497f-stipend-locked-payout
format: 2
title: 'DynamicPyramid pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d"
  name: "DynamicPyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d#code
  proxy_of:
  copies: 5
  family: '0x6291d69f86f62322716234e4ab2d3449eca5bf0c3a31d6b69e332c708d5e6940'
  upgradeable: "no"
  admin:
value:
  usd: 167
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
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  line: 49
  has: 'participants.push(Participant(msg.sender, (msg.value * pyramidMultiplier) / 100));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  line: 62
  has: 'participants[payoutOrder].etherAddress.send(payoutToSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x739c41495f35a0738f89d22800446b2b01b7831d1631611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af161200052611fe051739c41495f35a0738f89d22800446b2b01b7831d163103612020526040612000f3'
    '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x0000000000000000000000009c41495f35a0738f89d22800446b2b01b7831d16'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000029a2241af62c0000'
  says: 'with one 1 ETH entry in storage, 3 more by a third party pay the first participant 3 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x739c41495f35a0738f89d22800446b2b01b7831d1631611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000736b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d5af161200052611fe051739c41495f35a0738f89d22800446b2b01b7831d163103612020526040612000f3'
    '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x0000000000000000000000009c41495f35a0738f89d22800446b2b01b7831d16'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
    '0x9c41495f35a0738f89d22800446b2b01b7831d16':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'nobody has entered'
  for: [evidence-2, notes]
- id: standin-code
  code: '0x9c41495f35a0738f89d22800446b2b01b7831d16'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d']
  is: 111100000000000000
  says: 'the contract holds 0.1111 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays the queue head by unchecked send; nobody has entered yet and the balance is the creator's fees; checks pass at block 26,660,000."
  claims: "825a7cca6546bd7ebbb51c0e9d2d96fac20de722e6a8e030c96a0f452ff97a20"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "2dc8e48c81d9668f026eb5557bf2687de69d6b498a7dec68f1fc4b820463e97c"
related: []
---

## What happens

DynamicPyramid is a queue: each entry lines its sender up for up to 3 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d#code) holds 0.1111 ETH, none of it owed to anyone: nobody has joined the queue yet, and joining is open.

## Reviewer notes

### Mechanism

The fallback takes 1 ETH or more, stores msg.sender with a payout of three times its entry (line 49; the multiplier falls to 2 after 10 entries and 1.5 after 25) and, while the pot exceeds the head's payout, sends it (line 62) without checking the result; the pot is lowered and payoutOrder advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: no participants, balance 0.1111 ETH. Dormant: nobody is owed anything until someone enters with 1 ETH, which is open to anyone. The stand-in participant in the simulated call is 0x9c41495f (no code), the owner.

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
