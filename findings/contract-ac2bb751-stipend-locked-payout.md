---
id: contract-ac2bb751-stipend-locked-payout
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
  address: "0xac2bb751cd9528ffbcfdbbd976b906baed792a56"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xac2bb751cd9528ffbcfdbbd976b906baed792a56#code
  proxy_of:
  copies: 5
  family: "0x5800ad62daeec286ed87fdc90a35b07a45858efacac29ecff30968b27e5d77d1"
  upgradeable: "no"
  admin: "0x7ddc91d92f831ed6a3e19d15c3cfacbeda7b4b1c"
value:
  usd: 70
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
      code: '0x36600557005b73f641f0088827e2cd52b11d2864cf885fdeba31b131611fe0526000600061000060007f000000000000000000000000000000000000000000000000d02ab486cedc000073ac2bb751cd9528ffbcfdbbd976b906baed792a565af161200052611fe05173f641f0088827e2cd52b11d2864cf885fdeba31b13103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000007ce66c50e2840000'
  says: 'a third party''s 15 ETH entry pays participant 17 9 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73f641f0088827e2cd52b11d2864cf885fdeba31b131611fe0526000600061000060007f000000000000000000000000000000000000000000000000d02ab486cedc000073ac2bb751cd9528ffbcfdbbd976b906baed792a565af161200052611fe05173f641f0088827e2cd52b11d2864cf885fdeba31b13103612020526040612000f3'
    '0xf641f0088827e2cd52b11d2864cf885fdeba31b1':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  fn: payoutIdx()(uint256)
  is: 17
  says: 'participant 17 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000001a'
  says: '26 participants have entered'
  for: [evidence-2, notes]
- id: pool
  call: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  fn: balance()(uint256)
  is: 46660516529681340
  says: 'the pool counter is 0.0467 ETH'
  for: [notes, whose]
- id: head
  call: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  fn: participants(uint256)(address,uint256)
  args: [17]
  is: ['0xf641f0088827e2cd52b11d2864cf885fdeba31b1', 5000000000000000000]
  says: 'participant 17 is 0xf641f008 with a 5 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xf641f0088827e2cd52b11d2864cf885fdeba31b1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xac2bb751cd9528ffbcfdbbd976b906baed792a56']
  is: 46660516529681340
  says: 'the contract holds 0.0467 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0xac2bb751cd9528ffbcfdbbd976b906baed792a56'
  is: contract
  bytes: 1138
  says: 'the runtime code is 1,138 bytes'
  for: [notes]
- id: twin-size
  code: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  is: contract
  bytes: 1138
  says: 'the carded twin 0xca7c390f''s runtime code is also 1,138 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  has: '600160a060020a0333169060009068056bc75e2d630fffff1934019082818181'
  says: 'the twin''s code has this contract''s 32 bytes at offset 569'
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
  note: "tools/verify_card.py, another model, from --prepare: same code as confirmed 0xca7c390f (size and run checks, hashes match); enter pays the head by unchecked stipend CALL; push runs back it; Mechanism now bytecode-only"
  claims: "add5a16c726beb7ec17348b8f3a439e003df3ff821cfaca378038205f89263a8"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 5 to match its copies list; checks pass at block 26,660,000."
  claims: "8646cd1eef7339623818768be020119f7e772e391b965355275ffc74ff36bd71"
related: []
---

## What happens

Doubler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xac2bb751cd9528ffbcfdbbd976b906baed792a56#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xac2bb751cd9528ffbcfdbbd976b906baed792a56#code) holds 0.0467 ETH; participant 17 of 26 is next and entered 5 ETH.

## Reviewer notes

### Mechanism

Read from the bytecode: enter(), also the fallback, stores the caller as the next participant and, while the pool counter covers the head's payout, pays it by a CALL with gas 0 and value, which forwards only the 2,300-gas stipend, discarding the result, then advances payoutIdx. A send to an account whose code needs more than the stipend fails, the entrant's transaction succeeds, and the head is passed over for good. At the block: 26 participants, payoutIdx 17, participant 17 0xf641f008 (no code) entered 5 ETH, pool counter 0.0467 ETH, balance 0.0467 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the bytecode and the node's reads.
- Same code as 0xca7c390f, already carded: both runtimes are 1,138 bytes and share the 32 bytes at offset 569; the full code hashes match at the block.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the only owner functions take collectedFees or change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: reworded: the Mechanism is read from the bytecode; it no longer also cites Etherscan's verified source.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 8 accounts are owed or hold value; no refused account is established at 26,699,774.
