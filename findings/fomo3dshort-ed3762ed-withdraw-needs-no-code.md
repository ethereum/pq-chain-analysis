---
id: fomo3dshort-ed3762ed-withdraw-needs-no-code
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
  address: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed3762edcc5820a5587105d7b9f574c711c4a700#code
  proxy_of:
  copies: 2
  family: "0xb1e45485fa7e19060abaf68e12c5ff768a5b9510850d0841303ae09939c40c00"
  upgradeable: "no"
  admin:
value:
  usd: 1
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
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  lines:
  - 501
  - 503
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 533
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 562
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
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
  call: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  data: "0x3ccfd60b"
  from: "0x78785d883012467e3c2b01fa4f87d91346eaa25d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x78785d883012467e3c2b01fa4f87d91346eaa25d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x78785d883012467e3c2b01fa4f87d91346eaa25d"
  is: 665
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x78785d883012467e3c2b01fa4f87d91346eaa25d"
  is: 8
  says: "the address is player 8 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 8
  is:
  - 157920000000000
  - 383249999999998
  - 0
  says: "player 8 has 0.0005 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 128
  has: "0xF6b8836492f8332D17B1496828d2bEE71ad511DA"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1128
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xf6b8836492f8332d17b1496828d2bee71ad511da"
  file: "PlayerBook.sol"
  line: 414
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xf6b8836492f8332d17b1496828d2bee71ad511da"
  file: "PlayerBook.sol"
  line: 418
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1164
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1173
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1267
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1267
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1269
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1269
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1373
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1373
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1405
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1405
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 133
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xed3762edcc5820a5587105d7b9f574c711c4a700"
  file: "FoMo3Dshort.sol"
  line: 1248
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dshort.sol lines 214-215) gates withdraw (501-503), the only player payout (lines 533 and 562); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "6ba51ae6623c83b7e931084ca293829c22050b5d0962dfe52eb97d22afc7f776"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xed3762edcc5820a5587105d7b9f574c711c4a700#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 8](https://etherscan.io/address/0x78785d883012467e3c2b01fa4f87d91346eaa25d), holding 0.0005 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dshort.sol lines 501 and 503) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 214-215). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 533 and 562). A player's address comes from PlayerBook at 0xf6b8836492f8332d17b1496828d2bee71ad511da, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1164 and 1173); otherwise only PlayerBook may set it (line 1128). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 414 and 418), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1267, 1269, 1373 and 1405), pay admin only (admin is set at line 133). When a round ends, a share of the pot goes to the operator (lines 1248 and 1267), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 8 (0x78785d883012467e3c2b01fa4f87d91346eaa25d), which has no code and has sent 665 transactions, it succeeds. Its vaults: 0.0005 ETH. The same code runs at 2 addresses at the block: 0xed3762edcc5820a5587105d7b9f574c711c4a700, 0xf59e71e57a5c9edf6491e80ef4b6ffcbee17a273.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
