---
id: contract-242dd24e-withdraw-needs-no-code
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
  address: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x242dd24ea38c56f345d207e2fd728723daf56fe3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7353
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
  bytecode: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  data: "0x3ccfd60b"
  from: "0xa7067278c5dbdb7b30e717487ce00fe56400ef6b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa7067278c5dbdb7b30e717487ce00fe56400ef6b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa7067278c5dbdb7b30e717487ce00fe56400ef6b"
  is: 42
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa7067278c5dbdb7b30e717487ce00fe56400ef6b"
  is: 5
  says: "the address is player 5 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 5
  is:
  - 0
  - 26130979987587100
  - 333360000000000000
  says: "player 5 has 0.3595 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  data: "0x3ccfd60b"
  from: "0x47a623fa7d66bf88783450678ffeae8e188b6888"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 6, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x47a623fa7d66bf88783450678ffeae8e188b6888"
  is: "delegation"
  says: "player 6's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x47a623fa7d66bf88783450678ffeae8e188b6888"
  is: 6
  says: "the delegated address is player 6"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x242dd24ea38c56f345d207e2fd728723daf56fe3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 0
  - 3129830004013
  - 0
  says: "player 6 has 0.0000031298 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the gate, revert reason and withdraw selector are in the code, a contract-caller reverts and player 5's vault pays out when called without code"
  claims: "4a1b7fcc000af94b05978beea66a984bacfb700f0034a0069a2790e284b0c2b8"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x242dd24ea38c56f345d207e2fd728723daf56fe3#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 5](https://etherscan.io/address/0xa7067278c5dbdb7b30e717487ce00fe56400ef6b), holding 0.3595 ETH, succeeds.
- [Player 6](https://etherscan.io/address/0x47a623fa7d66bf88783450678ffeae8e188b6888), whose account already holds an EIP-7702 delegation, is refused today with 0.0000031298 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 5 (0xa7067278c5dbdb7b30e717487ce00fe56400ef6b), which has no code and has sent 42 transactions, it succeeds. Its vaults: 0.3595 ETH. Player 6 (0x47a623fa7d66bf88783450678ffeae8e188b6888) already holds an EIP-7702 delegation to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0 and is refused today with 0.0000031298 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 215 players, 163 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: this is a FoMo3D fork with its own lottery-style buy() and a winners() getter added, but the same withdraw gate and vault struct as the standard template; its only other ether movement is the registration fee passed at face value to the external PlayerBook contract during buy, and activate (gated to one fixed address) only flips the round flag. No owner sweep and no second payout function exist.
