---
id: contract-ba6284ca-stipend-locked-payout
format: 2
title: 'Ethstick pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded one is marked paid and its payout goes out as a fee.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xba6284ca128d72b25f1353fadd06aa145d9095af"
  name: Ethstick
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba6284ca128d72b25f1353fadd06aa145d9095af#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 993
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73436cec39f266a3e0f81767267a5c730a2fbca9be31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000004563918244f4000073ba6284ca128d72b25f1353fadd06aa145d9095af5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000004563918244f4000073ba6284ca128d72b25f1353fadd06aa145d9095af5af161200052611fe05173436cec39f266a3e0f81767267a5c730a2fbca9be3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000053444835ec580000'
  says: 'two entries of 5 ETH by a third party pay the next in line 6 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73436cec39f266a3e0f81767267a5c730a2fbca9be31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000004563918244f4000073ba6284ca128d72b25f1353fadd06aa145d9095af5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000004563918244f4000073ba6284ca128d72b25f1353fadd06aa145d9095af5af161200052611fe05173436cec39f266a3e0f81767267a5c730a2fbca9be3103612020526040612000f3'
    '0x436cec39f266a3e0f81767267a5c730a2fbca9be':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: order
  storage: '0xba6284ca128d72b25f1353fadd06aa145d9095af'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000092'
  says: 'entry 146, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xba6284ca128d72b25f1353fadd06aa145d9095af'
  slot: '0xc'
  is: '0x00000000000000000000000000000000000000000000000000000000000000d4'
  says: '212 entries have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0xba6284ca128d72b25f1353fadd06aa145d9095af'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4ab0f'
  is: '0x000000000000000000000000436cec39f266a3e0f81767267a5c730a2fbca9be'
  says: 'entry 146 is 0x436cec39'
  for: [evidence-2, notes]
- id: head-owed
  storage: '0xba6284ca128d72b25f1353fadd06aa145d9095af'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4ab11'
  is: '0x00000000000000000000000000000000000000000000000053444835ec580000'
  says: 'it is owed 6 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x436cec39f266a3e0f81767267a5c730a2fbca9be'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xba6284ca128d72b25f1353fadd06aa145d9095af']
  is: 661998314122500000
  says: 'the contract holds 0.662 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays the queue head by unchecked send, marks it paid and moves the unpaid ETH on as fees; checks pass at block 26,660,000."
  claims: "a087e4ac472e6a0bf9d49caa9674586a4a7b38527f768366d7ca0e94a7e617f3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "47dbdb8c0b2db96faeeefa791781ee213d012f0c318b258c1ecac25ae5907f20"
related: []
---

## What happens

Ethstick is a queue: each entry lines its sender up for 1.2 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is marked as paid and gets nothing.

## Evidence

- [The fallback](https://etherscan.io/address/0xba6284ca128d72b25f1353fadd06aa145d9095af#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xba6284ca128d72b25f1353fadd06aa145d9095af#code) holds 0.662 ETH; 66 of 212 entries still wait, and the next one is owed 6 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

Etherscan's verified source: the fallback takes 0.1 to 5 ETH, stores msg.sender with a payout of 1.2 times the entry (line 81), and while the pot exceeds the head's payout sends it (line 141) without checking the result, marks it paid and moves on. A send to an account whose code needs more than 2,300 gas fails and the entry is closed. The unpaid ETH is then outside the pot, so the same transaction sends it on as a fee: to the owner, or to a ranked entrant.

At the block: 212 entries, payoutOrder 146; the next is 0x436cec39 (no code), owed 6 ETH; pot 0.662 ETH. Two entries of 5 ETH would pay it. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only change the settings and take fees.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 38 accounts are owed or hold value; no refused account is established at 26,699,774.
