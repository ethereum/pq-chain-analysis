---
id: x15-c305b640-stipend-locked-payout
format: 2
title: 'x15 pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88"
  name: "x15"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x99af8c144028ceb78225256e25d67511a8266466"
value:
  usd: 6178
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
  source: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  file: x15.sol
  line: 39
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  file: x15.sol
  line: 56
  has: 'participants[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73301b088c267bcc3a132691a8b18f9e5a4465e51531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c305b6401643b63dd9d74040bb16bb5c8bbbaa885af161200052611fe05173301b088c267bcc3a132691a8b18f9e5a4465e5153103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000018fae27693b40000'
  says: 'a third party''s 1 ETH entry pays 0x301b088c 1.8 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73301b088c267bcc3a132691a8b18f9e5a4465e51531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c305b6401643b63dd9d74040bb16bb5c8bbbaa885af161200052611fe05173301b088c267bcc3a132691a8b18f9e5a4465e5153103612020526040612000f3'
    '0x301b088c267bcc3a132691a8b18f9e5a4465e515':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000015'
  says: '21 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: 'participant 8, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: fees
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the owner''s fee counter is 0 ETH'
  for: [whose, notes]
- id: pot
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000001a5e27eef13e0000'
  says: 'the payout counter is 1.9 ETH'
  for: [evidence-2, whose, notes]
- id: head
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e573'
  is: '0x000000000000000000000000301b088c267bcc3a132691a8b18f9e5a4465e515'
  says: 'participant 8 is 0x301b088c'
  for: [evidence-2, notes]
- id: head-paid
  storage: '0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e574'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'it entered 1 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x301b088c267bcc3a132691a8b18f9e5a4465e515'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88']
  is: 4120000000000000000
  says: 'the contract holds 4.12 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter (x15.sol 56) sends the head by unchecked send in a later entrant's call; push runs pay a plain head and nothing once coded"
  claims: "7d04eec008ee1b393d05a7ac5e0fcb6fb6f2cd1bd2eced91d85172b8e3491ce1"
related: []
---

## What happens

x15 is a 2016 queue: each entry lines its sender up for 1.8 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xc305b6401643b63dd9d74040bb16bb5c8bbbaa88#code) holds 4.12 ETH; 13 of 21 participants still wait, and the next one entered 1 ETH.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender and the amount (lines 39-40), adds the entry to the payout counter, and when the counter exceeds twice the head's entry sends the head 1.8 times its entry (line 56) without checking the result; it then lowers the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 21 participants, payoutIdx 8, participant 8 (0x301b088c, no code) entered 1 ETH, payout counter 1.9 ETH, fee counter 0 ETH, balance 4.12 ETH. Entry is open to anyone and nothing closes it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; no refused account is established at 26,699,774.
