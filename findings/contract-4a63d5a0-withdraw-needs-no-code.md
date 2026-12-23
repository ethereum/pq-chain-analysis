---
id: contract-4a63d5a0-withdraw-needs-no-code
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
  address: "0x4a63d5a02399aac27e50b990c1cebda4755ff4ec"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4a63d5a02399aac27e50b990c1cebda4755ff4ec#code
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
  selector: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0xee0b5d8b0000000000000000000000000d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c'
  from: '0x0d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c'
  is: '0x0000000000000000000000000000000000000000000000038e9b56ba3b9084e200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000797121286df3'
  says: 0x0d63fb6f is owed 0.000133526794563059 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0x3ccfd60b'
  from: '0x0d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0x3ccfd60b'
  from: '0x0d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c'
  override:
    '0x0d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded-holder-code
  code: '0xdcef2f177efb6f3b7fc434b8b3fc63b960b8b64d'
  is: delegation
  bytes: 23
  target: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  says: one player owed ETH has a 23-byte EIP-7702 delegation
  for:
  - notes
  - evidence-3
- id: coded-holder-owed
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0xee0b5d8b000000000000000000000000dcef2f177efb6f3b7fc434b8b3fc63b960b8b64d'
  is: '0x0000000000000000000000000000000000000000000000007dc70dbd1d6bda000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005fba6a51bea0da'
  says: 0xdcef2f17 is owed 0.026945088588259546 ETH
  for:
  - notes
  - evidence-3
- id: coded-holder-refused
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0x3ccfd60b'
  from: '0xdcef2f177efb6f3b7fc434b8b3fc63b960b8b64d'
  reverts_with: sorry humans only
  says: the player with a delegation is refused while it is set
  for:
  - notes
  - evidence-3
- id: payout-tx
  tx: '0xb2fe7b699b76615e636c4ba741c4567718bd2bf82f0a3170919e613f72b36ac7'
  to: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  ok: true
  says: a withdraw transaction succeeded at block 26516286
  for:
  - notes
- id: payout-view
  call: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  data: '0xee0b5d8b00000000000000000000000006ef4eed036d21e97c6694755ed267e891d1446a'
  at: 26516285
  is: '0x00000000000000000000000000000000000000000000000280b806f2774f7d1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000095e2a5ddf475'
  says: before that withdraw the game recorded 0.000164800677934197 ETH owed to its sender
  for:
  - notes
- id: payout-log
  logs: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  topic: '0xda9a10d7b992511ddadbfc7ff712c1424ce2058bbcdac8c9876d6f8de590d43f'
  from: 26516286
  to: 26516286
  count: 1
  has: '0x95e2a5ddf475'
  says: the withdraw event records the same amount
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  is: 135199322065803
  says: the contract holds 0.000135199322065803 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x4a63d5a02399aac27e50b990c1cebda4755ff4ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: head-code
  code: '0xdcef2f177efb6f3b7fc434b8b3fc63b960b8b64d'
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
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses an account with code, pays an uncoded player, the coded player is owed and refused, payout matches a historical withdraw, 8,011 accounts owed 399.1627 ETH, 16 payable."
  claims: "779fb1916bff79197b147645b752bffc8dca27b5ff2bf6b1d6dc1dcfa2ff7f1d"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "28345fdaddf3c0e6661a46f221c4bf07f95466474ece8c80b7a0ff110a420842"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x4a63d5a02399aac27e50b990c1cebda4755ff4ec#code) refuses a caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x0d63fb6feb5c0a5bcaf1f6055d022231f6d93c7c) that is owed 0.000133526794563059 ETH can take ETH out today, but not once its account has code.
- [One player with code](https://etherscan.io/address/0xdcef2f177efb6f3b7fc434b8b3fc63b960b8b64d) is owed 0.026945088588259546 ETH and is refused with the same message.

## Reviewer notes

### Mechanism

withdraw checks the game's activated flag, refuses a caller with code ("sorry humans only"), requires tx.origin == msg.sender, and pays the caller's recorded balance. By their public signatures, the code's other functions buy or reload keys, register names, run the game or read it; the operator batch only credits balances and the admin functions pay only the owner, so no other function reaches the same balance.

At the block, 8,011 accounts are owed 399.1627 ETH in all: 880 of them (56.1412 ETH) called the contract and 7,131 (343.0215 ETH) were credited by the operator's batch transactions. One of the 8,011 has code: 0xdcef2f17..., a 23-byte EIP-7702 delegation, owed 0.026945088588259546 ETH; it cannot withdraw while the delegation is set. The contract holds 0.000135199322065803 ETH, less than it owes. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the one refused account, 0xdcef2f17, still has an EIP-7702 delegation (0xef0100), clearable with its key; the other 6 accounts with code are owed nothing.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- At the block, 0x0d63fb6f (no code) can withdraw, and is refused with one byte of code; 0xdcef2f17 (23-byte EIP-7702 delegation) is refused with "sorry humans only".
- All 1,526 callers were listed, plus 7,252 accounts named by the operator's 881 batch transactions (8,812 in all; 34 other ETH recipients had zero). View 0xee0b5d8b and code were read for every one: 8,011 have a positive balance, 801 zero; 7 of the 8,812 have code: 0xdcef2f17 with a positive balance, 2 former callers with delegations and 4 helper contracts with zero owed.
- The view's third word is the payout: a historical withdraw (0xb2fe7b69...) paid exactly the third word at block 26516285 (0.000164800677934197 ETH), and the LogWithdraw event records it.
- The contract holds 0.000135199322065803 ETH; 270 accounts are each owed at most that (0.026952699774552207 ETH together); the 16 smallest sum 0.000133428483525961 ETH and the 17th needs 0.000021847802691301 ETH, so at most 16 can be paid.
- No other function reaches a player's balance: the buy/reload function pays the game's own contracts, the operator batch only credits balances, and the admin functions require the owner and pay only the owner.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: checked at block 26,660,000: all 1,526 callers and 7,252 batch-credited accounts read, the payout formula matched to a historical withdraw, and the counts and totals corrected.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused account is an EIP-7702 delegation; the 6 others hold nothing.
