---
id: fomo3dlong-68f2e8e5-withdraw-needs-no-code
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
  address: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 49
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
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 281
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 282
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  lines:
  - 568
  - 570
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 600
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 629
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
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
  call: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  data: "0x3ccfd60b"
  from: "0x43c98f673275678408de391d416bab80f0f9e656"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x43c98f673275678408de391d416bab80f0f9e656"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x43c98f673275678408de391d416bab80f0f9e656"
  is: 8
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x43c98f673275678408de391d416bab80f0f9e656"
  is: 6
  says: "the address is player 6 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 0
  - 32497512922603790
  - 0
  says: "player 6 has 0.0325 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 193
  has: "0xCb792BdA0fee883bDeE8BF7209a3DBEb88Ba8215"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1199
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xcb792bda0fee883bdee8bf7209a3dbeb88ba8215"
  file: "PlayerBook.sol"
  line: 449
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xcb792bda0fee883bdee8bf7209a3dbeb88ba8215"
  file: "PlayerBook.sol"
  line: 453
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1235
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1244
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1357
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1357
  has: "reward.send(_p3d);"
  says: "endRound sends ETH to reward"
  for:
  - whose
  - notes
- id: send-1469
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1469
  has: "otherF3D_.send(_long);"
  says: "distributeExternal sends ETH to otherF3D_"
  for:
  - notes
- id: send-1500
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1500
  has: "reward.send(_p3d);"
  says: "distributeExternal sends ETH to reward"
  for:
  - notes
- id: decl-reward
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 207
  has: "address constant private reward = 0x57305a94f3ff7e954d11228299415e91ed1558fb"
  says: "reward is set here"
  for:
  - notes
- id: decl-otherf3d
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1686
  has: "otherF3D_ = _otherF3D"
  says: "otherF3D_ is set here (in setOtherFomo)"
  for:
  - notes
- id: com-pot
  source: "0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6"
  file: "FoMo3Dlong.sol"
  line: 1319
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dlong.sol lines 281-282) gates withdraw (568-570), the only player payout (lines 600 and 629); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "5dd64bb70ba1acb006883efe46fc1724cd29e3415dfc53f2103e9d862f836bd8"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x68f2e8e5ba53b3afbd2668c9d2c9c1700ab955d6#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 6](https://etherscan.io/address/0x43c98f673275678408de391d416bab80f0f9e656), holding 0.0325 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 568 and 570) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 281-282). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 600 and 629). A player's address comes from PlayerBook at 0xcb792bda0fee883bdee8bf7209a3dbeb88ba8215, a constant of the code (line 193). The game writes it itself only for a caller new to the game (lines 1235 and 1244); otherwise only PlayerBook may set it (line 1199). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 449 and 453), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1357, 1469 and 1500), pay otherF3D_ and reward only (reward is set at line 207; otherF3D_ is set at line 1686, in setOtherFomo). When a round ends, a share of the pot goes to the operator (lines 1319 and 1357), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 6 (0x43c98f673275678408de391d416bab80f0f9e656), which has no code and has sent 8 transactions, it succeeds. Its vaults: 0.0325 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
