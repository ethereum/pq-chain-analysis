---
id: randomexample-fc637df6-fixed-gas-recovery
format: 2
title: 'RandomExample: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc637df69fbeceff245a20053764674ace313398'
  name: RandomExample
  code: verified
  code_url: https://etherscan.io/address/0xfc637df69fbeceff245a20053764674ace313398#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 65
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Let players claim first: game 0''s winner is owed 0.0169 ETH; collect fees only from what is left, as booked
  fees exceed it.'
evidence_level: source
checks:
- id: gas
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  line: 1178
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  line: 1493
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: ver
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  line: 1014
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  line: 1474
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) onlyOraclize
  says: the oracle callback draws each game
  for:
  - what
- id: fail
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1476
  - 1478
  has: ProofFailed(gameIndex);
  says: a failed Ledger proof only logs ProofFailed; the game is not drawn
  for:
  - evidence-2
  - what
- id: draw
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1479
  - 1482
  has: determineWinner(_result);
  says: only a passed proof draws the winner
  for:
  - evidence-2
  - what
- id: two
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1486
  - 1490
  has: assert(numElements >= 2);
  says: a draw needs at least two bets
  for:
  - notes
- id: setproof
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  line: 1286
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: fees
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1410
  - 1413
  has: determineWinnerScript.transfer(zoomraffleFee);
  says: collectFees sends only the fee balance to the script account
  for:
  - action
- id: claim
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1403
  - 1408
  has: msg.sender.transfer(wins[msg.sender]);
  says: claimWinnings pays only booked wins
  for:
  - action
- id: bet
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1295
  - 1306
  has: function placeBet(uint _gameIndex) payable
  says: bets go into the current game, with no pause
  for:
  - notes
- id: update
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1497
  - 1500
  has: function update() onlyScript payable {
  says: only the script account asks Provable for a draw
  for:
  - notes
- id: game
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: gameIndex()(uint256)
  is: '11'
  says: game 11 is open
  for:
  - what
- id: n
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: numElementsOdd()(uint256)
  is: '1'
  says: game 11 holds one bet
  for:
  - what
- id: jack
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: totalJackpotOdd()(uint256)
  is: '15000000000000000'
  says: game 11's jackpot is 0.015 ETH
  for:
  - action
  - what
- id: player
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: playersOdd(uint256)(address)
  args:
  - '0'
  is: '0x61ec39942476d93c475f91aca2fae062d64b250c'
  says: the one player in game 11
  for:
  - notes
- id: pbet
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: betsOdd(address)(uint256)
  args:
  - '0x61ec39942476d93c475f91aca2fae062d64b250c'
  is: '15000000000000000'
  says: that player's bet is the whole 0.015 ETH jackpot
  for:
  - action
  - what
  - whose
- id: pcode
  code: '0x61ec39942476d93c475f91aca2fae062d64b250c'
  is: empty
  says: the player is an account with no code
  for:
  - whose
- id: fee
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: zoomraffleFee()(uint256)
  is: '10303030303030300'
  says: 0.0103 ETH of fees booked for the operator
  for:
  - action
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc637df69fbeceff245a20053764674ace313398'
  is: '35963306147939294'
  says: ETH held at the block
  for:
  - action
  - whose
- id: script
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: determineWinnerScript()(address)
  is: '0x114138dd2f566c10144b8da555e7af19c56b2763'
  says: the operator's script account
  for:
  - action
- id: scriptcode
  code: '0x114138dd2f566c10144b8da555e7af19c56b2763'
  is: empty
  says: the script account has no code
  for:
  - action
- id: scriptnonce
  nonce: '0x114138dd2f566c10144b8da555e7af19c56b2763'
  is: 119
  says: the script account has sent transactions
  for:
  - action
- id: no-proxy
  storage: '0xfc637df69fbeceff245a20053764674ace313398'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: gidx
  source: '0xfc637df69fbeceff245a20053764674ace313398'
  file: RandomExample.sol
  lines:
  - 1396
  - 1400
  has: gameIndex++;
  says: gameIndex grows only in determineWinnerOdd
  for:
  - notes
- id: wins0
  call: '0xfc637df69fbeceff245a20053764674ace313398'
  fn: wins(address)(uint256)
  args:
  - '0x469299c0bd65e2ff5e45b44a895d1175f1fe6ea5'
  is: '16893939393939394'
  says: game 0's winner has 0.016894 ETH unclaimed
  for:
  - action
  - whose
- id: win0
  logs: '0xfc637df69fbeceff245a20053764674ace313398'
  topic: '0xbb60707fdc8534f54545ae4fc12fde1cc2549a9a39f8f382e1411f7492aa792f'
  from: 5584000
  to: 5585999
  has: 469299c0bd65e2ff5e45b44a895d1175f1fe6ea5
  says: Win event for game 0 to 0x4692...6ea5 at block 5,584,953
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fc637df6-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: RandomExample: the proof check gives ecrecover a fixed 3,000 gas, no proxy or proof-type setter,
    so under EIP-8151 a failed proof only logs and no game is drawn; Provable dormant. Game 11''s 0.015 ETH has
    no way out (funds-locked); the balance also holds game 0''s unclaimed 0.016894 ETH win, and the booked fees
    exceed what is left after both, so players claim first: whose mixed. Re-rated MEDIUM to CRITICAL by the PQ-14
    rule. The first refuter''s objection was applied by the author; a second round agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by gas (line 1178), cb-sender (line 1493), fail and draw (lines 1476-1482), game 11's one 0.015 ETH bet and bal: the player loses; only Provable's sender could warm."
  claims: "a4cf32d96421d3a4880ee73c37f9c57668088446de8ba7fb21bb7416eed4c618"
related: []
---

## What happens

RandomExample's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and game 11's 0.015 ETH bet stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xfc637df69fbeceff245a20053764674ace313398#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xfc637df69fbeceff245a20053764674ace313398#code) only logs ProofFailed when the Ledger proof fails; only a passed proof draws a winner.

## Reviewer notes

### Mechanism

placeBet (no pause) adds bets to the current game; gameIndex is 11 with one bet of 0.015 ETH. The script account calls update(), which sends a Provable random query. __callback (line 1474, onlyOraclize) runs oraclize_randomDS_proofVerify__returnCode; the Ledger proof's signatures go through verifySig (line 1014 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1178. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails, the proof returns a non-zero code, and __callback only emits ProofFailed (line 1478); determineWinner never runs, so gameIndex never advances and the jackpot stays. A bet leaves only as a win booked by determineWinner (claimWinnings) or through cleanupOdd, which runs only after the game advances; collectFees sends only zoomraffleFee. The 0.035963 ETH held covers game 11's 0.015 ETH and game 0's unclaimed 0.016894 ETH win, leaving 0.004069 ETH, below the 0.010303 ETH of booked fees. A draw of game 11 also needs a second bet (assert numElements >= 2). The proof type is set only in the constructor (line 1286); the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof type.
- Ruled out: a refund of the open bet: no function returns betsOdd; collectFees sends only the fee balance, claimWinnings only booked wins.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: collecting the booked fees in full: they exceed the balance left after players' claims, so a full collectFees would pay the operator from players' money.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
