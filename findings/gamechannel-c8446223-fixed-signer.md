---
id: gamechannel-c8446223-fixed-signer
format: 2
title: Dicether players lose signed winnings if the server key takes real code
status: confirmed
severity: INFORMATIONAL
justification: The fixed server key's signed states stop verifying if it takes real code; the server can already
  cancel.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  name: GameChannel
  project: dicether
  code: verified
  code_url: https://etherscan.io/address/0xc8446223c36453744dbb974e106dbb4942faeb18#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep server account 0x8beA174F free of real code (an EIP-7702 delegation works) until a channel that can
  ask the server replaces this one.
evidence_level: source
checks:
- id: recover
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 852
  - 863
  has: address addressRecover = ecrecover(_hash, v, r, s);
  says: verify recovers the signer with ecrecover and requires it to equal the expected address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 862
  has: require(addressRecover == _address, "inv sig");
  says: a recovery that does not equal the expected address reverts
  for:
  - evidence-1
  - justification
  - what
- id: user-end
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 1484
  - 1510
  has: serverAddress
  says: userEndGame checks the server's signature over the state the player submits
  for:
  - evidence-1
  - what
- id: user-conflict
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 1037
  - 1077
  has: serverAddress
  says: userEndGameConflict also checks the server's signature
  for:
  - evidence-1
  - what
- id: close
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 734
  - 751
  has: payOut(_userAddress, _game.stake, _balance);
  says: closing a game pays the player the stake plus the signed balance
  for:
  - what
- id: server-fixed
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 603
  has: serverAddress = _serverAddress;
  says: the server address is set in the constructor
  for:
  - evidence-3
- id: server-decl
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 508
  has: address public serverAddress;
  says: serverAddress is a single public state variable
  for:
  - evidence-3
- id: no-proxy
  storage: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - action
  - evidence-3
- id: no-upgrade
  selector: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
- id: active0
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: activeGames()(uint256)
  is: '0'
  says: no game is open at the block
  for:
  - what
- id: paused
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: activated
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: activated()(bool)
  is: 'true'
  says: the contract is activated
  for:
  - what
- id: house-stake
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: houseStake()(uint256)
  is: '29700000001'
  says: the house stake equals the contract's whole token balance
  for:
  - what
  - whose
- id: min-house
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: minHouseStake(uint256)(uint256)
  args:
  - 1
  is: '10000000000000'
  says: the conflict contract requires 100,000 HXB of house stake for one game
  for:
  - what
- id: create-reverts
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: createGame(bytes32[],uint256,uint256,bytes,uint256)()
  args:
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - 0
  - 1800000000
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - 100000000000
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: inv houseStake
  says: opening a game reverts because the house stake is below the minimum
  for:
  - what
- id: owner
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: owner()(address)
  is: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  says: the owner is 0xa5016174
  for:
  - action
  - what
- id: owner-live
  nonce: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: 393
  says: 'the owner has sent transactions: it is live'
  for:
  - action
  - what
- id: owner-eoa
  code: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: update-conflict
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 153
  - 158
  has: function updateConflictResolution(address _newConflictResAddress) public onlyOwner
  says: the owner can start replacing the conflict-resolution contract
  for:
  - action
- id: activate-conflict
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 163
  - 173
  has: conflictRes = ConflictResolutionInterface(newConflictRes);
  says: after 3 to 6 days the owner can activate the new conflict contract
  for:
  - action
- id: server-set
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: serverAddress()(address)
  is: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  says: the server key is 0x8beA174F
  for:
  - action
- id: server-eoa
  code: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  is: empty
  says: the server account has no code at the block
  for:
  - action
- id: server-live
  nonce: '0x8bea174f641d239d7f02b9e2d92b8fd1cdd75773'
  is: 319
  says: 'the server key has sent transactions: it is live'
  for:
  - action
- id: team
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 1351
  has: '@author dicether'
  says: the source names dicether as its author
  for:
  - project
- id: domain
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 611
  has: keccak256("Dicether"),
  says: the signing domain is named Dicether
  for:
  - project
- id: server-cancel
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 1115
  - 1117
  has: game.status = GameStatus.SERVER_INITIATED_END;
  says: the server alone can set an ACTIVE game to SERVER_INITIATED_END
  for:
  - evidence-2
  - justification
  - what
- id: end-active
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 1564
  has: require(game.status == GameStatus.ACTIVE, "inv status");
  says: userEndGame only works while the game is ACTIVE
  for:
  - evidence-2
  - justification
  - what
