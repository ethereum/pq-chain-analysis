---
id: cae4dlong-a307dc13-withdraw-needs-no-code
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
  address: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  name: "CAE4Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa307dc134d5f4e62e80e1a1501610e3fc145634e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 301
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
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 334
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 335
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  lines:
  - 615
  - 617
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 647
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 676
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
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
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  data: "0x3ccfd60b"
  from: "0x778e6e18a40ea9ad4b083bc43f4ba76906a33917"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x778e6e18a40ea9ad4b083bc43f4ba76906a33917"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x778e6e18a40ea9ad4b083bc43f4ba76906a33917"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x778e6e18a40ea9ad4b083bc43f4ba76906a33917"
  is: 10
  says: "the address is player 10 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 61409624157951202
  - 0
  says: "player 10 has 0.0614 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  data: "0x3ccfd60b"
  from: "0x7204ed7a6efbbc4361cfbab3a7e4462281ea86fc"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 3, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x7204ed7a6efbbc4361cfbab3a7e4462281ea86fc"
  is: "delegation"
  says: "player 3's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x7204ed7a6efbbc4361cfbab3a7e4462281ea86fc"
  is: 3
  says: "the delegated address is player 3"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 0
  - 11250000000000
  says: "player 3 has 0.00001125 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: book-const
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 233
  has: "0xBCE0e39E0b9CbD62fde3B490523231eA2827Df1d"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xa307dc134d5f4e62e80e1a1501610e3fc145634e"
  file: "CAE4Dlong.sol"
  line: 1247
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 10 (no code) succeeds, player 3 (7702-delegated) refused, PlayerBook constant, no owner"
  claims: "43981682da4e49719b948e0db7ee0a86dbef20ae32e989f8d75dc825203e4039"
related: []
---

## What happens

CAE4Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa307dc134d5f4e62e80e1a1501610e3fc145634e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 10](https://etherscan.io/address/0x778e6e18a40ea9ad4b083bc43f4ba76906a33917), holding 0.0614 ETH, succeeds.
- [Player 3](https://etherscan.io/address/0x7204ed7a6efbbc4361cfbab3a7e4462281ea86fc), whose account already holds an EIP-7702 delegation, is refused today with 0.00001125 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 615-617) carries isHuman, which reads extcodesize of the caller (lines 334-335) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 647 and 676). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 10 (0x778e6e18a40ea9ad4b083bc43f4ba76906a33917), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.0614 ETH. Player 3 (0x7204ed7a6efbbc4361cfbab3a7e4462281ea86fc) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.00001125 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 35 players, 26 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3741: PlayerBook is a constant of the code with no setter and the game has no owner, so no function can move a player's vault to a new address.
