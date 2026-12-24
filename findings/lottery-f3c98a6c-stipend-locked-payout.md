---
id: lottery-f3c98a6c-stipend-locked-payout
format: 2
title: 'A lottery winner whose code refuses the prize loses it to the next draw'
status: confirmed
severity: INFORMATIONAL
justification: 'The oracle''s callback pays the pot by transfer; a coded winner makes it revert, and the owner''s redraw can pick another.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a"
  name: "Lottery"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe1334723619fe8393e7601a55f16cbbdfe7e7377"
value:
  usd: 330
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you enter with free of code that can''t take 2,300 gas until the draw; no function lets you leave or claim.'
evidence_level: source
checks:
- id: record
  source: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  file: simplelottrey.sol
  line: 55
  has: 'players.push(payable(msg.sender));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  file: simplelottrey.sol
  line: 100
  has: 'recentWinner.transfer((address(this).balance)-(manegercut));'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  data: '0x94985ddd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006'
  from: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  override:
    '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 0x
  says: 'with the state set to drawing, the callback pays the drawn player'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  data: '0x94985ddd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006'
  from: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  override:
    '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0x18374ad86377721ba550fde6236bd206f794d6e1':
      code: '0x60005460005560006000f3'
  reverts: true
  says: 'the same with code at that account that needs more than 2,300 gas: the callback reverts'
  for: [evidence-1, justification, what, action]
- id: state
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  fn: lottery_state()(uint8)
  is: 0
  says: 'the lottery is open'
  for: [evidence-2, notes]
- id: target
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  fn: DRAWVALUE()(uint256)
  is: 1000000000000000000
  says: 'a draw needs 1 ETH'
  for: [evidence-2, what, notes]
- id: fee
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  fn: fee()(uint256)
  is: 2000000000000000000
  says: 'a draw costs 2 LINK'
  for: [notes]
- id: owner
  storage: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  slot: '0x1'
  is: '0x000000000000000000000000e1334723619fe8393e7601a55f16cbbdfe7e7377'
  says: 'the owner is 0xe1334723'
  for: [justification, evidence-2, notes]
- id: payee-code
  code: '0x18374ad86377721ba550fde6236bd206f794d6e1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a']
  is: 220000000000000000
  says: 'the contract holds 0.22 ETH'
  for: [evidence-2, whose, notes]
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args: ['0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a']
  is: 0
  says: 'the contract holds no LINK'
  for: [notes]
- id: entries
  call: '0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a'
  fn: getplayes()(address[])
  is: ['0xd2b7b6e8222ac32d33cc7638e0422fee40a06d8a', '0x8602c08cf5d0b6137da76614fad4341ce20d1c0b', '0xd2b7b6e8222ac32d33cc7638e0422fee40a06d8a', '0xd2b7b6e8222ac32d33cc7638e0422fee40a06d8a', '0x23aeb56322c910239e785283da4c9799a466a04e', '0xd2b7b6e8222ac32d33cc7638e0422fee40a06d8a', '0x18374ad86377721ba550fde6236bd206f794d6e1', '0x18374ad86377721ba550fde6236bd206f794d6e1', '0x18374ad86377721ba550fde6236bd206f794d6e1', '0x18374ad86377721ba550fde6236bd206f794d6e1', '0x18374ad86377721ba550fde6236bd206f794d6e1']
  says: '11 entries are stored'
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the callback pays the drawn player by transfer and reverts once it has code; endLottery has no state check, so the owner can redraw and another entry can win the pot."
  claims: "51a8335a77ca09449823517605bad61dbc373966aa7d5fba64d07101f638d071"
related: []
---

## What happens

This Lottery collects entries until it holds 1 ETH. Its owner then asks Chainlink for a number, and the callback pays the pot to the drawn player with transfer. If that account has code that can't take the 2,300-gas stipend, the draw reverts. A redraw can give the pot to another player.

## Evidence

- [fulfillRandomness](https://etherscan.io/address/0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a#code) can be sent only by Chainlink's coordinator and pays the drawn player with transfer.
- [The contract](https://etherscan.io/address/0xf3c98a6cc730b4c01aecdd7c49c0020cff93bb4a#code) holds 0.22 ETH from 11 entries and is open. The owner can draw once it holds 1 ETH.

## Reviewer notes

### Mechanism

enter stores the player once per 0.02 ETH (line 55). endLottery, only for the owner, needs 1 ETH in the contract and 2 LINK, and asks Chainlink VRF v1. The callback pays 90% to the drawn player (line 100) and 10% to the manager, then clears the list. A refusal reverts it: the lottery stays in its drawing state, no entry can be added, and only another endLottery, which does not check that state, brings a new number.

The code has no refund and no withdrawal, so until a draw succeeds all entries stay. At the block: balance 0.22 ETH, state open, 11 entries, no LINK (LINK can be sent to it), owner 0xe1334723. The VRF v1 coordinator still answered in block 25,845,288. The simulation sets the state to drawing and draws entry 7, 0x18374ad8 (no code). Dormant since October 2022; entry is open to any account.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block from the coordinator's address, with the lottery's state set to drawing: the callback succeeds while the drawn player has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by a player: none.
- Ruled out: an owner rescue: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