- id: user-cancel
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 1096
  - 1097
  has: cancelActiveGame(game, gameId, userAddress);
  says: on SERVER_INITIATED_END with roundId 0 the user can only cancel the game
  for:
  - evidence-2
  - justification
  - what
- id: conflict-fine
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: conflictEndFine()(int256)
  is: '0'
  says: the conflict end fine is zero
  for:
  - evidence-2
  - justification
  - what
- id: isvalidbet-zero
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: isValidBet(uint8,uint256,uint256)(bool)
  args:
  - 0
  - 0
  - 0
  reverts_with: Invalid game type
  says: isValidBet rejects the regular-end state gameType 0
  for:
  - evidence-2
  - justification
  - what
- id: minbank
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: MIN_BANKROLL()(uint256)
  is: '20000000000000'
  says: the conflict contract's bankroll used for maxBet is 2e13 wei
  for:
  - evidence-2
  - justification
  - what
- id: maxbet
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: maxBet(uint8,uint256,uint256)(uint256)
  args:
  - 1
  - 50
  - '20000000000000'
  is: '0'
  says: maxBet for game type 1 at the conflict contract's bankroll is 0
  for:
  - evidence-2
  - justification
  - what
- id: isvalid
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: isValidBet(uint8,uint256,uint256)(bool)
  args:
  - 1
  - 50
  - '10000000000000'
  is: false
  says: isValidBet returns false for a real game type at the block
  for:
  - evidence-2
  - justification
  - what
- id: conflict-valid
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 1215
  has: require(conflictRes.isValidBet(_gameType, _num, _value), "inv bet");
  says: userEndGameConflict requires the conflict contract to accept the bet before it stores the signed state
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: token-bal
  call: '0x9bb6fd000109e24eb38b0deb806382ff9247e478'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8446223c36453744dbb974e106dbb4942faeb18'
  is: '29700000001'
  says: the contract's whole HXB balance equals the house stake
  for:
  - whose
- id: house-profit
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: houseProfit()(int256)
  is: '29700000000'
  says: almost all of the house stake is booked as house profit
  for:
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8446223c36453744dbb974e106dbb4942faeb18'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: conflict-res
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: conflictRes()(address)
  is: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  says: the conflict resolution contract at the block is 0x15e2768b
  for:
  - notes
- id: cancel-fine
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  line: 1314
  has: int newBalance = -conflictRes.conflictEndFine();
  says: cancelActiveGame pays the stake minus conflictEndFine
  for:
  - notes
- id: force-end-zero
  call: '0x15e2768b99ff8f70aa6131e6705af250511003df'
  fn: userForceGameEnd(uint8,uint256,uint256,int256,uint256,uint256)(int256)
  args:
  - 0
  - 0
  - 0
  - 0
  - 1000
  - 0
  is: '0'
  says: a force-end of an unconflicted game returns the stored balance 0
  for:
  - notes
