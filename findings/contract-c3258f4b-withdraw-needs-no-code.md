---
id: contract-c3258f4b-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'withdraw, the only payout, refuses an account with code; 3 players with ETH owed already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc3258f4b7ec932d04f0e7704e53348153b94059e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc3258f4b7ec932d04f0e7704e53348153b94059e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 16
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
  selector: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000342'
  is: '0x0000000000000000000000000000000000000000000000000005cf8bf2a2eb3800000000000000000000000000000000000000000000000000142f48dcf9b6d80000000000000000000000000000000000000000000000000000000000000000'
  says: 0xf8097d12 is owed 0.00731706 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x3ccfd60b'
  from: '0xf8097d120f51ea349956f43eb47cfe074a33f584'
  is: 0x
  says: an account without code can take that out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x3ccfd60b'
  from: '0xf8097d120f51ea349956f43eb47cfe074a33f584'
  override:
    '0xf8097d120f51ea349956f43eb47cfe074a33f584':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded-79-code
  code: '0xbf6554783aed99b39a27e60fc456a983dbeaac8b'
  is: delegation
  says: 0xbf655478 has an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: coded-79-vaults
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x63066434000000000000000000000000000000000000000000000000000000000000004f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000023c9a274f5ff9'
  says: 0xbf655478 is owed 0.000629583 ETH
  for:
  - evidence-3
  - notes
- id: coded-79-refused
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x3ccfd60b'
  from: '0xbf6554783aed99b39a27e60fc456a983dbeaac8b'
  reverts_with: sorry humans only
  says: that account's own call is refused today
  for:
  - what
  - evidence-3
  - justification
  - action
- id: coded-748-code
  code: '0xd7ed25d0b2e71feaaff72c894c463bb6a1739c01'
  is: delegation
  says: 0xd7ed25d0 has an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: coded-748-vaults
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x6306643400000000000000000000000000000000000000000000000000000000000002ec'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014d61d6e50561320000000000000000000000000000000000000000000000000000000000000000'
  says: 0xd7ed25d0 is owed 0.0938387 ETH
  for:
  - evidence-3
  - notes
- id: coded-748-refused
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x3ccfd60b'
  from: '0xd7ed25d0b2e71feaaff72c894c463bb6a1739c01'
  reverts_with: sorry humans only
  says: that account's own call is refused today
  for:
  - what
  - evidence-3
  - justification
  - action
- id: coded-760-code
  code: '0x0d79e598d81b19f2fe62a2f25eee2519819858a0'
  is: delegation
  says: 0x0d79e598 has an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: coded-760-vaults
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x6306643400000000000000000000000000000000000000000000000000000000000002f8'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001699240cff062270000000000000000000000000000000000000000000000000000000000000000'
  says: 0x0d79e598 is owed 0.101773 ETH
  for:
  - evidence-3
  - notes
- id: coded-760-refused
  call: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  data: '0x3ccfd60b'
  from: '0x0d79e598d81b19f2fe62a2f25eee2519819858a0'
  reverts_with: sorry humans only
  says: that account's own call is refused today
  for:
  - what
  - evidence-3
  - justification
  - action
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  is: 10513756106683866
  says: the game holds 0.0105138 ETH
  for:
  - whose
  - notes
- id: fixed-0
  storage: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  slot: '0x0'
  is: '0x000000000000000000000000b1f5e2c2871f62c12e56dba8e10acb76f98323af'
  says: storage slot 0 is a fixed address, not a player
  for:
  - notes
- id: fixed-1
  storage: '0xc3258f4b7ec932d04f0e7704e53348153b94059e'
  slot: '0x1'
  is: '0x0000000000000000000000000761cb96860407df9d3d96f0d19c849d99d9bacc'
  says: storage slot 1 is a fixed address, not a player
  for:
  - notes
- id: head-code
  code: '0xbf6554783aed99b39a27e60fc456a983dbeaac8b'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw is the only payout and refuses a caller with code; three coded players' own calls revert, and a full player-id scan found 119 balances."
  claims: "5d3d005d642cbbed72a457f71636cdbef8a8ffeb8ba70391ec3af111b3142a6d"
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is the only payout and refuses a caller with code; three coded players' own calls revert, and a full player-id scan found 119 balances."
  claims: "f93e6a3b6f73099267c12c269a5ed9b74a47bdb107d251c7d2bfee1a61a2c46b"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "eb3c66850ae7f70bc7b41cc3312071205394489e5954ff6b04f210737a17352c"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 3 players with ETH owed already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0xc3258f4b7ec932d04f0e7704e53348153b94059e#code) refuses a caller that has code: the call reverts with "sorry humans only".
- [A player](https://etherscan.io/address/0xf8097d120f51ea349956f43eb47cfe074a33f584) owed 0.00731706 ETH can withdraw it today, but not once its account has code.
- Three players with a balance already have code: [0xbf65](https://etherscan.io/address/0xbf6554783aed99b39a27e60fc456a983dbeaac8b), 0xd7ed and 0x0d79. Each one's withdraw is refused today.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. The decompiled code shows no other function that pays a player.

At the block, 119 players are owed 5.1028 ETH in all; 3 of them have code, EIP-7702 delegations. The game holds 0.0105138 ETH, less than it owes; 58 of the 116 players without code are owed no more than the game holds. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0xf8097d12, which has no code, can withdraw, and is refused once it has one byte of code. The three coded players' own calls are refused.
- Full history (Xatu): every account that ever sent the game a transaction was listed. PlayerBook's 841 ids were read at the block with their vaults and code: 119 players have a balance, 3 of them with code. 118 of the 119 addresses are in that transaction history; the other is registered through the player book.
- Decompilation and a call to every external function from a funded player: only withdraw pays the caller; the other value sends go to the fixed addresses in slots 0 and 1 and to the player book.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4690: confirmed; a scan of every player id found a third coded player with a balance and the affiliate vaults the history-only count missed.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 119 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0xbf6554783aed99b39a27e60fc456a983dbeaac8b, 0xd7ed25d0b2e71feaaff72c894c463bb6a1739c01, 0x0d79e598d81b19f2fe62a2f25eee2519819858a0.
