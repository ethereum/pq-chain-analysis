---
id: lollong-94197f2d-withdraw-needs-no-code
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
  address: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  name: "LOLlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3661647405af4cf29a4843722dc103e5d81c7949"
value:
  usd: 342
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
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 252
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 253
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  lines:
  - 539
  - 541
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 571
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 600
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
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
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  data: "0x3ccfd60b"
  from: "0x2e2b131676c64ced964531e895368781773e5c8b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x2e2b131676c64ced964531e895368781773e5c8b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x2e2b131676c64ced964531e895368781773e5c8b"
  is: 123
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2e2b131676c64ced964531e895368781773e5c8b"
  is: 29
  says: "the address is player 29 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 29
  is:
  - 0
  - 46697273791327524
  - 0
  says: "player 29 has 0.0467 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  data: "0x3ccfd60b"
  from: "0x056a0bff75f3ca8e454145aa8458a86e3d8fb38c"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 8, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x056a0bff75f3ca8e454145aa8458a86e3d8fb38c"
  is: "delegation"
  says: "player 8's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x056a0bff75f3ca8e454145aa8458a86e3d8fb38c"
  is: 8
  says: "the delegated address is player 8"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 8
  is:
  - 0
  - 23567821170123006
  - 0
  says: "player 8 has 0.0236 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: book-const
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 166
  has: "0x3bede1c8601baF37220a5E2dA41409481132EC51"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 1158
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: owner-no-book
  source: "0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e"
  file: "LOLlong.sol"
  line: 25
  has: "function transferOwnership(address _newOwner) public onlyOwner {"
  says: "the only onlyOwner function transfers ownership; none can replace the constant PlayerBook"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 29 (no code) succeeds, player 8 (7702-delegated) refused, PlayerBook constant, owner has only transferOwnership"
  claims: "78993a8c80d3df9c2540777900566e0d255971b76b8a3fae794ee727ba66abeb"
related: []
---

## What happens

LOLlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x94197f2d7384ff6c71a73fdc95d9e5629c1e6e7e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 29](https://etherscan.io/address/0x2e2b131676c64ced964531e895368781773e5c8b), holding 0.0467 ETH, succeeds.
- [Player 8](https://etherscan.io/address/0x056a0bff75f3ca8e454145aa8458a86e3d8fb38c), whose account already holds an EIP-7702 delegation, is refused today with 0.0236 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 539-541) carries isHuman, which reads extcodesize of the caller (lines 252-253) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 571 and 600). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 29 (0x2e2b131676c64ced964531e895368781773e5c8b), which has no code and has sent 123 transactions, it succeeds. Its vaults: 0.0467 ETH. Player 8 (0x056a0bff75f3ca8e454145aa8458a86e3d8fb38c) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0236 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 37 players, 14 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3741: PlayerBook is a constant of the code; the game's owner has only transferOwnership, so no function can move a player's vault to a new address.