- id: update-call
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: updateConflictResolution(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xa5016174f31c3ef1233f24fd812959b195fa372b'
  is: 0x
  says: the owner's conflict-resolution update call succeeds at the block
  for:
  - notes
- id: house-addr
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: houseAddress()(address)
  is: '0x986ded3c50bc1d7c59c8c40e4bcc61a2b87efeca'
  says: house profit is sent to 0x986ded3c
  for:
  - whose
- id: profit-send
  source: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  file: GameChannel.sol
  lines:
  - 640
  - 657
  has: ERC20(ERC20TokenAddress).transfer(houseAddress, toTransfer);
  says: transferProfitToHouse sends the profit to the house address
  for:
  - whose
- id: token-addr
  call: '0xc8446223c36453744dbb974e106dbb4942faeb18'
  fn: ERC20TokenAddress()(address)
  is: '0x9bb6fd000109e24eb38b0deb806382ff9247e478'
  says: the stake token is 0x9BB6fd00
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8446223, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15 fails taken-back: serverCancelActiveGame (GameChannel.sol 1109-1125) alone sets
    an ACTIVE game to SERVER_INITIATED_END, userEndGame then reverts (requires ACTIVE, 1564), userEndGameConflict
    reverts on isValidBet(0,0,0) ''Invalid game type'', and the player can only userCancelActiveGame for the stake
    (conflictEndFine 0); by patterns.md step 2 this is a PQ-17 migration notice, not a rated PQ-15 finding.; severity:
    CRITICAL is wrong; as the migration notice (PQ-17) it is INFORMATIONAL, (the card was edited after this answer)'
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-17 fixed-signer: Dicether GameChannel 0xc8446223 checks the fixed server key''s ECDSA
    in userEndGame and userEndGameConflict, but serverCancelActiveGame already sets SERVER_INITIATED_END, userEndGame
    requires ACTIVE and userEndGameConflict reverts at isValidBet (maxBet 0), leaving only a cancel for the stake.
    The server can take back the signed winnings without migrating, so this is a migration notice INFORMATIONAL
    liveness, unfixed third-party. Refuter objected to PQ-15, CRITICAL, what-2 and evidence-2; corrected pattern,
    severity, impact, unfixed and text; settled with note.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the fixed server key's signed states fail for real code, while the server can already cancel and leave only a stake cancel; PQ-17 migration notice fits."
  claims: "e7a61ff8965c27ba2ff15174bc85b2ac99a5f292695f872729b82ef5b711ae80"
related: []
---

## What happens

Players get paid by redeeming a game state the server signed. If the server account takes real code, that signature fails and the player can only cancel for the stake; the server can already cancel without migrating. No game is open at the block; the channel is dormant and the owner can restart it.

## Evidence

- [verify](https://etherscan.io/address/0xc8446223c36453744dbb974e106dbb4942faeb18#code) recovers with ecrecover and requires the server address in userEndGame and userEndGameConflict.
- [source](https://etherscan.io/address/0xc8446223c36453744dbb974e106dbb4942faeb18#code) serverCancelActiveGame sets SERVER_INITIATED_END; userEndGame requires ACTIVE, leaving a cancel.
- The [contract](https://etherscan.io/address/0xc8446223c36453744dbb974e106dbb4942faeb18#code) sets the server key only in its constructor; no function replaces it.

## Reviewer notes

### Mechanism

verify (852-863) calls ecrecover and compares with serverAddress; userEndGame (1484-1510) and userEndGameConflict (1037-1077) pass serverAddress, and closeGame pays stake plus signed balance (734-784). The server alone can call serverCancelActiveGame (1109-1125), setting an active game to SERVER_INITIATED_END; userEndGame then reverts (regularEndGame requires ACTIVE, 1564), and userEndGameConflict reverts at isValidBet (1215) because MIN_BANKROLL is 2e13, maxBet is 0 and isValidBet is false for every bet (game type 0 reverts Invalid game type). The player can only userCancelActiveGame for the stake (1096-1097; conflictEndFine 0). The server can take back the signed winnings without migrating, so this is a PQ-17 migration notice. serverAddress is set only in the constructor (603); no proxy or upgrade. activeGames is 0, houseStake is below minHouseStake(1), and the owner 0xa5016174 (live EOA) can add stake and updateConflictResolution.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a server with real code: verify is a pure ecrecover compare with no call to the server (852-863); the selector is absent.
- Ruled out: a rated signature-rechecked finding: serverCancelActiveGame alone sets SERVER_INITIATED_END (1115-1117); userEndGame requires ACTIVE (1564); userEndGameConflict reverts at isValidBet (1215; maxBet 0 with MIN_BANKROLL 2e13, and game type 0 reverts Invalid game type); only userCancelActiveGame for the stake remains (1096-1097; conflictEndFine 0). The server can already take back the signed winnings without migrating, so this is a PQ-17 migration notice.
- Ruled out: the amended EIP-8151 vouch: the player sends the redemption and cannot make the server's account vouch; the server gains when the check fails, so unfixed third-party.
- Ruled out: the reverse direction: the server still ends the game with serverCancelActiveGame and serverForceGameEnd (1109-1153), so nothing is locked.
- Ruled out: breaks by itself: ecrecover is a plain call with all gas; no fixed gas amount and no tight sender limit.
- Ruled out: an update path through the owner: updateConflictResolution changes only conflictRes (153-173); serverAddress is set only in the constructor (603), no proxy, no upgrade.
- Ruled out: the signed path closed for good: owner is live (nonce 393), activated true, paused false, updateConflictResolution succeeds; activateConflictResolution follows after 3 to 6 days.
- Ruled out: createGame's server signature (verifyCreateSig, 1534) is part of the same fixed-signer notice.
- Ruled out: value: the 297 HXB held equals houseStake (297,000,000,001 units), the operator's.
- Ruled out: another deployment: 0x4e4d01e2ed3464db0a26491fd6a6e05061bfbff0 runs the same logic with 19 active games; its state is its own.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
