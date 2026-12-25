---
id: contract-446d1696-stipend-locked-payout
format: 2
title: 'GreedPit pays queued players only by sends a later player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A later jump pays the queue by unchecked send; a coded player is passed over, and only an owner sweep moves the rest.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x446d1696a5527018453cda3d67aa4c2cd189b9f6"
  name: GreedPit
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x446d1696a5527018453cda3d67aa4c2cd189b9f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 34270
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued player''s account free of code that can''t take 2,300 gas until it is paid; the owner''s sweep does not repay it.'
evidence_level: bytecode
checks:
- id: send-seq
  bytecode: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  has: '82818181858883f1'
  says: 'the code pays with the send CALL sequence (DUP3 DUP2 DUP2 DUP2 DUP6 DUP9 DUP4 CALL)'
  for: [what, evidence-1, justification, action]
- id: owner
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0x0'
  is: '0x00000000000000000000000061964af73638eb7a8b7d1c6fb2e2a067b7de63e7'
  says: 'the owner is 0x61964af7'
  for: [notes]
- id: pool
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000d0d40601195a3b75'
  says: 'the pool for queued payouts is 15.03 ETH'
  for: [evidence-2, whose, notes]
- id: order
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000027'
  says: 'payoutOrder is 39'
  for: [evidence-2, notes]
- id: entries
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0xe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000069'
  says: '105 entries have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c499'
  is: '0x00000000000000000000000053337dbed2981c8c9c2d73c865317951c4b1f4c6'
  says: 'entry 39, next in line, is 0x53337dbe'
  for: [evidence-2, notes]
- id: head-payout
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c49b'
  is: '0x0000000000000000000000000000000000000000000000026c564d2b53f60000'
  says: 'entry 39 is owed 44.7 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x53337dbed2981c8c9c2d73c865317951c4b1f4c6'
  is: empty
  says: 'that player''s account has no code at the block'
  for: [notes]
- id: last
  storage: '0x446d1696a5527018453cda3d67aa4c2cd189b9f6'
  slot: '0xb'
  is: '0x000000000000000000000000000000000000000000000000000000005766af42'
  says: 'the last deposit was at Unix time 1466347330, June 2016'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x446d1696a5527018453cda3d67aa4c2cd189b9f6']
  is: 22856080709179719525
  says: 'the contract holds 22.856080709179719525 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: jumpIn pays queued players by send in a later player's transaction; no player exit; owner sweep does not repay; head 0x53337dbe no code; 22.86 ETH held."
  claims: "45e55c94efd96ff45e944f753d3ebf48484e5e789cdae92da8ab78afb303e521"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "acbdd1da986baba6f2f854f78f35aa011b9be64d805483d5d47d1b7a609816d9"
related: []
---

## What happens

GreedPit is a 2016 queue game: each jump of 0.1 ETH or more lines its sender up for a multiple back, and later jumps pay the queue in order with send. A player whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x446d1696a5527018453cda3d67aa4c2cd189b9f6#code) queues each player and pays earlier ones with an unchecked send in a later player's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x446d1696a5527018453cda3d67aa4c2cd189b9f6#code) holds 22.86 ETH; its pool is 15.03 ETH and entry 39, next in line, is owed 44.7 ETH.

## Reviewer notes

### Mechanism

Etherscan's verified source: the fallback calls init and jumpIn (lines 49-190), which queues msg.sender with a payout (lines 107-110), adds the jump less the fee to balance, then while balance exceeds the head's payout sends it (line 170) without checking the result, reduces balance and advances payoutOrder (lines 175-179). A send to an account whose code needs more than 2,300 gas fails, the jumper's transaction succeeds, and the player is passed over for good. The owner's recycle (lines 344-355), after 10 weeks without deposits, sends the pool to entries[0] and selfdestructs to the owner; nothing repays a skipped player. At the block: pool 15.03 ETH, payoutOrder 39 of 105 entries, entry 39 (0x53337dbe, no code) owed 44.7 ETH, last deposit June 2016.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the player's own path: there is no withdraw; it can only jump again.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 48 accounts are owed or hold value; no refused account is established at 26,699,774.
