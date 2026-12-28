---
id: solitaire3d-5ce67637-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  name: "Solitaire3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ce67637c6d375d3097782d2e8529eba4dee1d7d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 35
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
  source: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  file: "Solitaire3D.sol"
  line: 108
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  file: "Solitaire3D.sol"
  line: 109
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  file: "Solitaire3D.sol"
  lines:
  - 152
  - 154
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  file: "Solitaire3D.sol"
  line: 184
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  file: "Solitaire3D.sol"
  line: 210
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  data: "0x3ccfd60b"
  from: "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40"
  override:
    "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  data: "0x3ccfd60b"
  from: "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x5ce67637c6d375d3097782d2e8529eba4dee1d7d"
  fn: "getPlayerVaults(uint256)(uint256,uint256)"
  args:
  - 3
  is:
  - 3600000000000081
  - 0
  says: "player 3 has 0.0036 ETH of winnings and dividends to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and pays only the player's own earnings; the bytecode's other ETH sends are the exits named."
  claims: "7bc2bf8a43182600d2a0e677aa08367c5e56e853e574d5aed056a121ec287dd5"
related: []
---

## What happens

Solitaire3D is a FoMo3D-style game that keeps players' winnings and dividends and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x5ce67637c6d375d3097782d2e8529eba4dee1d7d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- [Player 3](https://etherscan.io/address/0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40) can withdraw its 0.0036 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

withdraw (lines 152-154) carries isHuman, which reads extcodesize of the caller (lines 108-109) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 184 and 210). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 3 (0xa28a61a9c45f1e0787e34ea488e90a84c5c6fb40), which has no code and has sent 6 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0036 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 4 players, 3 with a balance.
- withdraw first ends the finished round, so on the fork it paid this player 0.0086 ETH, more than its vaults show before the call.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here.
