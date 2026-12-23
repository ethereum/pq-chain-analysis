---
id: fomo3dlong-a1ad52ff-withdraw-needs-no-code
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
  address: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1ad52ff49fc70b7920b7d02483a58beb15d492b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 664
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
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 240
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 241
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  lines:
  - 539
  - 541
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 571
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 600
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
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
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  data: "0x3ccfd60b"
  from: "0x55688c72180a54260b75965d6d4fe4c736f4f83b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x55688c72180a54260b75965d6d4fe4c736f4f83b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x55688c72180a54260b75965d6d4fe4c736f4f83b"
  is: 13
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x55688c72180a54260b75965d6d4fe4c736f4f83b"
  is: 10
  says: "the address is player 10 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 279287088982840851
  - 0
  says: "player 10 has 0.2793 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 29, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 29's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 29
  says: "the delegated address is player 29"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 29
  is:
  - 0
  - 75000000000100
  - 0
  says: "player 29 has 0.000075 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1298
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1307
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1262
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 138
  has: "0x0f717ffff71e639636fcdd33727ee8c17c4724bf"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x0f717ffff71e639636fcdd33727ee8c17c4724bf"
  file: "PlayerBook.sol"
  line: 404
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x0f717ffff71e639636fcdd33727ee8c17c4724bf"
  file: "PlayerBook.sol"
  line: 408
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1387
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1387
  has: "comAddress.transfer(_com.add(comAirDrop_).add(comReWards_).add(airDropPot_).add("
  says: "endRound sends ETH to comAddress"
  for:
  - whose
  - notes
- id: send-1418
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1418
  has: "opAddress.transfer(_p3d);"
  says: "endRound sends ETH to opAddress"
  for:
  - notes
- id: send-1571
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1571
  has: "opAddress.transfer(opEth);"
  says: "distributeExternal sends ETH to opAddress"
  for:
  - notes
- id: send-1584
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1584
  has: "owner.transfer(_p3d);"
  says: "distributeExternal sends ETH to owner"
  for:
  - notes
- id: decl-comaddress
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 137
  has: "address private comAddress = 0x24D160101C72c035287f772a8ac2b744a477F489"
  says: "comAddress is set here"
  for:
  - notes
- id: decl-opaddress
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 136
  has: "address private opAddress = 0x0c204d9C438553a107B29cdE1d1e7954673b29B3"
  says: "opAddress is set here"
  for:
  - notes
- id: decl-owner
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 135
  has: "address private owner = 0x0c204d9C438553a107B29cdE1d1e7954673b29B3"
  says: "owner is set here"
  for:
  - notes
- id: com-pot
  source: "0xa1ad52ff49fc70b7920b7d02483a58beb15d492b"
  file: "FoMo3Dlong.sol"
  line: 1385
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
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 240-241) gates withdraw (539), the only payout to a player (571, 600); other sends go to operator addresses; ids keep their address (1298, 1262); node calls agree"
  claims: "0d4b90efd73c0dafd45b3c215c1285ed9084a0a9eca8a73343ed6d6c3b92f414"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xa1ad52ff49fc70b7920b7d02483a58beb15d492b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 10](https://etherscan.io/address/0x55688c72180a54260b75965d6d4fe4c736f4f83b), holding 0.2793 ETH, succeeds.
- [Player 29](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.000075 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 539-541) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 240-241). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 571 and 600). A player's address comes from the PlayerBook at 0x0f717ffff71e639636fcdd33727ee8c17c4724bf, a constant of the code (line 138). The game writes it itself only for a caller new to the game (lines 1298 and 1307); otherwise only the PlayerBook may set it (line 1262). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 404 and 408), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1387, 1418, 1571 and 1584), pay comAddress and opAddress and owner only (comAddress is set at line 137; opAddress is set at line 136; owner is set at line 135). When a round ends, a share of the pot goes to the operator (lines 1385 and 1387), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 10 (0x55688c72180a54260b75965d6d4fe4c736f4f83b), which has no code and has sent 13 transactions, it succeeds. Its vaults: 0.2793 ETH. Player 29 (0xb327d112a560f832765a12c72451de40af3c2be2) holds an EIP-7702 delegation and is refused today with 0.000075 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
