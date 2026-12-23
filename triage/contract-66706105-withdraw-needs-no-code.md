---
id: contract-66706105-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: candidate
severity: INFORMATIONAL
justification: 'withdraw, the only payout, refuses an account with code; 1 player with ETH owed already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x667061051d70b8b4077adbb107d1d98d05a33a4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x667061051d70b8b4077adbb107d1d98d05a33a4a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  selector: '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
  data: '0xee0b5d8b0000000000000000000000006cb300efad186895c725c13986b8bcb9df3399c1'
  from: '0x6cb300efad186895c725c13986b8bcb9df3399c1'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eba9281f5f9e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009280932335636d5'
  says: 0x6cb300ef is owed 0.000259112 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
  data: '0x3ccfd60b'
  from: '0x6cb300efad186895c725c13986b8bcb9df3399c1'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
  data: '0x3ccfd60b'
  from: '0x6cb300efad186895c725c13986b8bcb9df3399c1'
  override:
    '0x6cb300efad186895c725c13986b8bcb9df3399c1':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: their-code
  code: '0x06ef4eed036d21e97c6694755ed267e891d1446a'
  is: delegation
  says: one account that is owed ETH already has an EIP-7702 delegation
  for:
  - what
  - justification
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
  is: 300000000000000
  says: the contract holds 0.0003 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x667061051d70b8b4077adbb107d1d98d05a33a4a'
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
reviews: []
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 1 player with ETH owed already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0x667061051d70b8b4077adbb107d1d98d05a33a4a#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x6cb300efad186895c725c13986b8bcb9df3399c1) that is owed 0.000259112 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it.

At the block, 5,747 players are owed 8,420.94 ETH in all; 1 of them has code, an EIP-7702 delegation. The contract holds 0.0003 ETH, less than it owes, so only 16 players owed no more than that can be paid. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0x6cb300ef, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and the ETH the game's own view says it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
