---
id: gamechannel-bf8b9092-signature-rechecked
format: 2
title: Game channel players lose signed winnings if the server takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: the fixed server key''s signed states fail once it takes real code, and players
  lose their winnings.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  name: GameChannel
  code: verified
  code_url: https://etherscan.io/address/0xbf8b9092e809de87932b28ffaa00d520b04359aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Keep server key 0xCef260a5 free of real code (an EIP-7702 delegation works), or deploy a new GameChannel
  with a new key.
evidence_level: source
checks:
- id: verify
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 642
  - 643
  has: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address);
  says: verify recovers the signer with ecrecover and requires the expected address
  for:
  - evidence-1
  - justification
  - what
- id: player-end
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 1222
  - 1251
  has: _serverSig, serverAddress
  says: playerEndGame verifies the server's signature against serverAddress
  for:
  - evidence-1
  - justification
  - what
- id: player-conf
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 807
  - 847
  has: _serverSig, serverAddress
  says: playerEndGameConflict verifies the server's signature against serverAddress
  for:
  - evidence-1
  - what
- id: server-fixed
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  line: 403
  has: serverAddress = _serverAddress;
  says: the constructor sets the server address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-setter
  selector: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: setServerAddress(address)
  absent: true
  says: the code has no setServerAddress function
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: regular-end
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 1307
  - 1316
  has: closeGame(game, gameId, _roundId, _playerAddress, ReasonEnded.REGULAR_ENDED, _balance);
  says: regularEndGame requires an active game and calls closeGame to pay the player
  for:
  - what
- id: close-pay
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 514
  - 532
  has: payOut(_playerAddress, _game.stake, _balance);
  says: closeGame pays the player their stake and balance
  for:
  - what
- id: pay-returns
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 559
  - 562
  has: pendingReturns[_playerAddress] += valuePlayer;
  says: the payout is credited to the player and sent
  for:
  - notes
