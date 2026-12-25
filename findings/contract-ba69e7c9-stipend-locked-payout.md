---
id: contract-ba69e7c9-stipend-locked-payout
format: 2
title: 'SmartRevshare pays daily returns only by sends a new investor triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A new investment pays others'' daily share by unchecked send; a coded investor''s share is dropped for good.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xba69e7c96e9541863f009e713caf26d4ad2241a0"
  name: SmartRevshare
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba69e7c96e9541863f009e713caf26d4ad2241a0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 46403
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an investor''s account free of code that can''t take 2,300 gas while it is owed payouts; the manager can''t return them.'
evidence_level: bytecode
checks:
- id: invest
  selector: '0xba69e7c96e9541863f009e713caf26d4ad2241a0'
  fn: invest()
  says: 'the code has invest(), the entry that queues an investor and pays due shares'
  for: [what, evidence-1, justification, action]
- id: send-seq
  bytecode: '0xba69e7c96e9541863f009e713caf26d4ad2241a0'
  has: '82818181858883f1'
  says: 'the code pays with the send CALL sequence (DUP3 DUP2 DUP2 DUP2 DUP6 DUP9 DUP4 CALL)'
  for: [what, evidence-1, justification, action]
- id: pool
  call: '0xba69e7c96e9541863f009e713caf26d4ad2241a0'
  fn: balance()(uint256)
  is: 30947900000000000000
  says: '30.9479 ETH is set aside for investor payouts'
  for: [evidence-2, whose, notes]
- id: first
  call: '0xba69e7c96e9541863f009e713caf26d4ad2241a0'
  fn: investors(uint256)(address,uint256,uint256,uint8)
  args: [0]
  is: ['0x5c119783b3e8b2802fb154257830a95f0efd5c26', 3000000000000000000, 16932, 111]
  says: 'investor 0 put in 3 ETH, was last paid on day 16,932 and has 111 paying days left'
  for: [evidence-2, notes]
- id: first-code
  code: '0x5c119783b3e8b2802fb154257830a95f0efd5c26'
  is: empty
  says: 'that investor''s account has no code at the block'
  for: [notes]
- id: manager
  call: '0xba69e7c96e9541863f009e713caf26d4ad2241a0'
  fn: currentManager()(address)
  is: '0xfcb8d083e3a5986c2eeea6edec7def8b7a4cbbae'
  says: 'the manager, who takes 1% of each investment'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xba69e7c96e9541863f009e713caf26d4ad2241a0']
  is: 30947900000000000002
  says: 'the contract holds 30.947900000000000002 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: invest() queues the sender and pays due investors by unchecked send in the new investor's transaction; no withdraw; investor 0 0x5c119783 no code; 30.95 ETH held."
  claims: "c88b873676041744a35ccdeb86d1def26e64a4485759e77c845daaca3a49378d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "6ae871c8d128f03b7dec4695856c4a1ce89bf05dcb0abbac301443368e571073"
related: []
---

## What happens

SmartRevshare is a 2016 scheme that pays each investor 1% of its stake a day. The payouts run only inside a new investment, which sends every investor due that day its share with send. An investor whose account has code that can't take the 2,300-gas stipend loses that day's share, which stays here.

## Evidence

- [The fallback](https://etherscan.io/address/0xba69e7c96e9541863f009e713caf26d4ad2241a0#code) records each investor and then pays every investor due that day with an unchecked send, in the new investor's transaction.
- [The contract](https://etherscan.io/address/0xba69e7c96e9541863f009e713caf26d4ad2241a0#code) holds 30.95 ETH, all of it counted as set aside for payouts; investor 0 still has 111 paying days left.

## Reviewer notes

### Mechanism

Etherscan's verified source: the fallback (lines 65-71) needs 0.1 ETH, then invest (lines 73-91) stores msg.sender as an investor and payout (lines 93-131) walks the investors from payoutIdx: for each not yet paid today it sends 1% of its stake (line 118) without checking the result, then records the day, reduces its paying days and the balance counter (lines 120-125). A send to an account whose code needs more than 2,300 gas fails, the new investor's transaction succeeds, and that day's share stays in the contract, already subtracted from the counter. The investor can only trigger its own payout by investing again. There is no withdraw; the manager's found() only adds money. At the block the counter equals the balance, 30.9479 ETH, and investor 0 (0x5c119783, no code) has 111 paying days left of a 3 ETH stake.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: an owner rescue: the manager has only setOfficialWebsite and found.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
