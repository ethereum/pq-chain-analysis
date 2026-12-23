---
id: contract-8d8377c5-withdraw-needs-no-code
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
  address: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8d8377c57470bf747426c5e6a7d62f19b49bef5d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 603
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
  bytecode: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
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
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  data: "0x3ccfd60b"
  from: "0x45f6627c70271a89a5509662be1cb8dc004423d5"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  data: "0x3ccfd60b"
  from: "0x45f6627c70271a89a5509662be1cb8dc004423d5"
  override:
    "0x45f6627c70271a89a5509662be1cb8dc004423d5":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: player-code
  code: "0x45f6627c70271a89a5509662be1cb8dc004423d5"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x45f6627c70271a89a5509662be1cb8dc004423d5"
  is: 12
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x45f6627c70271a89a5509662be1cb8dc004423d5"
  is: 5
  says: "the address is player 5 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8d8377c57470bf747426c5e6a7d62f19b49bef5d"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 5
  is:
  - 287858355060059146
  - 19787506729919
  - 0
  says: "player 5 has 0.2879 ETH of winnings, dividends and referral rewards to withdraw"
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
  claims: "196ac005380138a043d7d00841c105e01275d969f26eeb5a2d2a97f7b113f0a8"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node, action backed by caller-given-code (state override): same player's address reverts once it has code"
  claims: "9fb0aeecbcecdc52d76b2267a8b8c583ec901da1477b16f726a35f30a5a3c0ac"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8d8377c57470bf747426c5e6a7d62f19b49bef5d#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 5](https://etherscan.io/address/0x45f6627c70271a89a5509662be1cb8dc004423d5), holding 0.2879 ETH, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 5 (0x45f6627c70271a89a5509662be1cb8dc004423d5), which has no code and has sent 12 transactions, it succeeds. Its vaults: 0.2879 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 7 players, 2 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)); a symbolic walk of the decompiled bytecode found withdraw's only ether-out paths: the caller's own vault payout and one fixed company fee-split address, unrelated to the `admin` address; no other function reaches a player's vault or lets an owner sweep it. The contract holds 0.4166 ETH.