- id: force-end
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 927
  - 945
  has: int newBalance = conflictRes.playerForceGameEnd(
  says: playerForceGameEnd settles on the stored game fields through the conflict contract
  for:
  - evidence-2
  - justification
  - what
- id: stored-balance
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  line: 996
  has: game.balance = _balance;
  says: the stored game balance is written in the conflict path after the server's signature verifies
  for:
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 854
  - 871
  has: game.status = GameStatus.PLAYER_INITIATED_END;
  says: playerCancelActiveGame starts the player's end without a signature
  for:
  - evidence-2
  - what
- id: create-state
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 1143
  - 1150
  has: newGame.status = GameStatus.ACTIVE;
  says: a new game stores only its stake and active status
  for:
  - what
- id: server
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: serverAddress()(address)
  is: '0xCef260a5Fed7A896BBE07b933B3A5c17aEC094D8'
  says: the server address at the block
  for:
  - action
- id: server-code
  code: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  is: empty
  says: the server account has no code at the block
  for:
  - notes
- id: server-nonce
  nonce: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  min: 12063
  says: 'the server key has sent transactions: it is live'
  for:
  - notes
- id: owner
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: owner()(address)
  is: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  min: 185
  says: 'the owner key has sent transactions: it is live'
  for:
  - what
- id: unpause
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  data: '0x3f4ba83a'
  from: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: 0x
  says: the owner's unpause call succeeds at the block
  for:
  - evidence-3
  - what
- id: unpause-dead
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  data: '0x3f4ba83a'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: unpause from another caller reverts
  for:
  - what
- id: unpause-src
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 227
  - 231
  has: function unpause() public onlyOwner onlyPaused
  says: unpause is owner-only and needs the contract paused
  for:
  - what
- id: paused
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: time-paused
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: timePaused()(uint256)
  is: '1535233606'
  says: timePaused is 1535233606 (2018-08-25)
  for:
  - evidence-3
  - what
- id: active0
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: activeGames()(uint256)
  is: '0'
  says: no game is open at the block
  for:
  - evidence-3
  - what
- id: house-stake
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: houseStake()(uint256)
  is: '0'
  says: the house stake is zero
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: game-cntr
  call: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  fn: gameIdCntr()(uint256)
  is: '572'
  says: the game id counter is 572
  for:
  - notes
- id: min-house-stake
  call: '0xddde2d9a455a038ea1f54ba9553dd093c75cf299'
  fn: minHouseStake(uint256)(uint256)
  args:
  - 1
  is: '8000000000000000000'
  says: one active game needs 8 ETH of house stake
  for:
  - what
- id: add-house-stake
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 459
  - 461
  has: function addHouseStake() public payable onlyOwner
  says: the owner can add house stake
  for:
  - what
- id: create-gate
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 1128
  - 1132
  has: onlyValidHouseStake(activeGames + 1) onlyNotPaused
  says: createGame needs the house stake funded for one more game and the contract unpaused
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - action
  - justification
  - what
- id: server-end
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 1191
  - 1205
  has: _playerSig, _playerAddress
  says: serverEndGame verifies the player's signature against the player address
  for:
  - notes
- id: server-cancel
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 879
  - 895
  has: function serverCancelActiveGame(address _playerAddress, uint _gameId) public onlyServer
  says: the server can start an end without the player's signature
  for:
  - notes
- id: server-force
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 902
  - 921
  has: function serverForceGameEnd(address _playerAddress, uint _gameId) public onlyServer
  says: the server can force-end a game without the player's signature
  for:
  - notes
- id: player-answer
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 985
  - 999
  has: game.status = GameStatus.PLAYER_INITIATED_END;
  says: playerEndGameConflict can answer a server end request and store the signed state
  for:
  - notes
- id: destroy
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 234
  - 243
  has: selfdestruct(owner);
  says: after 20 days paused the owner can destroy the contract and sweep its balance
  for:
  - notes
- id: conflict-src
  source: '0xbf8b9092e809de87932b28ffaa00d520b04359aa'
  file: GameChannel.sol
  lines:
  - 161
  - 181
  has: conflictRes = ConflictResolutionInterface(newConflictRes);
  says: the owner can change only the conflict-resolution contract
  for:
  - notes
- id: force-early
  call: '0xddde2d9a455a038ea1f54ba9553dd093c75cf299'
  fn: serverForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 0
  - 0
  - 0
  - 0
  - '10000000000000000'
  - '1794969479'
  reverts: true
  says: serverForceGameEnd reverts before its timeout has passed
  for:
  - notes
- id: force-late
  call: '0xddde2d9a455a038ea1f54ba9553dd093c75cf299'
  fn: serverForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 0
  - 0
  - 0
  - 0
  - '10000000000000000'
  - '1535233606'
  is: '-1000000000000000'
  says: serverForceGameEnd succeeds after its timeout and returns a default balance
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf8b9092, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Dicether GameChannel 0xbf8b9092: players redeem server-signed states; the fixed server key with real
    code voids them and a force-end pays only the stored state, so players lose signed winnings. No setter or upgrade;
    paused since 2018 with a live owner who can unpause and fund it; CRITICAL funds-loss. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the fixed server key's ECDSA at redemption fails for real code and players lose signed winnings; no setter or upgrade, CRITICAL funds-loss fits."
  claims: "f509088fe79a45878118990cb983e9ee85fabc112a118ccf4a02f50e10b8045e"
related: []
---

## What happens

Players play off chain on server-signed states and redeem the latest on chain to be paid. If the server account takes real code, signatures fail and players lose the signed winnings; a delegation still signs. Paused since 2018, it holds no ETH and no open game; the owner can unpause and fund it.

## Evidence

- [playerEndGame](https://etherscan.io/address/0xbf8b9092e809de87932b28ffaa00d520b04359aa#code) and playerEndGameConflict recover the signer with ecrecover and require the server address.
- [playerForceGameEnd](https://etherscan.io/address/0xbf8b9092e809de87932b28ffaa00d520b04359aa#code) settles on the stored game balance, which only a signed conflict state updates.
- [The contract](https://etherscan.io/address/0xbf8b9092e809de87932b28ffaa00d520b04359aa#code) is paused since 2018, has no open game and holds no ETH; its owner can unpause it.

## Reviewer notes

### Mechanism

playerEndGame (lines 1222-1251) and playerEndGameConflict (lines 807-847) call verifySig with the server's signature and serverAddress; verifySig hashes the round (lines 584-621) and verify (lines 629-644) calls ecrecover and requires that address. serverAddress is set only in the constructor (line 403); no function writes it, and the contract is not a proxy. On a match, playerEndGame calls regularEndGame (lines 1290-1317) to pay the player through closeGame and payOut (lines 514-563); playerEndGameConflict stores the signed round (lines 985-999, game.balance at line 996). If the server's account has real code, ecrecover returns empty and verify reverts; the player can only use playerCancelActiveGame (lines 854-871) then playerForceGameEnd (lines 927-945), which settles on the stored game fields through conflictRes. A new game stores only its stake and active status (lines 1143-1150), so the signed balance never reaches storage. The contract is paused since 2018-08-25 (timePaused 1535233606), activeGames 0, houseStake 0, ETH balance 0; the owner 0x324ec942 (EOA, nonce 185) can unpause() and add house stake (lines 459-461); createGame needs an unpaused contract and houseStake >= minHouseStake(activeGames + 1) = 8 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: verify is pure and only calls ecrecover (lines 629-644).
- Ruled out: the signer taking back without migrating: serverForceGameEnd needs SERVER_INITIATED_END and the conflict contract's timeout (it reverts with a fresh endInitiatedTime at the block), and the player can answer with playerEndGameConflict (lines 985-999).
- Ruled out: the reverse direction: serverEndGame checks the player's signature (lines 1191-1205), but a player who takes real code leaves the server its signature-free serverCancelActiveGame and serverForceGameEnd (lines 879-921); only the house's winnings are at stake.
- Ruled out: a fix by the owner or an upgrade: no upgrade function, not a proxy, and no owner function writes serverAddress; updateConflictResolution changes only conflictRes (lines 161-181).
- Ruled out: the path closed for good: paused since 2018-08-25, but the owner is a live EOA (nonce 185) whose unpause() succeeds and who can add house stake; createGame needs an unpaused, funded contract (lines 1128-1132).
- Ruled out: the owner's destroy: it needs 20 days paused (lines 234-243) and sweeps only the balance; the contract holds no ETH and no open game, and while unpaused destroy is unavailable.
- Ruled out: breaks-by-itself: ecrecover is a plain precompile call with no fixed gas amount; nothing fails on activation day.
- Ruled out: value and use at the block: activeGames 0, houseStake 0, ETH balance 0, gameIdCntr 572; the finding rests on the code and the live owner.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
