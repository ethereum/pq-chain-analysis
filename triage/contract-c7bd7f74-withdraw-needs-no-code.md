---
id: contract-c7bd7f74-withdraw-needs-no-code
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
  address: "0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd92ea602dd090e0e6949dd7078b8a737de24874c"
value:
  usd: 3450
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
  selector: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000023'
  is: '0x00000000000000000000000000000000000000000000000003a4e1a6fc94f1820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001580000000000000000000000000000000000000000000000000000000000000000'
  says: 0xd92ea602 is owed 0.262583 ETH
  for:
  - notes
- id: plain
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x3ccfd60b'
  from: '0xd92ea602dd090e0e6949dd7078b8a737de24874c'
  is: 0x
  says: an account without code can take that out
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x3ccfd60b'
  from: '0xd92ea602dd090e0e6949dd7078b8a737de24874c'
  override:
    '0xd92ea602dd090e0e6949dd7078b8a737de24874c':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xe567968d6757ae00403606cec41f4aeb12cd8b95'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000058'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000118a8d61a27dd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b810000000000000000000000000000000000000000000000000000bb1b3966c53d'
  says: 0xe567968d is owed 0.000308588 ETH
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x3ccfd60b'
  from: '0xe567968d6757ae00403606cec41f4aeb12cd8b95'
  reverts_with: sorry humans only
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  data: '0x3ccfd60b'
  from: '0xe567968d6757ae00403606cec41f4aeb12cd8b95'
  override:
    '0xe567968d6757ae00403606cec41f4aeb12cd8b95':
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
  - '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  is: 2300974891087918440
  says: the game holds 2.30097 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 1 player with ETH owed already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150#code) refuses any caller that has code: the call reverts with "sorry humans only".
- [A player](https://etherscan.io/address/0xe567968d6757ae00403606cec41f4aeb12cd8b95) owed 0.000308588 ETH already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. The decompiled code shows no other function that pays a player.

At the block, 68 players are owed 1.13821 ETH in all; 1 of them has code, an EIP-7702 delegation. The game holds 2.30097 ETH; the rest is the pot and the operator's share. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0xd92ea602, which has no code, can withdraw, and is refused once it has one byte of code. 0xe567968d is refused as it is.
- Every account that ever sent the game a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
