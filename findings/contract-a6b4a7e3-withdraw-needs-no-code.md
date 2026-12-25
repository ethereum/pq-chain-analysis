---
id: contract-a6b4a7e3-withdraw-needs-no-code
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
  address: "0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18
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
  selector: '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xae05a9fe is owed 0.01 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
  data: '0x3ccfd60b'
  from: '0xae05a9fe09d12395e60499df28088c5729f709af'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
  data: '0x3ccfd60b'
  from: '0xae05a9fe09d12395e60499df28088c5729f709af'
  override:
    '0xae05a9fe09d12395e60499df28088c5729f709af':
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
  - '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
  is: 11813265063635306
  says: the contract holds 0.0118133 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3'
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
  claims: "9c20a563c14867cd5fbe931543f4d06f46eff2e67c7a0965315df532fe7fd069"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xa6b4a7e35bf6ca75554b669588c6032cb0a10ed3#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xae05a9fe09d12395e60499df28088c5729f709af) that is owed 0.01 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it.

At the block, 3 players are owed 0.0104109 ETH in all; none of them has code. The contract holds 0.0118133 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xae05a9fe, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
