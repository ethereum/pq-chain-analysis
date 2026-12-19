---
id: grandtheftfomo-08e726dd-withdraw-needs-no-code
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
  address: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  name: "GrandTheftFOMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 113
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
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 207
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 208
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  lines:
  - 494
  - 496
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 526
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 555
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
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
  call: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  data: "0x3ccfd60b"
  from: "0x6d60dbf559bbf0969002f19979cad909c2644dad"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x6d60dbf559bbf0969002f19979cad909c2644dad"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x6d60dbf559bbf0969002f19979cad909c2644dad"
  is: 407
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x6d60dbf559bbf0969002f19979cad909c2644dad"
  is: 27
  says: "the address is player 27 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 27
  is:
  - 2265954569546845
  - 155560038873849
  - 0
  says: "player 27 has 0.0024 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 124
  has: "0x16eFB10FBf0CD487B37BC8f179A8CB76fF3B7Dae"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1121
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x16efb10fbf0cd487b37bc8f179a8cb76ff3b7dae"
  file: "PlayerBook.sol"
  line: 415
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x16efb10fbf0cd487b37bc8f179a8cb76ff3b7dae"
  file: "PlayerBook.sol"
  line: 419
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1157
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1166
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1260
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1260
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1262
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1262
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1367
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1367
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1399
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1399
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 126
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480"
  file: "GrandTheftFOMO.sol"
  line: 1241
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (GrandTheftFOMO.sol lines 207-208) gates withdraw (494-496), the only player payout (lines 526 and 555); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "a72c2eefb0d53fd34d57b3327fa0bd77641dbb3ae18412d0d707e79784b53e27"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x08e726dd4b6dbeeeb15ec26d04ac952b8bcea480#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 27](https://etherscan.io/address/0x6d60dbf559bbf0969002f19979cad909c2644dad), holding 0.0024 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (GrandTheftFOMO.sol lines 494 and 496) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 207-208). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 526 and 555). A player's address comes from PlayerBook at 0x16efb10fbf0cd487b37bc8f179a8cb76ff3b7dae, a constant of the code (line 124). The game writes it itself only for a caller new to the game (lines 1157 and 1166); otherwise only PlayerBook may set it (line 1121). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 415 and 419), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1260, 1262, 1367 and 1399), pay admin only (admin is set at line 126). When a round ends, a share of the pot goes to the operator (lines 1241 and 1260), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 27 (0x6d60dbf559bbf0969002f19979cad909c2644dad), which has no code and has sent 407 transactions, it succeeds. Its vaults: 0.0024 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
