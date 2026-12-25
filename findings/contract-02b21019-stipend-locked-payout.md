---
id: contract-02b21019-stipend-locked-payout
format: 2
title: 'thewhalegame pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x02b2101903eb6a51518e63e84b785180859fda9d"
  name: thewhalegame
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02b2101903eb6a51518e63e84b785180859fda9d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9d3baa3b83a3e4e7171d2dd73cdbd8ef5dae4012"
value:
  usd: 32
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73c9af344830d68f599ff244212bc6179416894d9c31611fe0526000600061000060007f0000000000000000000000000000000000000000000000036b8cb4bc1f6500007302b2101903eb6a51518e63e84b785180859fda9d5af161200052611fe05173c9af344830d68f599ff244212bc6179416894d9c3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000247b3232814ee0000'
  says: 'a third party''s 63.09 ETH entry pays entrant 8 42.06 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73c9af344830d68f599ff244212bc6179416894d9c31611fe0526000600061000060007f0000000000000000000000000000000000000000000000036b8cb4bc1f6500007302b2101903eb6a51518e63e84b785180859fda9d5af161200052611fe05173c9af344830d68f599ff244212bc6179416894d9c3103612020526040612000f3'
    '0xc9af344830d68f599ff244212bc6179416894d9c':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0x02b2101903eb6a51518e63e84b785180859fda9d'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x02b2101903eb6a51518e63e84b785180859fda9d'
  fn: payoutIdx()(uint256)
  is: 8
  says: 'entrant 8 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x02b2101903eb6a51518e63e84b785180859fda9d'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000f'
  says: '15 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x02b2101903eb6a51518e63e84b785180859fda9d'
  fn: balance()(uint256)
  is: 21130000000000000
  says: 'the pool counter is 0.0211 ETH'
  for: [notes, whose]
- id: head
  call: '0x02b2101903eb6a51518e63e84b785180859fda9d'
  fn: persons(uint256)(address,uint256)
  args: [8]
  is: ['0xc9af344830d68f599ff244212bc6179416894d9c', 21030000000000000000]
  says: 'entrant 8 is 0xc9af3448 with a 21.03 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xc9af344830d68f599ff244212bc6179416894d9c'
  is: contract
  says: 'that account has code (6546 bytes)'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x02b2101903eb6a51518e63e84b785180859fda9d']
  is: 21130000000000000
  says: 'the contract holds 0.0211 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the push pays the head 42.06 ETH with its current code and pays nothing once its code writes storage; payoutIdx 8 and 0.0211 ETH at the block."
  claims: "c6ffe767a87a8b3df65e386ad7d8da31674c0a9f411ccf155e1bd9016ccad951"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "1620ed57ab6ec72de67049d08894c852fb8bd783868a96dc707c90670825651a"
related: []
---

## What happens

thewhalegame is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x02b2101903eb6a51518e63e84b785180859fda9d#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x02b2101903eb6a51518e63e84b785180859fda9d#code) holds 0.0211 ETH; entrant 8 of 15 is next and entered 21.03 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 15 entrants, payoutIdx 8, entrant 8 (0xc9af3448, 6546 bytes of code) entered 21.03 ETH, pool counter 0.0211 ETH, balance 0.0211 ETH. Its current code takes the stipend: the push run pays it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account with its current code, and pays nothing once its code writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: checks reworded: the push pays the head with its current code; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; at 26,699,774, 2 have code or an EIP-7702 delegation: 0xc9af344830d68f599ff244212bc6179416894d9c (contract), 0xdebfbb0719657648324df3777ac78e194c48dbe6 (contract).
