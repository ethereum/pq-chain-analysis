---
id: contract-d3f158a2-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd3f158a2b62a62c2059910c00e17f07ca0949e5a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd3f158a2b62a62c2059910c00e17f07ca0949e5a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000007'
  is: '0x000000000000000000000000000000000000000000000000000933975df7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x6ae3901d is owed 0.00259 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  data: '0x3ccfd60b'
  from: '0x6ae3901dfb7bf8dc4480e33f51208260343a221c'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  data: '0x3ccfd60b'
  from: '0x6ae3901dfb7bf8dc4480e33f51208260343a221c'
  override:
    '0x6ae3901dfb7bf8dc4480e33f51208260343a221c':
      code: '0x00'
  reverts_with: non smart contract address only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  is: 2590000000000000
  says: the contract holds 0.00259 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xd3f158a2b62a62c2059910c00e17f07ca0949e5a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller and pays an uncoded player; no other function reaches the player balance."
  claims: "22ea77b9dd49ec2e14c73ca2951db613127e39e5487cac5800914daacc5d3f97"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xd3f158a2b62a62c2059910c00e17f07ca0949e5a#code) refuses any caller that has code, with "non smart contract address only".
- [The only player](https://etherscan.io/address/0x6ae3901dfb7bf8dc4480e33f51208260343a221c) that is owed 0.00259 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it.

At the block, 1 player is owed 0.00259 ETH; it has no code. The contract holds 0.00259 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0x6ae3901d, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
