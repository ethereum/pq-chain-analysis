---
id: gamechannel-eb6f4ec3-signature-rechecked
format: 2
title: Server loses player-signed losses if a player's account takes real code
status: confirmed
severity: MEDIUM
justification: 'No update path: a player''s account with real code voids its signed losses; only the operator''s
  winnings are at stake.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  name: GameChannel
  code: verified
  code_url: https://etherscan.io/address/0xeb6f4ec38a347110941e86e691c2ca03e271df3b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Keep this channel closed; deploy a new contract that checks players whose accounts have real code through
  ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 669
  - 680
  has: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address, "inv sig");
  says: verify recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: server-doc
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 1223
  - 1227
  has: accepted current game session state.
  says: the server ends a game on a state the user and house accepted
  for:
  - what
- id: server-end
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 1247
  - 1264
  has: onlyServer { verifySig( _roundId, 0, 0, 0, _balance, _serverHash, _userHash, _gameId, _contractAddress, _userSig,
    _userAddress ); regularEndGame(_userAddress, _roundId, _balance, _gameId, _contractAddress);
  says: serverEndGame is onlyServer, checks the player's signature against the named player address, and closes
    the game at the signed balance
  for:
  - evidence-1
  - justification
  - what
- id: server-conflict
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 802
  - 831
  has: onlyServer { verifySig( _roundId, _gameType, _num, _value, _balance, _serverHash, _userHash, _gameId, _contractAddress,
    _userSig, _userAddress ); serverEndGameConflictImpl(
  says: serverEndGameConflict is onlyServer, checks the player's signature against the named player address, and
    stores or ends the signed state
  for:
  - evidence-1
  - justification
  - what
- id: regular-end
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 1340
  - 1363
  has: require(game.status == GameStatus.ACTIVE, "inv status"); assert(_contractAddress == address(this)); closeGame(game,
    gameId, _roundId, _userAddress, ReasonEnded.REGULAR_ENDED, _balance);
  says: regularEndGame closes the game at the signed balance only while the game is active
  for:
  - what
- id: pay-out
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 580
  - 604
  has: uint valueUser = stakeInt.add(_balance).castToUint(); pendingReturns[_userAddress] += valueUser;
  says: payOut pays the player the stake plus the signed balance
  for:
  - what
- id: house-gets
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 594
  - 597
  has: houseProfit = houseProfit.sub(_balance); int newHouseStake = houseStakeInt.sub(_balance); houseStake = newHouseStake.castToUint();
  says: a negative signed balance (the player's loss) adds to houseProfit and houseStake
  for:
  - justification
  - what
- id: server-cancel
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 920
  - 936
  has: function serverCancelActiveGame(address _userAddress, uint _gameId) public onlyServer { uint gameId = userGameId[_userAddress];
    Game storage game = gameIdGame[gameId]; require(gameId == _gameId, "inv gameId"); if (game.status == GameStatus.ACTIVE)
    { game.endInitiatedTime = block.timestamp; game.status = GameStatus.SERVER_INITIATED_END;
  says: serverCancelActiveGame lets the server start an end of an active game without a signature
  for:
  - evidence-2
  - what
- id: force-end
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 943
  - 962
  has: int newBalance = conflictRes.serverForceGameEnd( game.gameType, game.betNum, game.betValue, game.balance,
    game.stake, game.endInitiatedTime );
  says: serverForceGameEnd closes through conflictRes.serverForceGameEnd with the stored game fields
  for:
  - evidence-2
  - justification
  - what
- id: force-end-call
  call: '0xd72f1d4339d7a29b60f6cd27883e41e33361781c'
  fn: serverForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 0
  - 0
  - 0
  - 0
  - 10000000000000000
  - 1540456062
  is: -1000000000000000
  says: the conflict contract's forced end for a game with no stored bet returns the negative not-ended fine
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns no address when the recovered account has real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  has: 1626ba7e
  absent: true
  says: the runtime has no ERC-1271 selector
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo selector
  for:
  - action
  - justification
- id: paused
  call: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - action
  - what
- id: time-paused
  call: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  fn: timePaused()(uint256)
  is: 1540456062
  says: the pause time is 1540456062 (2018-10-25)
  for:
  - what
- id: active-games
  call: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  fn: activeGames()(uint256)
  is: 0
  says: no game is open at the block
  for:
  - what
- id: owner
  call: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  fn: owner()(address)
  is: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  says: the owner at the block is 0x324ec9421c051d1ec1855ef6fe49263c02b35c77
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  min: 185
  says: the owner has sent at least 185 transactions
  for:
  - what
- id: unpause
  call: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  data: '0x3f4ba83a'
  from: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: 0x
  says: the owner's unpause() succeeds at the block
  for:
  - action
  - what
- id: add-house-stake
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 500
  - 502
  has: function addHouseStake() public payable onlyOwner { houseStake = houseStake.add(msg.value);
  says: the owner can add house stake through the payable onlyOwner addHouseStake
  for:
  - notes
- id: server-fixed
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  line: 438
  has: serverAddress = _serverAddress;
  says: the constructor sets serverAddress
  for:
  - notes
- id: user-cancel
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 895
  - 912
  has: function userCancelActiveGame(uint _gameId) public { address userAddress = msg.sender; uint gameId = userGameId[userAddress];
    Game storage game = gameIdGame[gameId]; require(gameId == _gameId, "inv gameId"); if (game.status == GameStatus.ACTIVE)
    { game.endInitiatedTime = block.timestamp; game.status = GameStatus.USER_INITIATED_END;
  says: userCancelActiveGame leaves an active game in USER_INITIATED_END
  for:
  - notes
- id: server-conflict-impl
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 1091
  - 1106
  has: game.status = GameStatus.SERVER_INITIATED_END; game.endInitiatedTime = block.timestamp; game.roundId = _roundId;
    game.gameType = _gameType; game.betNum = _num; game.betValue = _value; game.balance = _balance;
  says: a server conflict end stores the player's signed balance and sets SERVER_INITIATED_END
  for:
  - notes
- id: update-conflict
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 188
  - 208
  has: function updateConflictResolution(address _newConflictResAddress) public onlyOwner { newConflictRes = _newConflictResAddress;
    updateTime = block.timestamp;
  says: the owner can replace the conflict-resolution contract, not the signature check
  for:
  - notes
- id: destroy
  source: '0xeb6f4ec38a347110941e86e691c2ca03e271df3b'
  file: GameChannel.sol
  lines:
  - 270
  - 272
  has: function destroy() public onlyOwner onlyPausedSince(TIMEOUT_DESTROY) { selfdestruct(owner);
  says: the owner can destroy the contract after 20 days paused
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb6f4ec3, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: kept: GameChannel (verified source): onlyServer serverEndGame and serverEndGameConflict re-check
    the player''s off-chain signed round on chain after the server acted on it; a player whose account takes real
    code makes the recovery return nothing, so the server''s signed losses cannot be settled. Dormant but reopenable
    by its live owner 0x324ec942 (unpause succeeds, addHouseStake can fund it); the operator''s own winnings are
    at stake, not users'' funds, and no update path exists. MEDIUM PQ-15, liveness. Fix: upgrade or replace the
    contract, or have the server settle while the player''s signature still recovers. Refuter agreed; confirmed
    (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: serverEndGame/serverEndGameConflict re-check the player's off-chain signature via ecrecover (verify, lines 669-680), the signature-free close pays only the not-ended fine, no ERC-1271 or upgrade path exists, and the path is dormant but reopenable by the live owner."
  claims: "83ee64645ec989e1a6e476015529dbda6ddd5629369b2992956d375a0a43e872"
related: []
---

## What happens

The server settles a game from the player's signed off-chain round, checking it on chain. With real code at the player, ecrecover returns nothing, settlement reverts and the server loses its signed winnings; an EIP-7702 delegation still works. Paused since 2018, no game open; the owner can unpause.

## Evidence

- [serverEndGame and serverEndGameConflict](https://etherscan.io/address/0xeb6f4ec38a347110941e86e691c2ca03e271df3b#code) recover the player's signed round with ecrecover and require it to equal the player's address.
- [serverForceGameEnd](https://etherscan.io/address/0xeb6f4ec38a347110941e86e691c2ca03e271df3b#code) closes a game without the player's signature through the conflict contract's forced balance, not the signed balance.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns no address when the recovered account has real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

serverEndGame (lines 1237-1265) and serverEndGameConflict (lines 787-832) are onlyServer. Both pass the player's signature and _userAddress to verifySig (lines 625-661), which hashes the round and calls verify (lines 669-680): ecrecover and require(addressRecover == _address, "inv sig"). The player signed the round off chain; the server ran the game. serverEndGame closes an ACTIVE game at the signed _balance (regularEndGame, lines 1340-1363); serverEndGameConflict stores it (lines 1091-1106). payOut (lines 580-604) pays the player stake + balance and credits the house with -balance, so a negative balance is the server's winnings. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so both calls revert. The signature-free close, serverCancelActiveGame (lines 920-936) then serverForceGameEnd (lines 943-962) after the timeout, pays conflictRes.serverForceGameEnd with the stored game fields, 0 for a regular game: the not-ended fine, not the signed balance. No update path: verify is pure, there is no upgradeTo selector, and the owner can replace only the conflict-resolution contract (lines 188-208). At the block paused since timePaused 1540456062 (2018-10-25), activeGames 0, and the owner 0x324ec9421c051d1ec1855ef6fe49263c02b35c77 is live: unpause() succeeds and addHouseStake (lines 500-502) reopens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: verify is a pure ecrecover compare and the runtime has no ERC-1271 selector.
- Ruled out: A fixed gas amount: verify calls ecrecover with no gas argument.
- Ruled out: Taking the loss back without migrating: userCancelActiveGame sets USER_INITIATED_END (lines 895-912); the server can still push the player's signed bet round through serverEndGameConflict (lines 1091-1106).
- Ruled out: A signature-free close at the signed balance: serverCancelActiveGame (lines 920-936) and serverForceGameEnd (lines 943-962) close at the conflict contract's forced balance, the not-ended fine for a regular game.
- Ruled out: An update path: verify is pure, there is no upgradeTo selector, and the owner's functions (conflictRes update lines 188-208, pause/unpause, destroy lines 270-272) do not touch it.
- Ruled out: Closed for good: paused since 2018 with no game open, but the owner 0x324ec9421c051d1ec1855ef6fe49263c02b35c77 is live (nonce 185); unpause() succeeds and addHouseStake (lines 500-502) reopens.
- Ruled out: The server's own signature (createGame and userEndGame* compare with the constructor-set serverAddress, lines 438, 874, 1300, 1328): a separate issue, not this card.
- Ruled out: The amended EIP-8151: only the signer's own account can make its signature count, in the transaction that checks it; the player gains when the check fails.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
