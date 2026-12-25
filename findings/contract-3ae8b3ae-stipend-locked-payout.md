---
id: contract-3ae8b3ae-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by sends the next entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code
  proxy_of:
  copies: 3
  family: "0xbfe1b9a62af4eac520cced50443da2264dc94f7c11641f68eac46f2651d8b4cd"
  upgradeable: "no"
  admin: "0xbdee88814d925fa25e70c8f06093033701dd1e45"
value:
  usd: 5848
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: enter
  selector: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: payoutIdx()(uint256)
  is: 4
  says: 'participant 4 is next in line'
  for: [evidence-2, notes]
- id: head
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: participants(uint256)(address,uint256)
  args: [4]
  is: ['0xbc3cddc867a4e0bd357ceaebfb272620b1777070', 1000000000000000000]
  says: 'participant 4 deposited 1 ETH, so it is paid once the pool passes 2 ETH'
  for: [evidence-2, notes]
- id: pool
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: balance()(uint256)
  is: 100000000000000000
  says: 'the pool counter is 0.1 ETH'
  for: [evidence-2, whose, notes]
- id: fees-now
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: collectedFees()(uint256)
  is: 1810000000000000000
  says: '1.81 ETH of fees wait for the owner'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e']
  is: 3900000000000000000
  says: 'the contract holds 3.9 ETH'
  for: [evidence-2, whose, notes]
- id: head-code
  code: '0xbc3cddc867a4e0bd357ceaebfb272620b1777070'
  is: delegation
  says: 'participant 4''s account has an EIP-7702 delegation at the block'
  for: [notes]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73bc3cddc867a4e0bd357ceaebfb272620b177707031611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000001bc16d674ec80000733ae8b3ae07cb09f4ca2b6250eec03d016017755e5af161200052611fe05173bc3cddc867a4e0bd357ceaebfb272620b17770703103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000018fae27693b40000'
  says: 'a third party''s 2 ETH entry pays participant 4 (0xbc3cddc8, with its EIP-7702 delegation) 1.8 ETH'
  for: [evidence-1, justification, what, action, notes]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73bc3cddc867a4e0bd357ceaebfb272620b177707031611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000001bc16d674ec80000733ae8b3ae07cb09f4ca2b6250eec03d016017755e5af161200052611fe05173bc3cddc867a4e0bd357ceaebfb272620b17770703103612020526040612000f3'
    '0xbc3cddc867a4e0bd357ceaebfb272620b1777070':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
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
  note: "tools/verify_card.py, another model, from --prepare: push runs at the block pay participant 4 (7702-delegated) 1.8 ETH and nothing once coded; the dispatch has only collectFees and setOwner for the owner"
  claims: "7a4b9be7a5eb36cc06d418946cbec847afff2f726f1a40b32cbd3cc9a454e958"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: enter() queues and pays the head by unchecked send; participant 4 has an EIP-7702 delegation and receives 1.8 ETH on a third party's entry, while with code that needs more than 2,300 gas the call still succeeds and nothing reaches it; balance 3.9 ETH, pool 0.1 ETH, fees 1.81 ETH. The only change is the header copies 1 -> 2 with family 0xbfe1b9a6 and the matching Reviewer-notes line and History entry."
  claims: "8f0435d3871ad95fbab716b0f33d863c70c121b3fd7638793a3c77fb0aaad86b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "084dd5ec455ee3f6f814d3635d3b62766fbd4c0132c28b26493dec3601621ceb"
related:
- contract-fd2487cc-stipend-locked-payout
---

## What happens

Doubler is a 2016 queue: each entry of 1 ETH or more lines its sender up for 1.8 times its deposit, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code) holds 3.9 ETH; participant 4 is next and deposited 1 ETH, so about 1.9 ETH of new entries must come first.

## Reviewer notes

### Mechanism

enter() (also the fallback) queues the sender with its deposit, and once the pool counter exceeds twice the head's deposit sends the head 1.8 times that deposit: a CALL at offset 0x3a6 that forwards only the 2,300-gas stipend, whose result is popped. The pool counter is lowered and payoutIdx advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: payoutIdx 4, pool counter 0.1 ETH, 1.81 ETH of fees for the owner, balance 3.9 ETH; the other 1.99 ETH is in no counter, so the balance is mixed. Participant 4 (0xbc3cddc8) deposited 1 ETH and already has an EIP-7702 delegation; a third party's entry pays it 1.8 ETH as it is, and nothing once its account has code that writes storage.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Source: none on Sourcify or Routescan; the offsets are of the runtime code, read from its disassembly.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays participant 4 as its account is now, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees and setOwner are the only owner functions.

- Copies (#4478): 2 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40: it runs the code of contract-fd2487cc.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-22: copies 1 -> 2, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; at 26,699,774, 1 has an EIP-7702 delegation: 0xbc3cddc867a4e0bd357ceaebfb272620b1777070.
