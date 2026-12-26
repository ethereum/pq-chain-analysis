---
id: contract-2f0ad9f3-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2f0ad9f30ece5580f11d47187ab5df946449bce7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2f0ad9f30ece5580f11d47187ab5df946449bce7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfd383227a4c29f0f2e759c84b5ee380259c64b2c"
value:
  usd: 11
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
  selector: '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000006'
  is: '0x0000000000000000000000000000000000000000000000000003b7d30abe07db0000000000000000000000000000000000000000000000000002e0c57b4c84e80000000000000000000000000000000000000000000000000000000000000000'
  says: 0xa630fd37 is owed 0.00185663 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
  data: '0x3ccfd60b'
  from: '0xa630fd370791c7433a67368e730a2728e274f0f8'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
  data: '0x3ccfd60b'
  from: '0xa630fd370791c7433a67368e730a2728e274f0f8'
  override:
    '0xa630fd370791c7433a67368e730a2728e274f0f8':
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
  - '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
  is: 7087156334895368
  says: the contract holds 0.00708716 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x2f0ad9f30ece5580f11d47187ab5df946449bce7'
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
  claims: "926aea85a1641530d03dfd95b79f284055e3028066578dc099ab98f0453e7585"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x2f0ad9f30ece5580f11d47187ab5df946449bce7#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xa630fd370791c7433a67368e730a2728e274f0f8) that is owed 0.00185663 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it. The code also has setPlayerBook, by its name a way to change the book that maps players to accounts; nothing obliges anyone to use it for a refused player.

At the block, 6 players are owed 0.00483255 ETH in all; none of them has code. The contract holds 0.00708716 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xa630fd37, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
