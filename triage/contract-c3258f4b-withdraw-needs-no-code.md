---
id: contract-c3258f4b-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: candidate
severity: INFORMATIONAL
justification: 'withdraw, the only payout, refuses an account with code; 2 players with ETH owed already have some.'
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out. 2 players with ETH owed already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0xc3258f4b7ec932d04f0e7704e53348153b94059e#code) refuses any caller that has code: the call reverts with "sorry humans only".
- [A player](https://etherscan.io/address/0xf8097d120f51ea349956f43eb47cfe074a33f584) owed 0.00731706 ETH can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. The decompiled code shows no other function that pays a player.

At the block, 77 players are owed 3.8346 ETH in all; 2 of them have code, an EIP-7702 delegation. The game holds 0.0105138 ETH, less than it owes, so only 38 players owed no more than that can be paid. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names come from public signature lists.
- Executed as read-only calls at the block: 0xf8097d12, which has no code, can withdraw, and is refused once it has one byte of code.
- Every account that ever sent the game a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
