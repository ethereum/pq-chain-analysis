---
id: contract-c7bd7f74-withdraw-needs-no-code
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
- id: owner-slot
  storage: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  slot: '0x0'
  is: '0x000000000000000000000000d92ea602dd090e0e6949dd7078b8a737de24874c'
  says: storage slot 0 is the owner, not a player
  for:
  - notes
- id: playerbook-slot
  storage: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  slot: '0x2'
  is: '0x0000000000000000000000007f1b8346f64bf797a2c0668aa0aa09a331cd7c7a'
  says: storage slot 2 is the player book
  for:
  - notes
- id: fee-address
  bytecode: '0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150'
  has: '25c0801280a5d7e4427a1b54113aaf6487dce76e'
  says: the runtime code carries the fixed fee address
  for:
  - notes
- id: head-code
  code: '0xe567968d6757ae00403606cec41f4aeb12cd8b95'
  is: empty
  at: 26691755
  says: at the head that account has cleared its delegation and has no code
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is the only payout and refuses a caller with code; the coded player's own call reverts, and a full player-id scan found 75 balances."
  claims: "edf3357ae4d5ffeed5f33d7871403e0c6a0d4540e1c28294972487955a6a9499"
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is the only payout and refuses a caller with code; the coded player's own call reverts, and a full player-id scan found 75 balances."
  claims: "d58ba3f0b961a4b08bfd77ade86caa422a6fdddd947d20fd6a6bc0ce186a1da5"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as empty at the head."
  claims: "0a510e1df0b2d199843c2e800a2d872b80fb421d39d3a81ec3f63f0497598a23"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 1 player with ETH owed already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0xc7bd7f749cc212360ab06c5c0e18caf1af9ee150#code) refuses a caller that has code: the call reverts with "sorry humans only".
- [A player](https://etherscan.io/address/0xe567968d6757ae00403606cec41f4aeb12cd8b95) owed 0.000308588 ETH already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. The decompiled code shows no other function that pays a player.

At the block, 75 players are owed 1.33260 ETH in all; 1 of them has code, an EIP-7702 delegation. The game holds 2.30097 ETH; the rest is the pot and the operator's share. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), 0xe567968d has cleared its delegation (at block 26,665,049) and has no code; the exit no longer refuses it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0xd92ea602, which has no code, can withdraw, and is refused once it has one byte of code. 0xe567968d is refused as it is.
- Full history (Xatu): every account that ever sent the game a transaction was listed. PlayerBook's 90 ids were read at the block with their vaults and code: 75 players have a balance, 1 with code. 68 of the 75 addresses are in that transaction history; the other 7 are registered through the player book.
- Decompilation and a call to every external function from a funded player: only withdraw pays the caller; the other value sends go to the fixed 0x25c0801280a5d7e4427a1b54113aaf6487dce76e address and to the player book.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4690: confirmed; a scan of every player id added the affiliate vaults and the seven players the history-only count missed.
- 2026-12-23: #4773: code read at the head (block 26,691,755): 0xe567968d has cleared its delegation and has no code.
- 2026-12-24: #5097: at 26,690,000, 75 accounts; none has code at 26,699,774.
