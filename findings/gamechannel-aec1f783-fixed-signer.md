---
id: gamechannel-aec1f783-fixed-signer
format: 2
title: Dicether game channel stops if its fixed server key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, players lose new games and their signed exit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  name: GameChannel
  project: dicether
  code: verified
  code_url: https://etherscan.io/address/0xaec1f783b29aab2727d7c374aa55483fe299fefa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 36
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep server key 0xcef260a5 free of real code (an EIP-7702 delegation works), or deploy a new GameChannel
  with a new key first.
evidence_level: source
checks:
- id: recover
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 686
  - 687
  has: ecrecover(_hash, v, r, s)
  says: verify recovers the signer with ecrecover and requires the expected address
  for:
  - evidence-1
  - justification
  - what
- id: create-sig
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  line: 1339
  has: verify(hash, _serverSig, serverAddress);
  says: createGame's signature must recover to serverAddress
  for:
  - evidence-1
  - justification
  - what
- id: create-gate
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 1204
  - 1209
  has: onlyNotPaused
  says: createGame runs only when not paused
  for:
  - notes
- id: user-end
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 1300
  - 1311
  has: serverAddress
  says: userEndGame requires a state signed by serverAddress
  for:
  - evidence-1
  - what
- id: user-conf
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 872
  - 883
  has: serverAddress
  says: userEndGameConflict requires a state signed by serverAddress
  for:
  - evidence-1
  - what
- id: set-server
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  line: 438
  has: serverAddress = _serverAddress;
  says: the constructor sets the server key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-src
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 249
  - 262
  has: timePaused = block.timestamp;
  says: pause() records its time; unpause() resets it to 0
  for:
  - what
