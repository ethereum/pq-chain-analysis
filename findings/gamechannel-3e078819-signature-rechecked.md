---
id: gamechannel-3e078819-signature-rechecked
format: 2
title: Dicether players lose server-signed winnings if the server key takes real code
status: confirmed
severity: CRITICAL
justification: The fixed server's signature is checked again at redemption; only its own code could vouch, which
  players cannot force.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e07881993c7542a6da9025550b54331474b21dd'
  name: GameChannel
  project: dicether
  code: verified
  code_url: https://etherscan.io/address/0x3e07881993c7542a6da9025550b54331474b21dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Keep server account 0xCef260a5 free of real code until a contract that can ask the server another way replaces
  this one.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 683
  - 685
  has: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address, "inv sig");
  says: verify recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: user-end
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 1285
  - 1308
  has: function userEndGame( uint32 _roundId, int _balance, bytes32 _serverHash, bytes32 _userHash, uint _gameId,
    address _contractAddress, bytes _serverSig ) public { verifySig( _roundId, 0, 0, 0, _balance, _serverHash, _userHash,
    _gameId, _contractAddress, _serverSig, serverAddress );
  says: userEndGame checks the server's signature over the state the player submits
  for:
  - evidence-1
  - justification
  - what
- id: conflict
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 855
  - 882
  has: function userEndGameConflict( uint32 _roundId, uint8 _gameType, uint _num, uint _value, int _balance, bytes32
    _serverHash, bytes32 _userHash, uint _gameId, address _contractAddress, bytes _serverSig, bytes32 _userSeed
    ) public { verifySig( _roundId, _gameType, _num, _value, _balance, _serverHash, _userHash, _gameId, _contractAddress,
    _serverSig, serverAddress );
  says: userEndGameConflict also checks the server's signature
  for:
  - evidence-1
  - justification
  - what
- id: force-end
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 975
  - 993
  has: function userForceGameEnd(uint _gameId) public { address userAddress = msg.sender; uint gameId = userGameId[userAddress];
    Game storage game = gameIdGame[gameId]; require(gameId == _gameId, "inv gameId"); require(game.status == GameStatus.USER_INITIATED_END,
    "inv status"); int newBalance = conflictRes.userForceGameEnd( game.gameType, game.betNum, game.betValue, game.balance,
    game.stake, game.endInitiatedTime );
  says: userForceGameEnd settles on the balance stored on chain
  for:
  - evidence-2
  - what
- id: stored
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 1039
  - 1046
  has: game.status = GameStatus.USER_INITIATED_END; game.endInitiatedTime = block.timestamp; game.roundId = _roundId;
    game.gameType = _gameType; game.betNum = _num; game.betValue = _value; game.balance = _balance;
  says: the stored balance is written in the conflict path that follows a valid signature
  for:
  - evidence-2
  - what
- id: cancel
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 902
  - 919
  has: function userCancelActiveGame(uint _gameId) public { address userAddress = msg.sender; uint gameId = userGameId[userAddress];
    Game storage game = gameIdGame[gameId]; require(gameId == _gameId, "inv gameId"); if (game.status == GameStatus.ACTIVE)
    { game.endInitiatedTime = block.timestamp; game.status = GameStatus.USER_INITIATED_END; emit LogUserRequestedEnd(msg.sender,
    gameId); } else if (game.status == GameStatus.SERVER_INITIATED_END && game.roundId == 0) { cancelActiveGame(game,
    gameId, userAddress); } else { revert(); } }
  says: userCancelActiveGame is the first step of the player's force-end path
  for:
  - what
- id: server-fixed
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  line: 436
  has: serverAddress = _serverAddress;
  says: the server address is set in the constructor
  for:
  - action
  - justification
- id: server-set
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: serverAddress()(address)
  is: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  says: the server address at the block
  for:
  - action
- id: server-eoa
  code: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  is: empty
  says: the server account has no code at the block
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151 text: ecrecover fails for real-code accounts unless their code vouches'
  for:
  - justification
  - what
- id: paused
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: active
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: activeGames()(uint256)
  is: '0'
  says: no game is open at the block
  for:
  - what
- id: owner
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: owner()(address)
  is: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  says: the owner at the block is the admin address
  for:
  - what
- id: owner-eoa
  code: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: '185'
  says: the owner account has sent 185 transactions
  for:
  - what
- id: unpause
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 256
  - 260
  has: function unpause() public onlyOwner onlyPaused onlyActivated { paused = false; timePaused = 0; emit LogUnpause();
    }
  says: unpause is onlyOwner, only while paused and activated
  for:
  - what
- id: activated
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: activated()(bool)
  is: true
  says: the contract is activated at the block
  for:
  - what
- id: add-stake
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 506
  - 508
  has: function addHouseStake() public payable onlyOwner { houseStake = houseStake.add(msg.value); }
  says: the owner can add house stake in a payable call
  for:
  - notes
- id: team
  ref: https://github.com/dicether/contracts/blob/bf89cccdb859bcc83da716ca6337e80aafd2e323/contracts/GameChannelBase.sol
  says: Dicether's own repository holds this contract's code, authored by dicether
  for:
  - project
- id: project-source
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  line: 444
  has: keccak256("Dicether"),
  says: the contract's verified source signs its messages under the domain name Dicether
  for:
  - project
- id: no-1271
  bytecode: '0x3e07881993c7542a6da9025550b54331474b21dd'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: games
  call: '0x3e07881993c7542a6da9025550b54331474b21dd'
  fn: gameIdCntr()(uint256)
  is: '638'
  says: 638 game ids have been handed out, so the contract was used
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e07881993c7542a6da9025550b54331474b21dd'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: res-timeout
  call: '0xc4b0815ad97e335772d4d4db259a6508adfd76e2'
  fn: serverForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 1
  - 50
  - '10000000000000'
  - 0
  - '10000000000000000'
  - 1794965879
  reverts_with: too low timeout
  says: the conflict contract refuses a server force-end one hour after it starts
  for:
  - notes
- id: server-end
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 1244
  - 1272
  has: function serverEndGame( uint32 _roundId, int _balance, bytes32 _serverHash, bytes32 _userHash, uint _gameId,
    address _contractAddress, address _userAddress, bytes _userSig ) public onlyServer { verifySig( _roundId, 0,
    0, 0, _balance, _serverHash, _userHash, _gameId, _contractAddress, _userSig, _userAddress );
  says: serverEndGame checks the user's signature against the user address
  for:
  - notes
- id: server-end-conflict
  source: '0x3e07881993c7542a6da9025550b54331474b21dd'
  file: GameChannel.sol
  lines:
  - 794
  - 839
  has: function serverEndGameConflict( uint32 _roundId, uint8 _gameType, uint _num, uint _value, int _balance, bytes32
    _serverHash, bytes32 _userHash, uint _gameId, address _contractAddress, bytes _userSig, address _userAddress,
    bytes32 _serverSeed, bytes32 _userSeed ) public onlyServer { verifySig(
  says: serverEndGameConflict checks the user's signature against the user address
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e078819, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Dicether GameChannel 0x3e078819 lets players redeem server-signed states; a fixed server key with
    real code voids the recovery and a force-end pays only the stored state, so players lose signed winnings. No
    setter/upgrade; paused with no open game and a live owner who can unpause; CRITICAL funds-loss. The server cannot
    already take back without migrating: serverForceGameEnd needs SERVER_INITIATED_END and a timeout, and the conflict
    contract''s isValidBet works, so the player can answer with userEndGameConflict. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show Dicether GameChannel requires the fixed server's ECDSA at redemption and players lose signed winnings if it has real code; CRITICAL funds-loss fits."
  claims: "5fbdb8a6d0bb41190cbacd923a46b9da653680a8159c1f47725c148cfb9e27f6"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signature and conflict-path checks re-run ok, and the project claim (dicether) is now backed by a re-run source check: the verified GameChannel.sol signs its messages under the domain name Dicether, not only the prior ref."
  claims: "482db5ae85221874ddd18c8a1f0c79bf7d9e0313bafc8d14e046aebfc74e3beb"
related: []
---

## What happens

Players play off chain on game states the server signs and redeem them on chain. If the server account takes real code, those states stop verifying; a player can only force-end on the stored state and loses the signed winnings. The contract is paused with no game open; its owner can unpause it.

## Evidence

- [verify](https://etherscan.io/address/0x3e07881993c7542a6da9025550b54331474b21dd#code) recovers the signer with ecrecover and requires it to equal the server address.
- [userForceGameEnd](https://etherscan.io/address/0x3e07881993c7542a6da9025550b54331474b21dd#code) settles on the balance stored on chain, which only a signed conflict state updates.

## Reviewer notes

### Mechanism

userEndGame (GameChannel.sol 1285-1311) and userEndGameConflict (GameChannel.sol 855-895) verify the server's signature over the game state through verifySig and verify (GameChannel.sol 675-686): ecrecover, then require(addressRecover == _address). serverAddress is written only in the constructor (line 436); the contract is not a proxy and no function sets it. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so both calls revert for a server account with real code. The player's remaining exit is userCancelActiveGame then userForceGameEnd (lines 902-993), which pays from game.balance; game.balance is written only in the conflict paths after a valid signature (lines 1045 and 1109), so off-chain winnings in server-signed states are lost. At the block the contract is paused, activeGames is 0 and it holds no ETH; the owner is a live EOA (nonce 185) and can unpause (line 256) and add house stake (line 506).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: verify is pure and only recovers with ecrecover and compares the address (lines 683-685); the runtime code has no ERC-1271 selector.
- Ruled out: a function that replaces the server key: serverAddress is assigned only at line 436; the contract is not a proxy and has no upgrade function.
- Ruled out: the server taking back without migrating: serverCancelActiveGame sets SERVER_INITIATED_END, but the conflict contract's serverForceGameEnd reverts 'too low timeout' until the timeout passes, and during it the player can answer with the server-signed state via userEndGameConflict.
- Ruled out: the reverse direction: a player who takes real code voids the player's signatures the server holds (serverEndGame 1244-1272, serverEndGameConflict 794-839); the player's own userEndGame path with the server's signature stays open, so that direction leaves only the operator's settlement at stake.
- Ruled out: the amended vouch and warm signer: the player sends the redemption transaction and cannot make the server's account run its code to vouch; the server gains when the check fails.
- Ruled out: updateConflictResolution: the owner can replace the conflict-resolution contract, but the signature check stays in this contract.
- Ruled out: dormant path: paused and no open game at the block, but the owner is a live EOA (nonce 185) and can unpause (onlyOwner onlyPaused onlyActivated, activated true) and add house stake, so the path is not closed for good.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: team name backed by a re-run check (#4199).
