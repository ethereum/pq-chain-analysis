---
id: x3-bb9854bf-stipend-locked-payout
format: 2
title: 'X3 pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbb9854bfd082c48b4d426ac6a2a152b01326f46f"
  name: "X3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb9854bfd082c48b4d426ac6a2a152b01326f46f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdd68da49b2a0c46eb508bd4f18044b5c6268ad60"
value:
  usd: 2999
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
  source: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  file: X3.sol
  line: 40
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  file: X3.sol
  line: 56
  has: 'participants[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73dd098bb908985d9f9ef7029da4b1c9b7953334b631611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073bb9854bfd082c48b4d426ac6a2a152b01326f46f5af161200052611fe05173dd098bb908985d9f9ef7029da4b1c9b7953334b63103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000003782dace9d900002'
  says: 'a third party''s 10 ETH entry pays 0xdd098bb9 4 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73dd098bb908985d9f9ef7029da4b1c9b7953334b631611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073bb9854bfd082c48b4d426ac6a2a152b01326f46f5af161200052611fe05173dd098bb908985d9f9ef7029da4b1c9b7953334b63103612020526040612000f3'
    '0xdd098bb908985d9f9ef7029da4b1c9b7953334b6':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: '4 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'participant 2, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: fees
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the owner''s fee counter is 0 ETH'
  for: [whose, notes]
- id: pot
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  says: 'the payout counter is 3 ETH'
  for: [evidence-2, whose, notes]
- id: head
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e567'
  is: '0x000000000000000000000000dd098bb908985d9f9ef7029da4b1c9b7953334b6'
  says: 'participant 2 is 0xdd098bb9'
  for: [evidence-2, notes]
- id: head-paid
  storage: '0xbb9854bfd082c48b4d426ac6a2a152b01326f46f'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e568'
  is: '0x0000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: 'it entered 2 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0xdd098bb908985d9f9ef7029da4b1c9b7953334b6'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbb9854bfd082c48b4d426ac6a2a152b01326f46f']
  is: 2000000000000000000
  says: 'the contract holds 2 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter (X3.sol 56) sends the head by unchecked send in a later entrant's call; push runs pay a plain head and nothing once coded"
  claims: "82f0c8a870d8a065c68244bd2bc95a4bcb945e06d0f86b765658197ac7be73bb"
related: []
---

## What happens

X3 is a 2016 queue: each entry lines its sender up for twice what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xbb9854bfd082c48b4d426ac6a2a152b01326f46f#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xbb9854bfd082c48b4d426ac6a2a152b01326f46f#code) holds 2 ETH; 2 of 4 participants still wait, and the next one entered 2 ETH.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender and the amount (lines 40-41), adds the entry to the payout counter, and when the counter exceeds three times the head's entry sends the head twice its entry (line 56) without checking the result; it then lowers the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 4 participants, payoutIdx 2, participant 2 (0xdd098bb9, no code) entered 2 ETH, payout counter 3 ETH, fee counter 0 ETH, balance 2 ETH. Entry is open to anyone and nothing closes it.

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
