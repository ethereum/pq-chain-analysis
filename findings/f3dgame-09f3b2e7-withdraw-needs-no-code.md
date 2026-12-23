---
id: f3dgame-09f3b2e7-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  name: "F3DGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x09f3b2e744b62eff955a0e4cedadcff2fb923d55#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 218
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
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
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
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
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  data: "0x3ccfd60b"
  from: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: 41
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 76128315190211956
  - 0
  says: "player 7 has 0.0761 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 128
  has: "0xC0E7e9b6a8Ccc06270069f1370c1F01163B094b9"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1135
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xc0e7e9b6a8ccc06270069f1370c1f01163b094b9"
  file: "PlayerBook.sol"
  line: 458
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xc0e7e9b6a8ccc06270069f1370c1f01163b094b9"
  file: "PlayerBook.sol"
  line: 462
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1171
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1180
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-956
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 956
  has: "coin_base.transfer(_coin_fee);"
  says: "core sends ETH to coin_base"
  for:
  - notes
- id: send-1274
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1274
  has: "coin_base.transfer(_com);"
  says: "endRound sends ETH to coin_base"
  for:
  - whose
  - notes
- id: send-1379
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1379
  has: "address(coin_base).call.value(_com)())"
  says: "distributeExternal sends ETH to coin_base"
  for:
  - notes
- id: send-1411
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1411
  has: "coin_base.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to coin_base"
  for:
  - notes
- id: decl-coin-base
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 135
  has: "address private coin_base = 0x3FB8bDB25b6ad6ccb78a4c1D54B3c010493D2F03"
  says: "coin_base is set here"
  for:
  - notes
- id: com-pot
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 1255
  has: "uint256 _com = (_pot / 50)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (F3DGame.sol lines 216-217) gates withdraw (503-505), the only player payout (lines 535 and 564); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "284429af7d404f6122792280039a8f39cfcdd0e06af218556bde12e0e2de0cb3"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x09f3b2e744b62eff955a0e4cedadcff2fb923d55#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a), holding 0.0761 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (F3DGame.sol lines 503 and 505) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 216-217). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 535 and 564). A player's address comes from PlayerBook at 0xc0e7e9b6a8ccc06270069f1370c1f01163b094b9, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1171 and 1180); otherwise only PlayerBook may set it (line 1135). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 458 and 462), so an id keeps the address it was created for. The other sends of ETH, in core and distributeExternal and endRound (lines 956, 1274, 1379 and 1411), pay coin_base only (coin_base is set at line 135). When a round ends, a share of the pot goes to the operator (lines 1255 and 1274), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 7 (0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a), which has no code and has sent 41 transactions, it succeeds. Its vaults: 0.0761 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
