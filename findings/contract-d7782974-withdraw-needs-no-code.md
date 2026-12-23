---
id: contract-d7782974-withdraw-needs-no-code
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
  address: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
value:
  usd: 519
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
  bytecode: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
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
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  data: "0x3ccfd60b"
  from: "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  data: "0x3ccfd60b"
  from: "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
  override:
    "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: player-code
  code: "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
  is: 71
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x656062bae69a1ac042826e9a8b6ec2a7cce652dc"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 2293369147938643
  - 153639328556248498
  says: "player 1 has 0.1559 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  data: "0x3ccfd60b"
  from: "0x2104dd5ef0f0512b05838e2e3fdbeb91780ea5f3"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x2104dd5ef0f0512b05838e2e3fdbeb91780ea5f3"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2104dd5ef0f0512b05838e2e3fdbeb91780ea5f3"
  is: 10
  says: "the delegated address is player 10"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 14056040955261956
  - 0
  says: "player 10 has 0.0141 ETH in its vaults"
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node: EXTCODESIZE(CALLER) gate, revert reason, withdraw() selector, player-without-code success vs contract revert, delegated player's refusal and vault, player vaults match"
  claims: "c8c4dae7d523f7df34f5946d1ee8af41a96111a0a15fdab3b50ac65f29b72f21"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check is ok on the node, action backed by caller-given-code (state override): same player's address reverts once it has code"
  claims: "85d4ceb5fad0c8097b5852b1d4b55089168c61cb889e452a5bbb8756cf91114f"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd778297494c9e5e1a20b5e25fcc6c605f9b27bcf#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x656062bae69a1ac042826e9a8b6ec2a7cce652dc), holding 0.1559 ETH, succeeds.
- [Player 10](https://etherscan.io/address/0x2104dd5ef0f0512b05838e2e3fdbeb91780ea5f3), whose account already holds an EIP-7702 delegation, is refused today with 0.0141 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x656062bae69a1ac042826e9a8b6ec2a7cce652dc), which has no code and has sent 71 transactions, it succeeds. Its vaults: 0.1559 ETH. Player 10 (0x2104dd5ef0f0512b05838e2e3fdbeb91780ea5f3) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0141 ETH in its vaults; 3 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 25 players, 14 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS6, Claude (Anthropic)); a symbolic walk of the decompiled bytecode found withdraw's only ether-out paths: the caller's own vault payout and two fixed company fee-split addresses, unrelated to the `admin` address. One other function sends the contract's whole balance, but only when called by the address in `owner()` (the same address as `admin`): it pays the operator, not a player, so it does not add a second path that pays a player's vault. The contract holds 0.3588 ETH.
