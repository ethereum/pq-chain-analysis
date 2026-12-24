---
id: rubixi-e8271920-stipend-locked-payout
format: 2
title: 'Rubixi pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe82719202e5965cf5d9b6673b7503a3b92de20be"
  name: "Rubixi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe82719202e5965cf5d9b6673b7503a3b92de20be#code
  proxy_of:
  copies: 2
  family: "0x5d300a40efbe8176b85ea632a0d3da8988e0256d9c3a36e87e40cc8884a9862f"
  upgradeable: "no"
  admin:
value:
  usd: 6031
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: record
  source: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  file: Rubixi.sol
  line: 51
  has: 'participants.push(Participant(msg.sender, (msg.value * pyramidMultiplier) / 100));'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  file: Rubixi.sol
  line: 64
  has: 'participants[payoutOrder].etherAddress.send(payoutToSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: count
  call: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  fn: totalParticipants()(uint256)
  is: 150
  says: '150 participants have entered'
  for: [evidence-2, notes]
- id: waiting
  call: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  fn: numberOfParticipantsWaitingForPayout()(uint256)
  is: 113
  says: '113 of them wait for a payout'
  for: [evidence-2, notes]
- id: order
  storage: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000025'
  says: 'payoutOrder is 37'
  for: [evidence-2, notes]
- id: pool
  storage: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  slot: '0x0'
  is: '0x00000000000000000000000000000000000000000000000029adbd7732a56b7e'
  says: 'the pool counter is 3.0033 ETH'
  for: [evidence-2, whose, notes]
- id: head
  call: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  fn: participantDetails(uint256)(address,uint256)
  args: [37]
  is: ['0xb3e3429824d31ba87edea73fac823a67f44c6015', 45]
  says: 'participant 37 is 0xb3e34298, owed 45 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0xb3e3429824d31ba87edea73fac823a67f44c6015'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe82719202e5965cf5d9b6673b7503a3b92de20be']
  is: 4022216114388156011
  says: 'the contract holds 4.0222 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addPayout pays the queue by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0xb3e34298 no code; 4.0222 ETH held."
  claims: "a7daa05aa1e36cef633adb741d85670d87a6936df40429f4b8b8817463f685c8"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "3b8933ece4f81174a621b90b551708bec005265780d5dca585d0fca30ffe77a2"
related: []
---

## What happens

Rubixi is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [addPayout](https://etherscan.io/address/0xe82719202e5965cf5d9b6673b7503a3b92de20be#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xe82719202e5965cf5d9b6673b7503a3b92de20be#code) holds 4.0222 ETH; 113 of 150 participants wait, and participant 37, next in line, is owed 45 ETH.

## Reviewer notes

### Mechanism

The fallback calls init and addPayout (lines 34-69): each entry of 1 ETH or more queues msg.sender with a payout (line 51), adds the entry less the fee to the pool counter, and while the counter covers the head's payout sends it (line 64) without checking the result, then reduces the counter and advances payoutOrder (lines 66-67). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 150 participants, payoutOrder 37, participant 37 (0xb3e34298, no code) owed 45 ETH, pool counter 3.0033 ETH, balance 4.0222 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the creator's functions take only collectedFees or change parameters.
- Copies (#4356): 2 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 2, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 85 accounts are owed or hold value; no refused account is established at 26,699,774.
