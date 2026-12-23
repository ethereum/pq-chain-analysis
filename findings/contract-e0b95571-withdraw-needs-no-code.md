---
id: contract-e0b95571-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then the functions that pay players all refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe0b9557142fded513d610b2d678f793023fad00d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe0b9557142fded513d610b2d678f793023fad00d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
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
  selector: '0xe0b9557142fded513d610b2d678f793023fad00d'
  fn: withdrawAll(uint256)
  says: the code has withdrawAll(uint256), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344'
  is: 0x
  says: 0xdcba75f9 can take its 0.000653766762812184 ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344'
  override:
    '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: pid-94b3
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x1ee2f04cdae5214ce26baaeb77957b6d509075f569bf8d16248f065f681030b8'
  is: 5150
  says: 0x94b3fe16 has player id 5150 in the game's player mapping
  for:
  - notes
- id: view-94b3
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xadfb3a760000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000141e'
  is: '0x00000000000000000000000000000000000000000000000000d2bafbc78d1b54'
  says: the game's view returns 0.059315335656708948 ETH for player 5150
  for:
  - notes
- id: rec4-94b3
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xdeda2ae565b3f4042f56abd7b1b594b6aa28e63961ab47e7bed1545cf7e1130c'
  is: 150000000000000000
  says: field 4 of player 5150's round-1 record holds 0.15 ETH
  for:
  - notes
- id: rec7-94b3
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xdeda2ae565b3f4042f56abd7b1b594b6aa28e63961ab47e7bed1545cf7e1130f'
  is: 209184787353836886
  says: field 7 of player 5150's round-1 record holds 0.209184787353836886 ETH claimed
  for:
  - notes
- id: pay-94b3
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x94b3fe163f46d71c315b7fef5fb203449c5b4d53'
  is: 0x
  says: 0x94b3fe16 can take its 0.000130548302872062 ETH out at the block
  for:
  - notes
- id: pid-71ae
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xa8ae0c4a5d42ac85b9c54eca98228a59255323fcc28e4876f8768045ab1b9782'
  is: 4938
  says: 0x71aebb has player id 4938 in the game's player mapping
  for:
  - notes
- id: view-71ae
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xadfb3a760000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000134a'
  is: '0x00000000000000000000000000000000000000000000000000c29992ca68d5da'
  says: the game's view returns 0.05477500122201033 ETH for player 4938
  for:
  - notes
- id: rec4-71ae
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xef23214edd567389b857606105657e288956a58a0306055e21c718d0d0b7b12f'
  is: 0
  says: field 4 of player 4938's round-1 record is 0
  for:
  - notes
- id: rec7-71ae
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xef23214edd567389b857606105657e288956a58a0306055e21c718d0d0b7b132'
  is: 54383014563910186
  says: field 7 of player 4938's round-1 record holds 0.054383014563910186 ETH claimed
  for:
  - notes
- id: pay-71ae
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x71aebbb90e092a79cf71afc718b83e7b59db8e02'
  is: 0x
  says: 0x71aebb can take its 0.000391986658100144 ETH out at the block
  for:
  - notes
- id: pid-dcba
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xc748836b4ccc15af7bfb21de1dee68fc121d7647a84663bab83f19143026c8d5'
  is: 5153
  says: 0xdcba75f9 has player id 5153 in the game's player mapping
  for:
  - notes
- id: view-dcba
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xadfb3a7600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001421'
  is: '0x00000000000000000000000000000000000000000000000000ddd6cd5c7cd190'
  says: the game's view returns 0.062442147361378704 ETH for player 5153
  for:
  - notes
- id: rec4-dcba
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xb4e84fee5b1c4d88d894a252930af78c4cd2a58da4e911852fe651c04f27abd8'
  is: 0
  says: field 4 of player 5153's round-1 record is 0
  for:
  - notes
- id: rec7-dcba
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0xb4e84fee5b1c4d88d894a252930af78c4cd2a58da4e911852fe651c04f27abdb'
  is: 61788380598566520
  says: field 7 of player 5153's round-1 record holds 0.06178838059856652 ETH claimed
  for:
  - notes
- id: coded-holder-code
  code: '0x0ab08b8446d8119bb8920957b12620567e3bfa87'
  is: delegation
  bytes: 23
  target: '0x893b612461326a6deeac2dad5ff5cf03e114772f'
  says: 0x0ab08b84 has a 23-byte EIP-7702 delegation
  for:
  - notes
  - evidence-3
- id: coded-holder-pid
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x6825acfb0fb79217ec448abb2f915957cc5127df6212079a8772c5305cd0c50a'
  is: 34
  says: 0x0ab08b84 has player id 34 in the game's player mapping
  for:
  - notes
  - evidence-3
- id: coded-holder-view
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xadfb3a7600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000022'
  is: '0x00000000000000000000000000000000000000000000000000cb520d76839268'
  says: the game's view returns 0.057229638048649832 ETH for player 34
  for:
  - notes
  - evidence-3
- id: coded-holder-rec4
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x3a69d1075c65d8dee9456db5c9c1ba5bfb88106595d5cfca124df0b9402011c1'
  is: 348000000000000000
  says: field 4 of player 34's round-1 record holds 0.348 ETH
  for:
  - notes
  - evidence-3
