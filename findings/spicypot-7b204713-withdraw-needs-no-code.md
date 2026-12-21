---
id: spicypot-7b204713-withdraw-needs-no-code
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
  address: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  name: "SpicyPot"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6113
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
  source: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  file: "SpicyPot.sol"
  line: 212
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  file: "SpicyPot.sol"
  line: 213
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  file: "SpicyPot.sol"
  lines:
  - 499
  - 501
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  file: "SpicyPot.sol"
  line: 531
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  file: "SpicyPot.sol"
  line: 560
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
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
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  data: "0x3ccfd60b"
  from: "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  data: "0x3ccfd60b"
  from: "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943"
  override:
    "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943"
  is: 1
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943"
  is: 13
  says: "the address is player 13 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 13
  is:
  - 0
  - 1266773166239942491
  - 0
  says: "player 13 has 1.2668 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  data: "0x3ccfd60b"
  from: "0x77234cc4d6cd3f12a0cb861f524e51426e2f7045"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 7, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x77234cc4d6cd3f12a0cb861f524e51426e2f7045"
  is: "delegation"
  says: "player 7's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x77234cc4d6cd3f12a0cb861f524e51426e2f7045"
  is: 7
  says: "the delegated address is player 7"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 0
  - 9750000000000
  says: "player 7 has 0.00000975 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout. WETH reverts, player 13 succeeds; delegated player 7 (23-byte code) is refused with its vault intact."
  claims: "667ff350d9453ab70a98258f5195b9f9711cf58dddebb8f0987b6ac7d694cc3a"
related: []
---

## What happens

SpicyPot is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x7b20471396cedf00cd1f65eca27fdb3ca1643b6c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 13](https://etherscan.io/address/0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943), holding 1.2668 ETH, succeeds.
- [Player 7](https://etherscan.io/address/0x77234cc4d6cd3f12a0cb861f524e51426e2f7045), whose account already holds an EIP-7702 delegation, is refused today with 0.00000975 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 499-501) carries isHuman, which reads extcodesize of the caller (lines 212-213) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 531 and 560). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 13 (0xc30e72be8b8b6ec4b931a644fd0e51ab104ae943), which has no code and has sent 1 transactions, it succeeds. Its vaults: 1.2668 ETH. Player 7 (0x77234cc4d6cd3f12a0cb861f524e51426e2f7045) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.00000975 ETH in its vaults; 1 delegated players with a balance in all.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the team's fees (One_Island_Inc: lines 1264, 1395). The PlayerBook has no verified source; its runtime code has the same function selectors as the verified PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811. Player 13 given one byte of code (a state override) is refused with "sorry humans only".
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 49 players, 34 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3741): the gate reads the caller's code, not tx.origin; listed the other ETH sends; added the player-with-code check.
