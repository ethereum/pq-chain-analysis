---
id: contract-fbc12806-stipend-locked-payout
format: 2
title: 'Pyramid pays its players only by sends the deposit that ends a round triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The deposit that ends a round pays every player by unchecked send; a coded player''s share is dropped, with no exit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da"
  name: Pyramid
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4498
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves the ETH.'
evidence_level: bytecode
checks:
- id: deployed
  code: '0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da'
  is: contract
  says: 'the contract''s code is deployed at the block'
  for: [what, evidence-1, justification, action]
- id: pool
  call: '0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da'
  fn: balance()(uint256)
  is: 3000000000000000024
  says: 'the pool counter is 3 ETH'
  for: [evidence-2, whose, notes]
- id: participants
  call: '0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da'
  fn: participants()(uint256)
  is: 31
  says: '31 players have entered this round'
  for: [evidence-2, notes]
- id: slots
  storage: '0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000024'
  says: 'the round has 36 slots'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da']
  is: 3000000000000000024
  says: 'the contract holds 3 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the deposit that fills the round pays players by unchecked send in its transaction; no owner, withdraw or selfdestruct; 3 ETH held, 31 of 36 slots filled."
  claims: "dade0d0fd7c2d37e5936e8caa603192b6209bded5e40c7befd4cad28f9cd3ad2"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "7ccedc59b70b5ffbe06a6154e721c94038f608220f741c34afa8b1c7fc6436fe"
related: []
---

## What happens

Pyramid is a 2015 game: each deposit of 1 ETH or more adds a player, and the deposit that fills a round pays earlier players with send. A player whose account has code that can't take the 2,300-gas stipend loses its share, which stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da#code) stores each depositor and, when a round fills, pays the players with unchecked sends in that depositor's transaction.
- [The contract](https://etherscan.io/address/0xfbc128067a2fe13c11bbc6cc55f29aa1f27630da#code) holds 3 ETH; 31 of 36 slots are filled, so 5 more deposits of 1 ETH or more end the round and pay the players.

## Reviewer notes

### Mechanism

Etherscan's verified source: the fallback (lines 16-43) stores each depositor of at least 1 ETH as the next player (line 23). The deposit that fills the round pays 0.5 ETH to a range of earlier players (line 29), 1 ETH to a pseudo-random player (line 32) and an equal share of the rest to every player (line 37), each with send whose result is not checked; the counter is reduced either way. A send to an account whose code needs more than 2,300 gas fails, the depositor's transaction succeeds, and that player's share stays in the contract. At the block: 31 of 36 slots filled, pool counter 3 ETH, balance 3 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the contract has no owner, withdraw or selfdestruct.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 36 accounts are owed or hold value; no refused account is established at 26,699,774.