- id: coded-holder-rec7
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x3a69d1075c65d8dee9456db5c9c1ba5bfb88106595d5cfca124df0b9402011c4'
  is: 299000000000000000
  says: field 7 of player 34's round-1 record holds 0.299 ETH claimed
  for:
  - notes
  - evidence-3
- id: coded-holder-refused
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0ab08b8446d8119bb8920957b12620567e3bfa87'
  reverts_with: sorry humans only
  says: the player with a delegation is refused by withdrawAll
  for:
  - notes
  - evidence-3
  - what
  - justification
  - action
- id: coded-holder-dt
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xb623bcf30000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0ab08b8446d8119bb8920957b12620567e3bfa87'
  override:
    '0x0ab08b8446d8119bb8920957b12620567e3bfa87':
      code: '0x'
  is: 0x
  says: withdrawDT pays the coded player nothing
  for:
  - notes
  - evidence-3
- id: blocked-example
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000eff930c43598845f93df5ff57bd2fd6c6d7'
  reverts_with: blocked player.
  says: a blocked account is refused by withdrawAll
  for:
  - notes
- id: nobet-example
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x13fccbe8631374d49218939c9c4d2b6103a3ccba'
  reverts_with: you haven't bet in this round
  says: an account that never bet in round 1 is refused
  for:
  - notes
- id: current-round
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0xa390167d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the game's current round is 2
  for:
  - notes
- id: round2-example
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000002'
  from: '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344'
  reverts_with: you haven't bet in this round
  says: 0xdcba75f9 has no bet in round 2
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0b9557142fded513d610b2d678f793023fad00d'
  is: 663652738875812
  says: the contract holds 0.000663652738875812 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: head-code
  code: '0x0ab08b8446d8119bb8920957b12620567e3bfa87'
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdrawAll refuses an account with code, pays an uncoded player, the coded player is owed and refused, the 3 payable amounts match state, held balance matches."
  claims: "bbe209491a87b119bb866b95cd911914de1f7423efa9695b1f33ee7ec0cc3f31"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "255ed13fa86ed4c4c6287665df93d8f6b52004bfc8c241c914ab82cf64c29458"
related: []
---

## What happens

This game keeps what players have earned and pays it only through withdrawAll, withdrawCommon and withdrawDT, which refuse a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdrawAll](https://etherscan.io/address/0xe0b9557142fded513d610b2d678f793023fad00d#code) refuses a caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344) that is owed 0.000653766762812184 ETH can take ETH out today, but not once its account has code.
- [One player with code](https://etherscan.io/address/0x0ab08b8446d8119bb8920957b12620567e3bfa87) is owed 0.106229638048649832 ETH by withdrawCommon and is refused with the same message.

## Reviewer notes

### Mechanism

withdrawAll(round) runs withdrawDT(round) then withdrawCommon(round). All three compare the caller with tx.origin, read its code size, and pay what the caller earned; an account with code is refused before any payout. withdrawCommon pays view 0xadfb3a76(round, playerId) plus field 4 minus field 7 of the round-player record; withdrawDT pays its own part. No other function pays a player's recorded balance.

At the block, withdrawAll(1) succeeds for 355 of the 639 callers: 352 are owed nothing, and 3 are owed 0.00117630172378439 ETH together (0.000130548302872062, 0.000391986658100144 and 0.000653766762812184 ETH). Each is within the 0.000663652738875812 ETH the contract holds, but only the two smaller (0.000522534960972206 ETH together) can be paid. The other 284 fail: 257 have positive payouts larger than the balance (45.597525469920882215 ETH together), 14 never bet in round 1, 12 are blocked, and 1 has code (0x0ab08b84..., a delegation, owed 0.106229638048649832 ETH by withdrawCommon). An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- At the block, 0xdcba75f9, 0x71aebb... and 0x94b3fe... (no code) can withdraw; each is refused with one byte of code; 0x0ab08b84... (delegation) is refused with "sorry humans only".
- All 639 callers were listed; the logs name 625 round-1 bettors, all among them; all 5,610 player ids were read: only those 625 have a round-1 record and none a round-2 record. Each caller was called with withdrawAll(1), withdrawCommon(1) and withdrawDT(1).
- Payouts: view 0xadfb3a76(1, playerId) plus field 4 minus field 7 of the round-1 record at keccak(playerId, keccak(1, 18)); player id at keccak(address, 13). This matches the withdrawAll threshold for 247 of the 260 accounts withdrawAll pays; the other 13 have positive withdrawDT, whose threshold adds it (checked for 0x048dbae1...: 0.018 ETH more). The 3 payable amounts are in the checks below.
- The contract holds 0.000663652738875812 ETH; the 3 payable total 0.00117630172378439 ETH, so only the two smaller (0.000522534960972206 ETH) can be paid.
- No other function pays a player's balance: bet and pot take ETH, the admin payout pays only the admin, and the rest are setters or views.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: checked at block 26,660,000: all 639 callers and 5,610 player ids read, amounts recomputed from the view and record, open question resolved.
- 2026-12-23: #4773: code read at the head (26,691,755): an EIP-7702 delegation.
