---
id: f4kings-a9b9805d-withdraw-needs-no-code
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
  address: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  name: "F4Kings"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10450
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
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 222
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 223
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  lines:
  - 491
  - 493
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 532
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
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
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  data: "0x3ccfd60b"
  from: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: 17
  says: "the address is player 17 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 17
  is:
  - 0
  - 0
  - 2195516592920803
  says: "player 17 has 0.0022 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  data: "0x3ccfd60b"
  from: "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 8, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  is: "delegation"
  says: "player 8's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  is: 8
  says: "the delegated address is player 8"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 8
  is:
  - 0
  - 0
  - 8875413793984
  says: "player 8 has 0.0000088754 ETH in its vaults"
  for:
  - evidence-3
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

F4Kings is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 17](https://etherscan.io/address/0xb26f442d2301245944efd014472f1355461c7c8f), holding 0.0022 ETH, succeeds.
- [Player 8](https://etherscan.io/address/0xda6b0e6eb8809fbb6a2529ee729320c096658dd9), whose account already holds an EIP-7702 delegation, is refused today with 0.0000088754 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 491-493) carries isHuman, which reads extcodesize of the caller (lines 222-223) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 532 and 570). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 17 (0xb26f442d2301245944efd014472f1355461c7c8f), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.0022 ETH. Player 8 (0xda6b0e6eb8809fbb6a2529ee729320c096658dd9) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.0000088754 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 98 players, 20 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
