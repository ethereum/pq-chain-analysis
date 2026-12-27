---
id: contract-9a44a445-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'withdraw, the only payout, refuses an account with code; 1 player with ETH owed already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83#code
  proxy_of:
  copies: 3
  family: "0x9427e652710068d579284c6e933c9f8d202cfa5690bb1b8ea4282c5e46185b46"
  upgradeable: "no"
  admin: "0x45e030331bb83b92c067374b4df5e10503b86cf9"
value:
  usd: 31
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x63066434000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000023ce91d9c641ba0000000000000000000000000000000000000000000000000000000000000000'
  says: 0xc9051ec3 is owed 0.0100788 ETH
  for:
  - notes
- id: plain
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x3ccfd60b'
  from: '0xc9051ec3746166fd72cb2a64d99f324a4fb00f9d'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x3ccfd60b'
  from: '0xc9051ec3746166fd72cb2a64d99f324a4fb00f9d'
  override:
    '0xc9051ec3746166fd72cb2a64d99f324a4fb00f9d':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x45e030331bb83b92c067374b4df5e10503b86cf9'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000008706a0ed17f0000000000000000000000000000000000000000000000000000733f6b2ecd2d0000000000000000000000000000000000000000000000000000000000000000'
  says: 0x45e03033 is owed 0.000135995 ETH
  for:
  - notes
  - evidence-2
- id: refused
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x3ccfd60b'
  from: '0x45e030331bb83b92c067374b4df5e10503b86cf9'
  reverts_with: sorry humans only
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  data: '0x3ccfd60b'
  from: '0x45e030331bb83b92c067374b4df5e10503b86cf9'
  override:
    '0x45e030331bb83b92c067374b4df5e10503b86cf9':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  is: 20661970691087676
  says: the contract holds 0.020662 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: head-code
  code: '0x45e030331bb83b92c067374b4df5e10503b86cf9'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller; 1 player with code is refused and a delegation can clear; no other payout reaches the balance."
  claims: "670c025baf378bc2e5e9390d04c5969af1f082c5bfde5af3705cf1c92a2eaf72"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "09c9db2a1625b0c2c71c1771b5ef1bd451f8c0c662ff48a0d5585c5dd5dac5ce"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 1 player with ETH owed already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0x9a44a4451c7e7f3af84ad9158f09ee2da1cc6c83#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x45e030331bb83b92c067374b4df5e10503b86cf9) that is owed 0.000135995 ETH already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it.

At the block, 8 players are owed 0.0198926 ETH in all; 1 of them has code, an EIP-7702 delegation. The contract holds 0.020662 ETH; the rest is the pot and the operator's share. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xc9051ec3, which has no code, can take its ETH out, and is refused once it has one byte of code. 0x45e03033 is refused as it is.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 8 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x45e030331bb83b92c067374b4df5e10503b86cf9.
