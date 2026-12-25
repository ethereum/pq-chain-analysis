---
id: contract-f767fca8-stipend-locked-payout
format: 2
title: 'LuckyDoubler pays entrants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay a waiting entrant by unchecked send; a coded one is marked paid and its payout goes to the owner.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf767fca8e65d03fe16d4e38810f5e5376c3372a8"
  name: LuckyDoubler
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf767fca8e65d03fe16d4e38810f5e5376c3372a8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 300
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a waiting entrant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7368483a0029368d2538745960f8f653302780318631611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f767fca8e65d03fe16d4e38810f5e5376c3372a85af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f767fca8e65d03fe16d4e38810f5e5376c3372a85af161200052611fe0517368483a0029368d2538745960f8f65330278031863103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001158e460913d0000'
  says: 'two entries of 1 ETH by a third party pay a waiting entrant 1.25 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7368483a0029368d2538745960f8f653302780318631611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f767fca8e65d03fe16d4e38810f5e5376c3372a85af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f767fca8e65d03fe16d4e38810f5e5376c3372a85af161200052611fe0517368483a0029368d2538745960f8f65330278031863103612020526040612000f3'
    '0x68483a0029368d2538745960f8f6533027803186':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xf767fca8e65d03fe16d4e38810f5e5376c3372a8'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: '16 entries have been made'
  for: [evidence-2, notes]
- id: unpaid
  storage: '0xf767fca8e65d03fe16d4e38810f5e5376c3372a8'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: '4 entries are unpaid'
  for: [evidence-2, notes]
- id: waiting
  storage: '0xf767fca8e65d03fe16d4e38810f5e5376c3372a8'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dd0'
  is: '0x00000000000000000000000068483a0029368d2538745960f8f6533027803186'
  says: 'entry 8 is 0x68483a00'
  for: [evidence-2, notes]
- id: waiting-owed
  storage: '0xf767fca8e65d03fe16d4e38810f5e5376c3372a8'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dd2'
  is: '0x0000000000000000000000000000000000000000000000001158e460913d0000'
  says: 'it is owed 1.25 ETH'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x68483a0029368d2538745960f8f6533027803186'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf767fca8e65d03fe16d4e38810f5e5376c3372a8']
  is: 200000000000000000
  says: 'the contract holds 0.2 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays a waiting entrant by unchecked send, marks it paid and sends the rest to the owner; checks pass at block 26,660,000."
  claims: "c89d47e57e246d4f037c6fecd0ed0d393c460a24786f0f330f06fc0468ff8c6b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "70f1242879c79502c0674aeaf48b904b6a6c24dfe63ee005236763ee16bbac8c"
related: []
---

## What happens

LuckyDoubler takes entries of 1 ETH and, on each new one, picks a waiting entrant and sends it 1.25 ETH if the pot covers that. An entrant whose account has code that can't take the 2,300-gas stipend is marked as paid and gets nothing.

## Evidence

- [The fallback](https://etherscan.io/address/0xf767fca8e65d03fe16d4e38810f5e5376c3372a8#code) stores each entrant and pays one waiting entrant with an unchecked send in a later entrant's transaction, marking it paid either way.
- [The contract](https://etherscan.io/address/0xf767fca8e65d03fe16d4e38810f5e5376c3372a8#code) holds 0.2 ETH; 4 of 16 entries still wait for 1.25 ETH each, so new entries must come first.

## Reviewer notes

### Mechanism

Etherscan's verified source: the fallback takes 1 ETH, stores msg.sender with its payout (line 77), picks one unpaid entry from the last block hash and, if the pot exceeds its payout, sends it (line 92) without checking the result and marks it paid. A send to an account whose code needs more than 2,300 gas fails and the entry is closed. Whatever lies outside the pot then goes to the owner as fees in the same transaction, the failed payout included.

At the block: 16 entries, 4 unpaid (8, 9, 11 and 12, counted from 0); entry 8 is 0x68483a00's (no code). Two entries of 1 ETH in this block would pay it. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner's functions change the settings and take fees; none pays an entrant.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
