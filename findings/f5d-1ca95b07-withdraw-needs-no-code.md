---
id: f5d-1ca95b07-withdraw-needs-no-code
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
  address: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  name: "F5D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00#code
  proxy_of:
  copies: 5
  family: '0xa9f350e92c60f5f71be3ff200fd61806bed0512ef2a244a55f3acf793b5ac310'
  upgradeable: "no"
  admin:
value:
  usd: 1629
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
  source: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  file: "F5D.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  file: "F5D.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  file: "F5D.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  file: "F5D.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  file: "F5D.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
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
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  data: "0x3ccfd60b"
  from: "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  data: "0x3ccfd60b"
  from: "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515"
  override:
    "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515"
  is: 36
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x88411e64561ce38c5a01e41da9d9ffe0c73c1515"
  is: 6
  says: "the address is player 6 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 0
  - 68362866215286675
  - 168614621599151641
  says: "player 6 has 0.2370 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  data: "0x3ccfd60b"
  from: "0xd84e62fcf1fa377ac0e9f7a36064f741a68f370a"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 76, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xd84e62fcf1fa377ac0e9f7a36064f741a68f370a"
  is: "delegation"
  says: "player 76's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd84e62fcf1fa377ac0e9f7a36064f741a68f370a"
  is: 76
  says: "the delegated address is player 76"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 76
  is:
  - 0
  - 41662349474548
  - 0
  says: "player 76 has 0.0000416623 ETH in its vaults"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout. WETH reverts, player 6 succeeds; delegated player 76 (23-byte code) is refused with its vault intact."
  claims: "7936871a7d2daf2e5442e1b6b4fae27f54d304540e9524b132636487caba5acd"
related: []
---

## What happens

F5D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 6](https://etherscan.io/address/0x88411e64561ce38c5a01e41da9d9ffe0c73c1515), holding 0.2370 ETH, succeeds.
- [Player 76](https://etherscan.io/address/0xd84e62fcf1fa377ac0e9f7a36064f741a68f370a), whose account already holds an EIP-7702 delegation, is refused today with 0.0000416623 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 6 (0x88411e64561ce38c5a01e41da9d9ffe0c73c1515), which has no code and has sent 36 transactions, it succeeds. Its vaults: 0.2370 ETH. Player 76 (0xd84e62fcf1fa377ac0e9f7a36064f741a68f370a) already holds an EIP-7702 delegation to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0 and is refused today with 0.0000416623 ETH in its vaults; 1 delegated players with a balance in all. The same code runs at 5 addresses at the block: 0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00, 0xa3c887aa5998104a321efc24cbf745fe1fd5b75d, 0x8dc0df6d1185f2d7f1defcc30922511a9f0bc3ae, 0x7228d4bd85dd8eee96b791a4d25d5936b6eeb098, 0x09c9a8838a98a9e96ef88da0238218f89a05d33f.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the team's fees (coin_base: lines 1269, 1374, 1406). The PlayerBook has no verified source; its runtime code has the same function selectors as the verified PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811. Player 6 given one byte of code (a state override) is refused with "sorry humans only".
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 81 players, 17 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3741): the gate reads the caller's code, not tx.origin; listed the other ETH sends; added the player-with-code check.
- 2026-12-24: copies list published (#3670).
