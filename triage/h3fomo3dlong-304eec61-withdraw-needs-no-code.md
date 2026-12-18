---
id: h3fomo3dlong-304eec61-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  name: "H3FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x304eec612ad5542db86c4fcd28cd7358983c3028#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1532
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
  source: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  file: "H3FoMo3Dlong.sol"
  line: 271
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  file: "H3FoMo3Dlong.sol"
  line: 272
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  file: "H3FoMo3Dlong.sol"
  lines:
  - 527
  - 527
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  file: "H3FoMo3Dlong.sol"
  line: 555
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  file: "H3FoMo3Dlong.sol"
  line: 584
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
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
  call: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  data: "0x3ccfd60b"
  from: "0xac6821afaa02daf03748984edde66b69294db99d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xac6821afaa02daf03748984edde66b69294db99d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xac6821afaa02daf03748984edde66b69294db99d"
  is: 7
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xac6821afaa02daf03748984edde66b69294db99d"
  is: 15
  says: "the address is player 15 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x304eec612ad5542db86c4fcd28cd7358983c3028"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 15
  is:
  - 0
  - 296719212266038356
  - 0
  says: "player 15 has 0.2967 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

H3FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x304eec612ad5542db86c4fcd28cd7358983c3028#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 15](https://etherscan.io/address/0xac6821afaa02daf03748984edde66b69294db99d), holding 0.2967 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 527) carries isHuman, which reads extcodesize of the caller (lines 271-272) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 555 and 584). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 15 (0xac6821afaa02daf03748984edde66b69294db99d), which has no code and has sent 7 transactions, it succeeds. Its vaults: 0.2967 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 31 players, 16 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
