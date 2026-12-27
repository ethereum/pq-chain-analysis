---
id: f3dx-1e0c81f0-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  name: "F3Dx"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e0c81f0fa468941844337fc6704a1f631046e6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 8264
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
  source: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  file: "F3Dx.sol"
  line: 181
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  file: "F3Dx.sol"
  line: 182
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  file: "F3Dx.sol"
  lines:
  - 330
  - 332
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  file: "F3Dx.sol"
  line: 362
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  file: "F3Dx.sol"
  line: 390
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  data: "0x3ccfd60b"
  from: "0x5c6adc69d41269216338f1b15159f2274000ea10"
  override:
    "0x5c6adc69d41269216338f1b15159f2274000ea10":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  data: "0x3ccfd60b"
  from: "0x5c6adc69d41269216338f1b15159f2274000ea10"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x5c6adc69d41269216338f1b15159f2274000ea10"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x5c6adc69d41269216338f1b15159f2274000ea10"
  is: 43
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5c6adc69d41269216338f1b15159f2274000ea10"
  is: 17
  says: "the address is player 17 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x1e0c81f0fa468941844337fc6704a1f631046e6f"
  fn: "getPlayerVaults(uint256)(uint256,uint256)"
  args:
  - 17
  is:
  - 0
  - 1886198691460334809
  says: "player 17 has 1.8862 ETH of winnings and dividends to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

F3Dx is a FoMo3D-style game that keeps players' winnings and dividends and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x1e0c81f0fa468941844337fc6704a1f631046e6f#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- [Player 17](https://etherscan.io/address/0x5c6adc69d41269216338f1b15159f2274000ea10) can withdraw its 1.8862 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

withdraw (lines 330-332) carries isHuman, which reads extcodesize of the caller (lines 181-182) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 362 and 390). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 17 (0x5c6adc69d41269216338f1b15159f2274000ea10), which has no code and has sent 43 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 1.8862 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 178 players, 47 with a balance.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
