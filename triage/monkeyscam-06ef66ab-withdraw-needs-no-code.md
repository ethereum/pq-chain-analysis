---
id: monkeyscam-06ef66ab-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  name: "MonkeyScam"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7833
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  file: "MonkeyScam.sol"
  line: 167
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  file: "MonkeyScam.sol"
  line: 168
  has: "non smart contract address only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  file: "MonkeyScam.sol"
  lines:
  - 434
  - 436
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  file: "MonkeyScam.sol"
  line: 463
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  file: "MonkeyScam.sol"
  line: 491
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "non smart contract address only"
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
  call: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  data: "0x3ccfd60b"
  from: "0x1dbadb7c202009790f0c708acc609b3b32582172"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x1dbadb7c202009790f0c708acc609b3b32582172"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x1dbadb7c202009790f0c708acc609b3b32582172"
  is: 2
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x1dbadb7c202009790f0c708acc609b3b32582172"
  is: 13
  says: "the address is player 13 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 13
  is:
  - 0
  - 5000000000000000000
  - 0
  says: "player 13 has 5 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

MonkeyScam is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again.

## Evidence

- The [verified source](https://etherscan.io/address/0x06ef66ab59919e1c3b25ad4732a002f644fe0f8e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 13](https://etherscan.io/address/0x1dbadb7c202009790f0c708acc609b3b32582172), holding 5 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 434-436) carries isHuman, which reads extcodesize of the caller (lines 167-168) and reverts with "non smart contract address only" unless it is zero. withdraw pays the player's own address (lines 463 and 491). An EIP-7702 delegation reads as 23 bytes of code and is refused too; an account that takes code for good keeps its vaults here.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 13 (0x1dbadb7c202009790f0c708acc609b3b32582172), which has no code and has sent 2 transactions, it succeeds. Its vaults: 5 ETH. No player with a balance holds an EIP-7702 delegation today.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 15 players, 2 with a balance, 5.000444 ETH owed in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
