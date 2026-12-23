---
id: contract-667e3e93-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'withdraw, the only payout to a player, refuses an account with code; 1 player with ETH owed already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x667e3e933ed540613538e5931b6897a07c118d01"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x667e3e933ed540613538e5931b6897a07c118d01#code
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
  selector: '0x667e3e933ed540613538e5931b6897a07c118d01'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0xee0b5d8b0000000000000000000000004c8c7755d9e24dea037ed97109e2f13eced9ec33'
  from: '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33'
  is: '0x0000000000000000000000000000000000000000000000008aeaa897031b39bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110d0c7c2521c'
  says: 0x4c8c7755 is owed 0.000299964 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0x3ccfd60b'
  from: '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0x3ccfd60b'
  from: '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33'
  override:
    '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33':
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
  says: the account 0x06ef4eed has an EIP-7702 delegation
  for:
  - what
  - justification
  - notes
- id: coded-owed
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0xee0b5d8b00000000000000000000000006ef4eed036d21e97c6694755ed267e891d1446a'
  from: '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33'
  is: '0x000000000000000000000000000000000000000000000010a2e74a1c7227c5bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008c0905765e87e3'
  says: 0x06ef4eed, which has code, is owed 0.03941641580488496 ETH
  for:
  - what
  - justification
  - notes
- id: coded-refused
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0x3ccfd60b'
  from: '0x06ef4eed036d21e97c6694755ed267e891d1446a'
  reverts_with: sorry humans only
  says: withdraw from the coded account 0x06ef4eed reverts with sorry humans only
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: coded-none-code
  code: '0x43d475d7d57047f7ae9e55734df854540d467728'
  is: delegation
  says: the second account with code, 0x43d475d7, has an EIP-7702 delegation
  for:
  - what
  - notes
- id: coded-none
  call: '0x667e3e933ed540613538e5931b6897a07c118d01'
  data: '0xee0b5d8b00000000000000000000000043d475d7d57047f7ae9e55734df854540d467728'
  from: '0x4c8c7755d9e24dea037ed97109e2f13eced9ec33'
  is: '0x00000000000000000000000000000000000000000000000113849aa7525f161200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x43d475d7, which has code, is owed no ETH
  for:
  - what
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x667e3e933ed540613538e5931b6897a07c118d01'
  is: 300000000000000
  says: the contract holds 0.0003 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x667e3e933ed540613538e5931b6897a07c118d01'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: head-code
  code: '0x06ef4eed036d21e97c6694755ed267e891d1446a'
  is: delegation
  at: 26691755
  says: at the head the account owed ETH still has an EIP-7702 delegation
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses an account with code, pays an uncoded player, the coded player is owed and refused, a second coded account is owed none, 3,454 of 4,161 senders owed 158.5402 ETH, 91 payable."
  claims: "931bc9ae9110e842997741e1534fe116d9c42f0c4f7f9010e8ede779d0dbd08c"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "8bef7e53307427f7a2c215a86438cfe3fb613e83523a6a34f746b9b924d55011"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses an account that has code. A player whose account moves to code can no longer get its ETH out. 1 player with ETH owed already has code; a second account with code is owed none.

## Evidence

- [withdraw](https://etherscan.io/address/0x667e3e933ed540613538e5931b6897a07c118d01#code) refuses an account that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x4c8c7755d9e24dea037ed97109e2f13eced9ec33) that is owed 0.000299964 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the caller's earned ETH, the third word (index 2) of the player record getPlayerInfoByAddress returns. The code's other functions buy keys, register names, run the game or read state; withdraw is the only one that transfers ETH to the caller.

At the block, 3,454 of the 4,161 accounts that sent the contract a successful transaction are owed ETH, 158.540249858510382254 ETH in all; 1 of them has code, an EIP-7702 delegation (0x06ef4eed036d21e97c6694755ed267e891d1446a, owed 0.03941641580488496 ETH), and a second account with code (0x43d475d7d57047f7ae9e55734df854540d467728) is owed none. The contract holds 0.0003 ETH, less than it owes, so only 91 players owed no more than that could be paid from what it holds. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), 0x06ef4eed, the one owed ETH, still has an EIP-7702 delegation (0xef0100), clearable with its key; 0x43d475d7, owed none, also still has a delegation; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0x4c8c7755, which has no code, can take its ETH out, and is refused once it has one byte of code; 0x06ef4eed, which has code, is refused by withdraw.
- Read from the runtime code: withdraw is the only function that transfers ETH to the caller; the other ETH transfers do not go to the caller.
- Every account that sent the contract a successful transaction was listed, and the ETH the game's own view says it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4717: player totals and payable count corrected from the contract's state at block 26660000.
- 2026-12-23: #4773: code read at the head (block 26,691,755): both accounts with code are EIP-7702 delegations.
