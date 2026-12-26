---
id: contract-a83c4a6d-stipend-locked-payout
format: 2
title: 'fairandeasy pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa83c4a6d0418074655bdbe74fed8435c46c19f66"
  name: fairandeasy
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa83c4a6d0418074655bdbe74fed8435c46c19f66#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x89a64c31240eee15e8884667ad1877761c63afe6"
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can''t move its ETH.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73e115816138e9d0ab30e1a080edeb3bf787c733f431611fe0526000600061000060007f0000000000000000000000000000000000000000000000000b9a1192183a000073a83c4a6d0418074655bdbe74fed8435c46c19f665af161200052611fe05173e115816138e9d0ab30e1a080edeb3bf787c733f43103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000008b38d2d922b8000'
  says: 'a third party''s 0.836 ETH entry pays entrant 19 0.627 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73e115816138e9d0ab30e1a080edeb3bf787c733f431611fe0526000600061000060007f0000000000000000000000000000000000000000000000000b9a1192183a000073a83c4a6d0418074655bdbe74fed8435c46c19f665af161200052611fe05173e115816138e9d0ab30e1a080edeb3bf787c733f43103612020526040612000f3'
    '0xe115816138e9d0ab30e1a080edeb3bf787c733f4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0xa83c4a6d0418074655bdbe74fed8435c46c19f66'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xa83c4a6d0418074655bdbe74fed8435c46c19f66'
  fn: payoutIdx()(uint256)
  is: 19
  says: 'entrant 19 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xa83c4a6d0418074655bdbe74fed8435c46c19f66'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000022'
  says: '34 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0xa83c4a6d0418074655bdbe74fed8435c46c19f66'
  fn: balance()(uint256)
  is: 10100000000000000
  says: 'the pool counter is 0.0101 ETH'
  for: [notes, whose]
- id: head
  call: '0xa83c4a6d0418074655bdbe74fed8435c46c19f66'
  fn: persons(uint256)(address,uint256)
  args: [19]
  is: ['0xe115816138e9d0ab30e1a080edeb3bf787c733f4', 418000000000000000]
  says: 'entrant 19 is 0xe1158161 with a 0.418 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xe115816138e9d0ab30e1a080edeb3bf787c733f4'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa83c4a6d0418074655bdbe74fed8435c46c19f66']
  is: 10100000000000000
  says: 'the contract holds 0.0101 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the push pays entrant 19 0.627 ETH with no code and nothing once its code writes storage; payoutIdx 19 and 0.0101 ETH at the block."
  claims: "f55647b8e34eb024bb5e2b71081ae88a2e0bc99d9575cd4d4cd607093a945273"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "24d152043a4cc3331c627f2bae30ad5cd6339414c26c35d88a4abcdf96a88f34"
related: []
---

## What happens

fairandeasy is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xa83c4a6d0418074655bdbe74fed8435c46c19f66#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa83c4a6d0418074655bdbe74fed8435c46c19f66#code) holds 0.0101 ETH; entrant 19 of 34 is next and entered 0.418 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 34 entrants, payoutIdx 19, entrant 19 (0xe1158161, no code) entered 0.418 ETH, pool counter 0.0101 ETH, balance 0.0101 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only change the owner; no fee is taken.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 8 accounts are owed or hold value; at 26,699,774, 3 have code or an EIP-7702 delegation: 0xc9af344830d68f599ff244212bc6179416894d9c (contract), 0xdebfbb0719657648324df3777ac78e194c48dbe6 (contract), 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
