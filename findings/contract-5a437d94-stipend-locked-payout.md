---
id: contract-5a437d94-stipend-locked-payout
format: 2
title: 'thesimplegame pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5a437d94843541d5cb83221a4a4b253de30b97b7"
  name: NotAnotherPonzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a437d94843541d5cb83221a4a4b253de30b97b7#code
  proxy_of:
  copies: 4
  family: "0x3ebf95461454a9a03cd1be9ab6eb4c9a7cfe8bb94d80fd6f467116554f520bf2"
  upgradeable: "no"
  admin: "0x56f0bf1ff1c7526687fdf61b0e6889a105dfcfc5"
value:
  usd: 97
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
      code: '0x36600557005b734552b43371333cc80c450cbc2b405f692dabf3e131611fe0526000600061000060007f0000000000000000000000000000000000000000000000000429d069189e0000735a437d94843541d5cb83221a4a4b253de30b97b75af161200052611fe051734552b43371333cc80c450cbc2b405f692dabf3e13103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001bc16d674ec8000'
  says: 'a third party''s 0.3 ETH entry pays entrant 1 0.125 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b734552b43371333cc80c450cbc2b405f692dabf3e131611fe0526000600061000060007f0000000000000000000000000000000000000000000000000429d069189e0000735a437d94843541d5cb83221a4a4b253de30b97b75af161200052611fe051734552b43371333cc80c450cbc2b405f692dabf3e13103612020526040612000f3'
    '0x4552b43371333cc80c450cbc2b405f692dabf3e1':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  fn: payoutIdx()(uint256)
  is: 1
  says: 'entrant 1 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: '3 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  fn: balance()(uint256)
  is: 65000000000000000
  says: 'the pool counter is 0.065 ETH'
  for: [notes, whose]
- id: head
  call: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  fn: persons(uint256)(address,uint256)
  args: [1]
  is: ['0x4552b43371333cc80c450cbc2b405f692dabf3e1', 100000000000000000]
  says: 'entrant 1 is 0x4552b433 with a 0.1 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x4552b43371333cc80c450cbc2b405f692dabf3e1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5a437d94843541d5cb83221a4a4b253de30b97b7']
  is: 65000000000000000
  says: 'the contract holds 0.065 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0x5a437d94843541d5cb83221a4a4b253de30b97b7'
  is: contract
  bytes: 1072
  says: 'the runtime code is 1,072 bytes'
  for: [notes]
- id: twin-size
  code: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  is: contract
  bytes: 1072
  says: 'the carded twin 0x7894ccf2''s runtime code is also 1,072 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  has: '01808355909350908184801582901161026b5760020281600202836000526020'
  says: 'the twin''s code has this contract''s 32 bytes at offset 536'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: same code as confirmed 0x7894ccf2 (size and run checks, hashes match); push runs: a later entry pays the head while plain, nothing once coded; no withdraw"
  claims: "319754529a6d9d09d29dc70b7c1390b4c9bec14cce3e74fe80237d3bfc06e35e"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.name and contract.code changed to the tool's Etherscan reading; the card's claims and checks are unchanged."
  claims: "162b0fb6688161d6d2d28fe0a3bac61656565c43fa230f6497b0a7b7c515f973"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name capitalization restored to the Etherscan reading; only contract.name changed."
  claims: "782f63602a0f476d7574e0cc463c8086bf0e8aeda76b19b82c8663a2ca91ae52"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 4 to match its copies list; checks pass at block 26,660,000."
  claims: "215683df788f2b489e5d61dbf50c45c43f09d2b277f1a0165f735707c9fda532"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "8992a88c116e017e705799d12ac07dc9c8e06c6a8a99fd8dfededa8775385f52"
related: []
---

## What happens

thesimplegame is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x5a437d94843541d5cb83221a4a4b253de30b97b7#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x5a437d94843541d5cb83221a4a4b253de30b97b7#code) holds 0.065 ETH; entrant 1 of 3 is next and entered 0.1 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 3 entrants, payoutIdx 1, entrant 1 (0x4552b433, no code) entered 0.1 ETH, pool counter 0.065 ETH, balance 0.065 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Same code as 0x7894ccf2, already carded: both runtimes are 1,072 bytes and share the 32 bytes at offset 536; the full code hashes match at the block.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; no refused account is established at 26,699,774.
