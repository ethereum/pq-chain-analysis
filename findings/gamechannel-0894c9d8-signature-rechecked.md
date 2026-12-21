---
id: gamechannel-0894c9d8-signature-rechecked
format: 2
title: Dicether house loses signed winnings if a player's account takes real code
status: confirmed
severity: MEDIUM
justification: A player taking real code voids the signed losing state; the server cannot settle it and the house
  loses the winnings.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  name: GameChannel
  project: dicether
  code: verified
  code_url: https://etherscan.io/address/0x0894c9d8e4832285458e7a311bb8d744d0d686f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: funds-loss
action: Pause new games and deploy a new GameChannel that asks accounts with code for an ERC-1271 signature.
evidence_level: source
checks:
- id: recover
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 860
  - 862
  has: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address, "inv sig");
  says: verify recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: verify-src
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 852
  - 863
  has: function verify(
  says: verify is a pure check with no ERC-1271 call or code-size branch
  for:
  - evidence-1
- id: server-end
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1466
  - 1480
  has: _userSig, _userAddress
  says: serverEndGame passes the player's signature and user address to verifySig
  for:
  - what
- id: server-conf
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 976
  - 1006
  has: _userSig, _userAddress
  says: serverEndGameConflict passes the player's signature and user address to verifySig
  for:
  - evidence-2
  - justification
  - what
- id: server-conf-impl
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1292
  - 1305
  has: game.balance = _balance;
  says: the server's conflict path stores the signed state and balance
  for:
  - evidence-2
  - what
- id: end-conflict
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1292
  - 1294
  has: endGameConflict(game, gameId, _userAddress);
  says: at the same round the server closes the conflict through the conflict contract
  for:
  - evidence-2
  - what
- id: user-conf-impl
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1231
  - 1242
  has: game.status = GameStatus.USER_INITIATED_END;
  says: a player's server-signed state is stored as USER_INITIATED_END with its balance
  for:
  - what
- id: server-force-src
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1153
  - 1162
  has: require(game.status == GameStatus.ACTIVE, "inv status");
  says: serverForceGameEnd closes only an active game, at any balance with no signature
  for:
  - what
- id: server-force-ok
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: serverForceGameEnd(address,uint256,int256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 37
  - '-501000000000'
  from: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  override:
    '0x0894c9d8e4832285458e7a311bb8d744d0d686f3':
      stateDiff:
        '0x1120e10407cab1193d7c5139d9aae5536deb3d83e855f25f8e42f811c01f56f7': '0x0000000000000000000000000000000000000000000000000000000000000025'
  is: 0x
  says: the server closes active game 37 at -stake with no signature
  for:
  - notes
- id: server-force-revert
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: serverForceGameEnd(address,uint256,int256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 101
  - '-1000000000000'
  from: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  override:
    '0x0894c9d8e4832285458e7a311bb8d744d0d686f3':
      stateDiff:
        '0x1120e10407cab1193d7c5139d9aae5536deb3d83e855f25f8e42f811c01f56f7': '0x0000000000000000000000000000000000000000000000000000000000000065'
  reverts_with: inv status
  says: serverForceGameEnd reverts on game 101 in USER_INITIATED_END
  for:
  - justification
  - what
- id: force-end-revert
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: userForceGameEnd(uint256)()
  args:
  - 101
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x0894c9d8e4832285458e7a311bb8d744d0d686f3':
      stateDiff:
        '0x1120e10407cab1193d7c5139d9aae5536deb3d83e855f25f8e42f811c01f56f7': '0x0000000000000000000000000000000000000000000000000000000000000065'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f006e': '0x0000000000000000000000000001020000000000000000000000e8d4a5100002'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f006f': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f0070': '0x00000000000000000000000000000000000000000000000000005af3107a4000'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f0071': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f0072': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f0073': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x8ec6142056b2f9aa7ec04e2afaeb673721b02d3ae1d6a5407e5ac2e6058f0074': '0x000000000000000000000000000000000000000000000000000000006aedcd47'
  reverts: true
  says: the player's force-end reverts on a valid stored state
  for:
  - justification
  - what
- id: cr-force
  call: '0x3e8096890701c52529e075e02588b3a9e69ba631'
  fn: userForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 2
  - 1
  - '100000000000000'
  - 0
  - '1000000000000'
  - 1793969479
  is: '1000510000000000'
  says: the conflict contract returns a balance of 1e15 for that stored state
  for:
  - what
- id: cr-max
  call: '0x3e8096890701c52529e075e02588b3a9e69ba631'
  fn: maxBalance()(int256)
  is: '100000000000000'
  says: the conflict contract's max balance is 1e14
  for:
  - what
- id: payout
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 774
  - 777
  has: houseStake = newHouseStake.castToUint();
  says: the payout moves the balance against the house stake
  for:
  - what
- id: active
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: activeGames()(uint256)
  is: '8'
  says: 8 games are not ended
  for:
  - evidence-3
  - what
  - whose
- id: gameid
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdCntr()(uint256)
  is: '104'
  says: 'the next game id is 104: 103 games were created'
  for:
  - evidence-3
  - what
- id: game-27
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 27
  is:
  - 3
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1604918562
  says: game 27 is in SERVER_INITIATED_END with no bet stored
  for:
  - whose
- id: game-37
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 37
  is:
  - 1
  - '501000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  says: game 37 is active with stake 501000000000 and round 0
  for:
  - whose
- id: game-40
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 40
  is:
  - 3
  - '950000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1604940126
  says: game 40 is in SERVER_INITIATED_END with no bet stored
  for:
  - whose
- id: game-48
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 48
  is:
  - 3
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1605003293
  says: game 48 is in SERVER_INITIATED_END with no bet stored
  for:
  - whose
- id: game-76
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 76
  is:
  - 1
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  says: game 76 is active with stake 1000000000000 and round 0
  for:
  - whose
- id: game-100
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 100
  is:
  - 1
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  says: game 100 is active with stake 1000000000000 and round 0
  for:
  - whose
- id: game-101
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 101
  is:
  - 2
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1606938223
  says: game 101 is in USER_INITIATED_END with no bet stored
  for:
  - whose
- id: game-103
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: gameIdGame(uint256)(uint8,uint128,uint8,uint32,uint256,uint256,int256,bytes32,bytes32,uint256)
  args:
  - 103
  is:
  - 2
  - '1000000000000'
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1606335181
  says: game 103 is in USER_INITIATED_END with no bet stored
  for:
  - evidence-3
  - what
  - whose
- id: paused
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: activated
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: activated()(bool)
  is: true
  says: the contract is activated
  for:
  - what
- id: server-key
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: serverAddress()(address)
  is: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  says: the server key is 0x8bea174f
  for:
  - evidence-3
- id: server-code
  code: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  is: empty
  says: the server key has no code at the block
  for:
  - evidence-3
- id: server-nonce
  nonce: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  is: '319'
  says: 'the server key has sent 319 transactions: it is live'
  for:
  - evidence-3
- id: owner
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: owner()(address)
  is: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  says: the owner is 0xa5016174
  for:
  - notes
- id: owner-code
  code: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: '393'
  says: 'the owner has sent 393 transactions: it is live'
  for:
  - notes
- id: house-stake
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: houseStake()(uint256)
  is: '100170360400000'
  says: the house stake is 1,001,703.604 HXB
  for:
  - justification
  - whose
- id: token-bal
  call: '0x9bb6fd000109e24eb38b0deb806382ff9247e478'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  is: '107621360400000'
  says: the contract holds 1,076,213.604 HXB
  for:
  - evidence-3
  - whose
- id: last-profit
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: lastProfitTransferTimestamp()(uint256)
  is: '1604694969'
  says: the last profit transfer was on 2020-11-06
  for:
  - notes
- id: team
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  line: 1361
  has: '@author dicether'
  says: the source names dicether as its author
  for:
  - project
- id: domain
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  line: 611
  has: keccak256("Dicether"),
  says: the signing domain is named Dicether
  for:
  - project
- id: create-paused
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 1399
  - 1409
  has: onlyNotPaused
  says: createGame runs only while the contract is not paused
  for:
  - action
- id: pause-owner
  call: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: pause()()
  from: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: 0x
  says: the owner can pause the contract at the block
  for:
  - action
- id: no-1271
  bytecode: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - action
  - evidence-1
- id: no-upgrade
  selector: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function is in the code
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code
  for:
  - justification
  - what
- id: min-stake
  call: '0x3e8096890701c52529e075e02588b3a9e69ba631'
  fn: minHouseStake(uint256)(uint256)
  args:
  - 9
  is: '100000000000000'
  says: minHouseStake(9) is 1e14, below the house stake
  for:
  - notes
- id: conflict-update
  source: '0x0894c9d8e4832285458e7a311bb8d744d0d686f3'
  file: GameChannel.sol
  lines:
  - 153
  - 177
  has: function updateConflictResolution(address _newConflictResAddress) public onlyOwner
  says: the owner can replace the conflict-resolution contract after a 3-day timelock
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0894c9d8, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Dicether GameChannel 0x0894c9d8: serverEndGame/serverEndGameConflict recheck a player''s signed losing
    state; a player with real code voids it and the house loses signed winnings, MEDIUM funds-loss. serverForceGameEnd
    can already close an ACTIVE game at any balance without a signature, so the server-signed direction is a migration
    notice, not this card; userForceGameEnd reverts on a valid stored state due to the maxBalance assert. Refuter
    agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show Dicether GameChannel settles a player's signed conflict state with ecrecover and a player with real code voids it, locking the game; MEDIUM funds-loss fits."
  claims: "5ea6a2524b0a12b553de3a97d9e4c1e8b10d8edcf77c96e53a5c62f7842a27ce"
related: []
---

## What happens

Players sign game states off chain; the server settles with the signed state on chain. If a player's account takes real code, ecrecover returns nothing, so the server cannot settle a conflict with a bet; the game locks and the house loses its winnings. Dormant since 2020, not paused, 8 games open.

## Evidence

- [verify](https://etherscan.io/address/0x0894c9d8e4832285458e7a311bb8d744d0d686f3#code) recovers the signer with ecrecover and requires it to equal the expected address.
- [serverEndGameConflict](https://etherscan.io/address/0x0894c9d8e4832285458e7a311bb8d744d0d686f3#code) checks the player's signature against the user address the server passes, then closes or stores the state.
- [The contract](https://etherscan.io/address/0x0894c9d8e4832285458e7a311bb8d744d0d686f3#code) holds 1,076,213.604 HXB, has 8 games open and none created since 2020; the server key is a live account with no code.

## Reviewer notes

### Mechanism

verify (GameChannel.sol 852-863) splits the signature, calls ecrecover and requires the result to equal the expected address. serverEndGame (1453-1481) and serverEndGameConflict (976-1021) pass the player's signature and _userAddress to verifySig, so the server settles or closes a conflict only with the player's signature. A player signs each off-chain game state; the server holds the latest and uses it on chain. If the player's account has real code, EIP-8151 makes ecrecover return nothing, so those calls revert ("inv sig"). In an active game the server can instead close at the same balance with serverForceGameEnd (1133-1163), which needs no signature; but in a game the player already moved to USER_INITIATED_END with an older server-signed state (userEndGameConflictImpl 1231-1243), serverForceGameEnd reverts ("inv status") and the player's userForceGameEnd (1169-1187) reverts too: conflictRes.userForceGameEnd returns 1e15, above conflictRes.maxBalance() 1e14, failing the assert in payOut (764). The game stays USER_INITIATED_END: the player's stake is stuck and the house cannot collect the loss the player signed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the server's own signature (userEndGame, userEndGameConflict): the server can already close any active game at any balance without a signature (serverForceGameEnd, checked on game 37), so the signer can take back what the player relies on without migrating; the fixed server key is a migration notice beside this card.
- Ruled out: ERC-1271: verify is a raw ecrecover compare (852-863) and selector 0x1626ba7e is absent from the code.
- Ruled out: a proxy or upgrade path: no DELEGATECALL and no upgrade selector; serverAddress is written only in the constructor (603).
- Ruled out: the path closed for good: paused is false, activated is true, the owner (nonce 393) and server key (nonce 319) are live EOAs, and houseStake is above minHouseStake, so createGame can run again.
- Ruled out: a loss in an active game: serverForceGameEnd closes an active game at any balance with no signature (checked on game 37), so only a game in USER_INITIATED_END is exposed.
- Ruled out: a live loss at the block: all 8 open games have roundId 0 and no stored bet; the last game is from 2020.
- Ruled out: the player's own force-end: it reverts on a valid stored state because conflictRes.userForceGameEnd returns 1e15 above maxBalance 1e14, failing the assert in payOut.
- Ruled out: a fixed gas amount or sender gas limit: verify forwards all gas to ecrecover; the dossier has no replay.
- Ruled out: an owner rescue that fixes the signature check: updateConflictResolution (onlyOwner) can unstick a game by replacing the conflict contract, but the ecrecover check and serverAddress stay here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