- id: srv-force
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 952
  - 973
  has: function serverForceGameEnd(address payable _userAddress, uint _gameId) public onlyServer {
  says: the server closes a game it began to end, with no signature
  for:
  - action
- id: destroy-src
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  lines:
  - 272
  - 274
  has: selfdestruct(owner);
  says: after 20 days paused the owner can selfdestruct, sweeping the balance
  for:
  - notes
- id: domain
  source: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  file: GameChannel.sol
  line: 446
  has: keccak256("Dicether"),
  says: the signing domain is named Dicether
  for:
  - project
  - what
- id: server
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: serverAddress()(address)
  is: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  says: the server key is 0xcef260a5
  for:
  - action
  - justification
  - what
- id: server-code
  code: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  is: empty
  says: the server key has no code at the block
  for:
  - evidence-3
  - justification
- id: server-nonce
  nonce: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  min: 12063
  says: 'the server key has sent transactions: it is live'
  for:
  - evidence-3
- id: paused
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - what
- id: time-paused
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: timePaused()(uint256)
  is: '1645375326'
  says: it was paused at 1645375326 (2022-02-20)
  for:
  - what
- id: active
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: activeGames()(uint256)
  is: '1'
  says: one game is active
  for:
  - what
- id: game
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0x83e256dc000000000000000000000000000000000000000000000000000000000000146f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: game 5231 is active with a 0.01 ETH stake and no conflict started
  for:
  - evidence-2
  - what
  - whose
- id: ugid
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: userGameId(address)(uint256)
  args:
  - '0xbfdec69ea4af0b0a3c86b00e71397d253c47b6f7'
  is: '5231'
  says: game 5231 belongs to player 0xbfdec69e
  for:
  - evidence-2
  - whose
- id: create-tx
  tx: '0xa9b023e443fbb129fed1e7ab5dbc7b196e7c3437e99431e62b21a310598fb7f6'
  to: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  ok: true
  says: the player's createGame for game 5231 succeeded
  for:
  - evidence-2
- id: create-log
  logs: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  topic: '0xd25faca801440882fa5d7c7f70b072a2ad89621e277ee0b6f9923ccac48411b1'
  from: 14026194
  to: 14026194
  count: 1
  says: one LogGameCreated at block 14,026,194 (2022-01-18)
  for:
  - evidence-2
- id: house
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: houseStake()(uint256)
  is: '10000000000000000'
  says: the house stake is 0.01 ETH
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH
  for:
  - whose
- id: owner
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  fn: owner()(address)
  is: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  says: the owner is 0x324ec942
  for:
  - evidence-3
- id: unpause
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0x3f4ba83a'
  from: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: 0x
  says: the owner's unpause() succeeds at the block
  for:
  - evidence-3
- id: unpause-dead
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0x3f4ba83a'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: unpause() from any other caller reverts
  for:
  - evidence-3
- id: srv-cancel
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0xa8182cd3000000000000000000000000bfdec69ea4af0b0a3c86b00e71397d253c47b6f7000000000000000000000000000000000000000000000000000000000000146f'
  from: '0xcef260a5fed7a896bbe07b933b3a5c17aec094d8'
  is: 0x
  says: the server's serverCancelActiveGame for game 5231 succeeds
  for:
  - action
  - evidence-3
- id: usr-cancel
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0x9b29f133000000000000000000000000000000000000000000000000000000000000146f'
  from: '0xbfdec69ea4af0b0a3c86b00e71397d253c47b6f7'
  is: 0x
  says: the player's userCancelActiveGame for game 5231 succeeds
  for:
  - what
- id: destroy
  call: '0xaec1f783b29aab2727d7c374aa55483fe299fefa'
  data: '0x83197ef0'
  from: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
  is: 0x
  says: the owner's destroy() succeeds at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: "who-sends"
  source: "0xaec1f783b29aab2727d7c374aa55483fe299fefa"
  file: "GameChannel.sol"
  line: 1217
  has: "verifyCreateSig(msg.sender, _previousGameId, _createBefore, _serverEndHash, _serverSig);"
  says: "createGame acts for its sender: players send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  source: "0xaec1f783b29aab2727d7c374aa55483fe299fefa"
  file: "GameChannel.sol"
  line: 985
  has: "require(game.status == GameStatus.USER_INITIATED_END, \"inv status\");"
  says: "after the timeout the player closes its game by its own call, with no signature: userForceGameEnd"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aec1f783, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''pays signed ends only on ECDSA signatures of server key'' is false: serverEndGame (lines
    1248-1276, the regular end) and serverEndGameConflict (796-841) pay signed ends on the player''s signature,
    with the server only as msg.sender. Fix: ''This Dicether game channel opens games, and lets players end them
    with a signed state, only on ECDSA signatures of server key 0xcef260a5; no function replaces it.''; what-2:
    ''signed ends fail'' overclaims: the server''s own ends (serverEndGame, serverEndGam (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Copy row added in this review (Dicether GameChannel, family row 0x0fdd33ac removed): the constructor-fixed
    server key 0xcef260a5 gates opening games and players'' signed ends (ECDSA, no setter or upgrade); server ends
    and cancels need no signature, so the open game''s player stake is not locked; paused since 2022 with one open
    game. fixed-signer INFORMATIONAL PQ-17, liveness, whose mixed (was signed-shortcut-lost). Refuter''s what-1,
    what-2 and action fixes applied by the reader; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team dicether rests on `domain`: GameChannel.sol lines 446-446: keccak256(\"Dicether\"),"
  claims: "20cab4d07cbb80dac1826173e65b20e2eba82aeb9d8cbc600fdea149f3e5c2be"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Players bring the key's signature and lose new games and their signed exit; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "6300de864d0d9de76eaf837cfcf4edef2c1d00e24f742392c910b111bd9a6dde"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Players lose new games and the signed exit; they can still end a game by their own calls after the timeout, shown by the exit check"
  claims: "7321c427d7cd688c824ef26cee897cc1e2ef64513fc106f151e763d898277671"
related: []
---

## What happens

This Dicether channel opens games, and lets players end them by signed state, only with ECDSA signatures of server key 0xcef260a5; nothing replaces it. If it takes real code, both stop and players can't make it vouch. It is paused since 2022; game 5231 is open.

## Evidence

- The [contract](https://etherscan.io/address/0xaec1f783b29aab2727d7c374aa55483fe299fefa#code) recovers with ecrecover and requires the server key for createGame, userEndGame and userEndGameConflict; only the constructor sets it.
- Game 5231, opened in [tx 0xa9b023e4](https://etherscan.io/tx/0xa9b023e443fbb129fed1e7ab5dbc7b196e7c3437e99431e62b21a310598fb7f6) on 2022-01-18, is still active with a 0.01 ETH stake.
- Owner [0x324ec942](https://etherscan.io/address/0x324ec9421c051d1ec1855ef6fe49263c02b35c77) can unpause it; server key 0xcef260a5 has no code and can start closing game 5231.

## Reviewer notes

### Mechanism

verify (lines 677-688) splits the signature, calls ecrecover and requires the result to equal the expected address. createGame (onlyNotPaused) checks the server's signature over (contract, player, previous game, deadline, server end hash) through verifyCreateSig (line 1339); userEndGame and userEndGameConflict check a server-signed game state (lines 1311, 883). serverAddress is written only in the constructor (line 438); no function changes it, and the contract is not upgradeable. The contract is activated and paused: pause() set timePaused to 1,645,375,326 (2022-02-20) and unpause() would reset it to 0, so it has stayed paused since. The owner 0x324ec942 can unpause. One game is active: game 5231 of player 0xbfdec69e, created at block 14,026,194 with a 0.01 ETH stake, no conflict started (roundId 0, endInitiatedTime 0). Of the 0.02 ETH held, 0.01 is house stake and 0.01 that stake. Without a signature, the server can start an end (serverCancelActiveGame, then serverForceGameEnd after the timeout) and the player can too (userCancelActiveGame, then userForceGameEnd). Amended text: players need the key's signature and lose new games and their signed exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a server with code: verify is a raw ecrecover compare, with no call to the server.
- Ruled out: signed-shortcut-lost: a player cannot open a game without the server's signature, and the signature-free ends pay what the conflict contract decides, not the signed balance; so it is not the same act.
- Ruled out: signature-rechecked for game 5231's held states: the owner's destroy() (paused over 20 days) already sweeps the whole balance today, so a server migration adds nothing the operator cannot already do; a notice.
- Ruled out: the players' own signatures (serverEndGame, serverEndGameConflict): a player who takes real code leaves the server its signature-free close (serverCancelActiveGame, serverForceGameEnd); no separate row.
- Ruled out: path closed for good: the owner is a live account (nonce 185) and its unpause() call succeeds at the block.
- Ruled out: breaks-by-itself: ecrecover is a plain precompile call with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: added the check that shows the way out that needs no signature (#6011).
