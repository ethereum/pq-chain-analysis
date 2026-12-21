---
id: contract-914cb835-withdraw-needs-no-code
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
  address: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 352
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
  bytecode: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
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
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  data: "0x3ccfd60b"
  from: "0xd84ff21ba0077b05d3e636063646027726fe75ab"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  data: "0x3ccfd60b"
  from: "0xd84ff21ba0077b05d3e636063646027726fe75ab"
  override:
    "0xd84ff21ba0077b05d3e636063646027726fe75ab":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: player-code
  code: "0xd84ff21ba0077b05d3e636063646027726fe75ab"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd84ff21ba0077b05d3e636063646027726fe75ab"
  is: 4
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd84ff21ba0077b05d3e636063646027726fe75ab"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 217903898437500000
  - 0
  says: "player 7 has 0.2179 ETH of winnings, dividends and referral rewards to withdraw"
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
  claims: "e920572820f441ee85b3515d8e98b154fa4eb89b4a5045df2fe24f3f62520dcf"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node, action backed by caller-given-code (state override): same player's address reverts once it has code"
  claims: "6234c72f59a2556bff62e0b0e2644f0509c8f939f8f673b01c4c82fb52beeae2"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x914cb835d724d0d7d57cea2d48e4bc9f1a9db092#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0xd84ff21ba0077b05d3e636063646027726fe75ab), holding 0.2179 ETH, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0xd84ff21ba0077b05d3e636063646027726fe75ab), which has no code and has sent 4 transactions, it succeeds. Its vaults: 0.2179 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 13 players, 5 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)); a symbolic walk of the decompiled bytecode found withdraw's only ether-out paths: the caller's own vault payout and one fixed company fee-split address, unrelated to the `admin` address; every other function's ether sends forward a registration fee to the playerbook address, never a player's vault, and no function lets an owner sweep a player's balance. The contract holds 0.2430 ETH.
