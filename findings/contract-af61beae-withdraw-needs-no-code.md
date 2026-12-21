---
id: contract-af61beae-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 471
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  data: "0x3ccfd60b"
  from: "0xb1439533347b9e274f1307e63d2494bb94739ff0"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  data: "0x3ccfd60b"
  from: "0xb1439533347b9e274f1307e63d2494bb94739ff0"
  override:
    "0xb1439533347b9e274f1307e63d2494bb94739ff0":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: player-code
  code: "0xb1439533347b9e274f1307e63d2494bb94739ff0"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb1439533347b9e274f1307e63d2494bb94739ff0"
  is: 594
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb1439533347b9e274f1307e63d2494bb94739ff0"
  is: 13
  says: "the address is player 13 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 13
  is:
  - 0
  - 284043605759154091
  - 0
  says: "player 13 has 0.2840 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node: EXTCODESIZE(CALLER) gate, revert reason, withdraw() selector, player-without-code success vs contract revert, player vaults match"
  claims: "d661d6c81ecd6ebacd0faa3e85c0a0f771b711387de4271053da8e03ea40af60"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node, action backed by caller-given-code (state override): same player's address reverts once it has code"
  claims: "e55a27df22c89d3f864657ba1ed25f39b8b5236cf7911b0f1cf36647530e4ffd"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xaf61beae75fb0bf57a31833d6425fc514fc1c4fc#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 13](https://etherscan.io/address/0xb1439533347b9e274f1307e63d2494bb94739ff0), holding 0.2840 ETH, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 13 (0xb1439533347b9e274f1307e63d2494bb94739ff0), which has no code and has sent 594 transactions, it succeeds. Its vaults: 0.2840 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 18 players, 9 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)); a symbolic walk of the decompiled bytecode found withdraw's only ether-out paths: the caller's own vault payout and two hardcoded company fee-split addresses, unrelated to the `admin` address; every other function's ether sends forward a registration fee to the playerbook address, never a player's vault, and no function lets an owner sweep a player's balance. The contract holds 0.3255 ETH.
