---
id: gamechannel-c95d227a-signature-rechecked
format: 2
title: Server loses a player's signed losses if the player's account takes real code
status: confirmed
severity: MEDIUM
justification: 'No update path: a player key taking real code voids its signed losses; only the operator''s own
  winnings are at stake.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  name: GameChannel
  code: verified
  code_url: https://etherscan.io/address/0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: funds-loss
action: Keep this channel paused; deploy a new GameChannel that asks a player whose account has real code through
  ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 667
  - 668
  has: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address);
  says: verify recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: server-end
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 1213
  - 1241
  has: function serverEndGame( uint32 _roundId, uint8 _gameType, uint16 _num, uint _value, int _balance, bytes32
    _serverHash, bytes32 _playerHash, uint _gameId, address _contractAddress, address _playerAddress, bytes _playerSig
    ) public onlyServer { verifySig( _roundId, _gameType, _num, _value, _balance, _serverHash, _playerHash, _gameId,
    _contractAddress, _playerSig, _playerAddress );
  says: serverEndGame is server-only and checks the player's signature against the player address
  for:
  - evidence-1
  - justification
  - what
- id: server-conflict
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 734
  - 764
  has: function serverEndGameConflict( uint32 _roundId, uint8 _gameType, uint16 _num, uint _value, int _balance,
    bytes32 _serverHash, bytes32 _playerHash, uint _gameId, address _contractAddress, bytes _playerSig, address
    _playerAddress, bytes32 _serverSeed, bytes32 _playerSeed ) public onlyServer { verifySig( _roundId, _gameType,
    _num, _value, _balance, _serverHash, _playerHash, _gameId, _contractAddress, _playerSig, _playerAddress );
  says: serverEndGameConflict is server-only and checks the player's signature against the player address
  for:
  - evidence-1
  - justification
  - what
- id: server-only
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 331
  - 334
  has: modifier onlyServer() { require(msg.sender == serverAddress); _; }
  says: only the server address can call the server end functions
  for:
  - what
- id: pay-player
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 539
  - 539
  has: uint valuePlayer = uint(int(_game.stake) + _game.balance);
  says: the payout adds the signed balance to the player's stake
  for:
  - what
- id: pay-house
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 548
  - 552
  has: houseProfit = houseProfit - _game.balance; int newHouseStake = int(houseStake) - _game.balance; assert(newHouseStake
    >= 0); houseStake = uint(newHouseStake);
  says: a negative signed balance raises the house stake by the same amount
  for:
  - justification
  - what
  - whose
- id: force-cancel
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 868
  - 885
  has: function serverCancelActiveGame(address _playerAddress, uint _gameId) public onlyServer { uint gameId = playerGameId[_playerAddress];
    Game storage game = gameIdGame[gameId]; require(gameId == _gameId); if (game.status == GameStatus.ACTIVE) {
    game.endInitiatedTime = block.timestamp; game.status = GameStatus.SERVER_INITIATED_END; LogServerRequestedEnd(msg.sender,
    gameId); } else if (game.status == GameStatus.PLAYER_INITIATED_END && game.roundId == 0) { closeGame(game, gameId,
    _playerAddress, ReasonEnded.REGULAR_ENDED, 0); payOut(game, _playerAddress); } else { revert(); } }
  says: serverCancelActiveGame is server-only, starts a signature-free end, or closes at balance 0 after a player
    cancel
  for:
  - what
- id: force-end
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 901
  - 911
  has: int newBalance = conflictRes.serverForceGameEnd( game.gameType, game.betNum, game.betValue, game.balance,
    game.stake, game.endInitiatedTime ); closeGame(game, gameId, _playerAddress, ReasonEnded.END_FORCED_BY_SERVER,
    newBalance); payOut(game, _playerAddress);
  says: the server's forced end settles on the stored game fields through the conflict contract
  for:
  - evidence-2
  - what
- id: conflict-default
  call: '0xb45f36f147efe16b4926e2d181a194f0b83fa4c3'
  fn: serverForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 0
  - 0
  - 0
  - 0
  - 10000000000000000
  - 0
  is: '-1000000000000000'
  says: for a game with no stored round data the conflict contract returns a balance of -0.001 ETH (a 0.001 ETH
    fine) for the server's forced end
  for:
  - evidence-2
  - justification
  - what
- id: timeout
  call: '0xb45f36f147efe16b4926e2d181a194f0b83fa4c3'
  fn: SERVER_TIMEOUT()(uint256)
  is: '21600'
  says: the conflict contract's timeout is 21,600 seconds (6 hours)
  for:
  - notes
- id: create
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 1130
  - 1131
  has: newGame.stake = msg.value; newGame.status = GameStatus.WAITING_FOR_SERVER;
  says: createGame stores only the stake and the waiting status
  for:
  - evidence-2
  - what
- id: accept
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 1180
  - 1190
  has: function acceptGame(address _playerAddress, uint _gameId, bytes32 _endHash) public onlyServer { uint gameId
    = playerGameId[_playerAddress]; Game storage game = gameIdGame[gameId]; require(_gameId == gameId); require(game.status
    == GameStatus.WAITING_FOR_SERVER); game.status = GameStatus.ACTIVE;
  says: acceptGame only sets the game status to active
  for:
  - evidence-2
  - what
- id: paused
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - action
  - evidence-3
  - what
- id: time-paused
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: timePaused()(uint256)
  is: '1527610355'
  says: it was paused at 1527610355 (2018-05-29)
  for:
  - evidence-3
  - what
- id: active
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: activeGames()(uint256)
  is: '0'
  says: no game is open at the block
  for:
  - evidence-3
  - what
- id: house-stake
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: houseStake()(uint256)
  is: '0'
  says: the house stake is 0 at the block
  for:
  - whose
- id: house-address
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: houseAddress()(address)
  is: '0x71be1ace87248f3950bdfc4c89b4b3eed059f6f3'
  says: the house address is 0x71be1ace
  for:
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: owner
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: owner()(address)
  is: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  says: the owner is 0x324ec942
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  min: 185
  says: 'the owner has sent transactions: it is live'
  for:
  - evidence-3
- id: unpause
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  data: '0x3f4ba83a'
  from: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: 0x
  says: the owner's unpause() succeeds at the block
  for:
  - action
  - evidence-3
  - what
- id: unpause-src
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 209
  - 213
  has: function unpause() public onlyOwner onlyPaused { paused = false; timePaused = 0; LogUnpause(); }
  says: only the owner can unpause
  for:
  - action
  - what
- id: server-address
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: serverAddress()(address)
  is: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  says: the server address is 0xcef260a5
  for:
  - notes
- id: server-fixed
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 386
  - 387
  has: gameIdCntr = _gameIdCntr; serverAddress = _serverAddress;
  says: the constructor sets the server address
  for:
  - justification
- id: no-upgrade
  selector: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - action
- id: withdraw-all
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 474
  - 479
  has: function withdrawAll() public onlyOwner onlyPausedSince(3 days) { houseProfit = 0; uint toTransfer = houseStake;
    houseStake = 0; owner.transfer(toTransfer); }
  says: while paused over 3 days the owner can withdraw the house stake to itself
  for:
  - justification
  - whose
- id: player-cancel
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 842
  - 860
  has: function playerCancelActiveGame(uint _gameId) public { address playerAddress = msg.sender;
  says: the player's cancel needs no signature
  for:
  - notes
- id: player-force
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 918
  - 937
  has: function playerForceGameEnd(uint _gameId) public { address playerAddress = msg.sender;
  says: the player's forced end needs no signature
  for:
  - notes
- id: server-answer
  source: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  file: GameChannel.sol
  lines:
  - 1046
  - 1058
  has: else if (game.status == GameStatus.ACTIVE || (game.status == GameStatus.PLAYER_INITIATED_END && game.roundId
    < _roundId)) { game.status = GameStatus.SERVER_INITIATED_END; game.endInitiatedTime = block.timestamp; game.roundId
    = _roundId; game.gameType = _gameType; game.betNum = _num; game.betValue = _value; game.balance = _balance;
  says: the server can answer a player's cancel with the player's signed conflict state
  for:
  - notes
- id: game-counter
  call: '0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e'
  fn: gameIdCntr()(uint256)
  is: '256'
  says: 256 game ids have been allocated
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c95d227a, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Dicether GameChannel 0xc95d227a: serverEndGame/serverEndGameConflict recheck the player''s signed
    losing state; real code voids it and a forced end after cancel pays a 0.001 ETH fine, so the house loses the
    signed losses. Paused since 2018 with no open game; the live owner can unpause; no update path; only the operator''s
    own winnings at stake, MEDIUM funds-loss. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the server's close of a player-signed losing state fails for real code and a forced end pays only the 0.001 ETH fine; MEDIUM funds-loss fits."
  claims: "4917a94c9a4163294a653162cc0a4a9281c306d192c8fd32f45057706b6b01f0"
related: []
---

## What happens

Players sign game states; the server submits the player's signature on chain to close at the signed balance. If the player's account takes real code, that fails; a forced end then settles at a 0.001 ETH fine, losing the signed losses. Paused since 2018 with no open game; the owner can unpause.

## Evidence

- [verify](https://etherscan.io/address/0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e#code) calls ecrecover and requires the expected address; the server's end functions pass the player's signature.
- [conflict contract](https://etherscan.io/address/0xB45f36F147efE16B4926E2D181A194f0B83FA4c3#code) returns -0.001 ETH for a forced end of a game with no stored round; serverForceGameEnd uses it.
- [The contract](https://etherscan.io/address/0xc95d227a1cf92b6fd156265aa8a3ca7c7de0f28e) is paused since 2018 with no open game and no ETH; owner 0x324ec942 can unpause.

## Reviewer notes

### Mechanism

verify (lines 658-670) splits the signature, calls ecrecover and requires the expected address. serverEndGame (lines 1213-1244, onlyServer) passes the player's address and signature to verifySig (lines 579-616) and regularEndGame (lines 1303-1330), closing at the signed balance; payOut (lines 533-558) pays the player stake + balance and moves the balance out of houseStake. serverEndGameConflict (lines 734-779, onlyServer) does the same for a conflict state. If the player's account has real code, ecrecover returns nothing and both calls revert. The server's remaining close is serverCancelActiveGame (lines 868-885) then, after the 21,600-second timeout, serverForceGameEnd (lines 892-912), which calls conflictRes.serverForceGameEnd on the stored fields; with no round stored (all zero) that returns -0.001 ETH, so the house gets a 0.001 ETH fine instead of the signed loss. serverAddress is set only in the constructor (line 387); no owner function changes verify. playerCancelActiveGame (lines 842-860) and playerForceGameEnd (lines 918-937) need no player signature. At the block: paused (timePaused 1527610355, 2018-05-29), activeGames 0, houseStake 0, 0 ETH; owner 0x324ec942 has no code, nonce 185, and unpause() succeeds from it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a player with real code: verify calls ecrecover directly (lines 667-668) and the bytecode has no ERC-1271 selector.
- Ruled out: a fix by the owner: no upgrade function; serverAddress is set only in the constructor (line 387); updateConflictResolution (lines 143-163) replaces only the conflict contract.
- Ruled out: a locked player stake: playerCancelActiveGame (lines 842-860) and playerForceGameEnd (lines 918-937) need no player signature.
- Ruled out: the player taking back the signed state without migrating: after playerCancelActiveGame the server can answer with serverEndGameConflict using the player's signature (lines 1046-1058).
- Ruled out: the server-key side: if the server account takes real code, the player's end calls fail, but the player's own force-end needs no signature and the owner can already withdraw the house stake (withdrawAll, lines 474-479).
- Ruled out: the amended text's vouch: only the player's own code could vouch for its signature where its code runs; the server's transaction does not run it and the player gains when the check fails.
- Ruled out: a fixed gas amount: ecrecover is called as a builtin with all gas (line 667).
- Ruled out: a path closed for good: the owner is a live account (nonce 185, no code) and its unpause() succeeds at the block.
- Ruled out: an implementation used only through proxies: the tool's facts read no proxy or upgradeable slot; the contract has a game counter of 256 and a live owner.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
