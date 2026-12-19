---
id: fomogame-a004b902-withdraw-needs-no-code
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
  address: "0xa004b902bdcf710462f905ed487642031d17521c"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa004b902bdcf710462f905ed487642031d17521c#code
  proxy_of:
  copies: 3
  family: "0x1eb5ddd26de2faaa43d41b177e701e95032fbc34569ed00df3ab0a21d2506cc4"
  upgradeable: "no"
  admin:
value:
  usd: 1153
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
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 221
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 222
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  lines:
  - 509
  - 511
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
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
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  data: "0x3ccfd60b"
  from: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: 5
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: 37
  says: "the address is player 37 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 37
  is:
  - 0
  - 188311928173765466
  - 0
  says: "player 37 has 0.1883 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 63, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 63's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 63
  says: "the delegated address is player 63"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 63
  is:
  - 0
  - 21896739655285
  - 0
  says: "player 63 has 0.0000218967 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: gate-origin
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 217
  has: "require (_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction's sender"
  for:
  - notes
- id: pid-new
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1172
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1181
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1136
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 132
  has: "0x6D6c7B51f42B8A7359F468fba224593e1340c24E"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x6d6c7b51f42b8a7359f468fba224593e1340c24e"
  file: "PlayerBook.sol"
  line: 397
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x6d6c7b51f42b8a7359f468fba224593e1340c24e"
  file: "PlayerBook.sol"
  line: 401
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1274
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1274
  has: "team.transfer(_com);"
  says: "endRound sends ETH to team"
  for:
  - whose
  - notes
- id: send-1283
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1283
  has: "team.transfer(_p3d);"
  says: "endRound sends ETH to team"
  for:
  - notes
- id: send-1382
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1382
  has: "team.transfer(_com);"
  says: "distributeExternal sends ETH to team"
  for:
  - notes
- id: send-1404
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1404
  has: "team.transfer(_p3d);"
  says: "distributeExternal sends ETH to team"
  for:
  - notes
- id: decl-team
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 131
  has: "address private team = 0xBd01103c36f400344b427Cb51934B765007e16f6"
  says: "team is set here"
  for:
  - notes
- id: com-pot
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 1256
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMoGame.sol 221-222) gates withdraw (509), the only payout to a player (541, 570); other sends go to operator addresses; ids keep their address (1172, 1136); node calls agree"
  claims: "87ea074afa9a4e6a44fd08351a1f072f50575b617561d6f807c664423d2c5c13"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xa004b902bdcf710462f905ed487642031d17521c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 37](https://etherscan.io/address/0x210bd5f7b138ffaf090140f1e605319f504330bf), holding 0.1883 ETH, succeeds.
- [Player 63](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.0000218967 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMoGame.sol lines 509-511) carries isHuman, which requires the caller to be the transaction's sender (line 217) and reads the code size of the caller, reverting with "sorry humans only" unless it is zero (lines 221-222). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 541 and 570). A player's address comes from the PlayerBook at 0x6d6c7b51f42b8a7359f468fba224593e1340c24e, a constant of the code (line 132). The game writes it itself only for a caller new to the game (lines 1172 and 1181); otherwise only the PlayerBook may set it (line 1136). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 397 and 401), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1274, 1283, 1382 and 1404), pay team only (team is set at line 131). When a round ends, a share of the pot goes to the operator (lines 1256 and 1274), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 37 (0x210bd5f7b138ffaf090140f1e605319f504330bf), which has no code and has sent 5 transactions, it succeeds. Its vaults: 0.1883 ETH. Player 63 (0xb327d112a560f832765a12c72451de40af3c2be2) holds an EIP-7702 delegation and is refused today with 0.0000218967 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
