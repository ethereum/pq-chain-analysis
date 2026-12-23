---
id: ubets-866f7a9f-fixed-gas-recovery
format: 2
title: UBets' only random draw checks a proof with a fixed gas amount
status: confirmed
severity: CRITICAL
justification: UBets' one random source checks its proof with a fixed 3,000 gas and has no other source to switch
  to.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  name: UBets
  code: verified
  code_url: https://etherscan.io/address/0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57f82040801f6e41cc6d5ba2200d5e73660c9b35'
value:
  usd: 169
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement game contract whose proof check forwards enough gas, or drops the proof, before a new
  game is started.
evidence_level: source
checks:
- id: gas
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1181
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: reqproof
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1302
  has: require(oraclize_randomDS_proofVerify__returnCode(id, res, proof) == 0, "No proof random number");
  says: the callback reverts unless the proof verifies
  for:
  - evidence-2
  - what
- id: retcode
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  lines:
  - 1072
  - 1077
  has: if (proofVerified == false) return 2;
  says: a failed signature recovery makes the proof check return code 2, not 0
  for:
  - evidence-2
  - what
- id: playgame
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1363
  has: bytes32 id = oraclize_newRandomDSQuery(0, 32, oraclize_gas_limit);
  says: a full game sends a RandomDS query
  for:
  - what
- id: dsquery
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 944
  has: function oraclize_newRandomDSQuery(uint _delay, uint _nbytes, uint _customGasLimit) internal returns (bytes32){
  says: the only query function UBets calls for randomness
  for:
  - what
- id: onesource
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1363
  has: bytes32 id = oraclize_newRandomDSQuery(0, 32, oraclize_gas_limit);
  says: _playGame has one call path to randomness, RandomDS
  for:
  - justification
  - what
- id: noswitch
  selector: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  fn: updateRandomSource(uint256)
  absent: true
  says: no function to switch the random source exists, unlike the sibling raffle contracts
  for:
  - justification
  - what
- id: refundcond
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1454
  has: require(await_finish_block[game_id] == 0 || await_finish_block[game_id] < block.number - 1000, "Game not
    found");
  says: the owner can refund a pending game once over 1,000 blocks old; no game is pending now
  for:
  - notes
- id: onegame
  call: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  fn: games(uint256)(uint256,uint256,bool)
  args:
  - 1
  reverts: true
  says: there is no second game
  for:
  - what
- id: gamefin
  call: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  fn: games(uint256)(uint256,uint256,bool)
  args:
  - 0
  is:
  - '100000000000000000'
  - '3'
  - 'true'
  says: the only game is already finished
  for:
  - what
- id: rest2owner
  source: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  file: UBets.sol
  line: 1417
  has: owner.send(bank - bank_use);
  says: a finished game sends its remainder to the owner, not held for players
  for:
  - what
  - whose
- id: gameplayers
  call: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  fn: games(uint256)(uint256,uint256,bool)
  args:
  - 0
  is:
  - '100000000000000000'
  - '3'
  - 'true'
  says: the one stored game took three players' bets and is already finished
  for:
  - notes
- id: owner
  call: '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  fn: owner()(address)
  is: '0x57f82040801f6e41cc6d5ba2200d5e73660c9b35'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x57f82040801f6e41cc6d5ba2200d5e73660c9b35'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x57f82040801f6e41cc6d5ba2200d5e73660c9b35'
  is: 6
  says: the owner has sent transactions
  for:
  - action
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - notes
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - notes
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - notes
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - notes
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - notes
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - notes
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - notes
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - notes
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50'
  is: '93628832306436050'
  says: ETH held at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-866f7a9f-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: UBets: RandomDS is the only source and its proof check gives ecrecover a fixed 3,000 gas and
    reverts on failure, no gas setting, so every future game dies under EIP-8151; Provable dormant. No game is open
    (game 0 finished, no game 1); the 0.094 ETH is a leftover no function withdraws (whose not established). Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule. The first refuter''s objection (whose) was applied by the author; a second
    round agreed.'
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: a finished game sends its remainder to the owner, not held for players, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "42feebc4fae7c3ba08f3db04f38482a7c15c1e5d6defa10de9366b411927a755"
related: []
---

## What happens

UBets plays a game once players join, asking Provable for a RandomDS proof to pick a winner. The callback checks the proof with a fixed 3,000-gas ecrecover and reverts if it fails; EIP-8151 always fails it. No other source exists; no game is open, and the 0.094 ETH is leftover no function withdraws.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x866f7a9f6190af5641b72f4e2e3bfdb9d8babc50#code) requires the proof's return code to be 0 or reverts the whole call.

## Reviewer notes

### Mechanism

newGame/joinGame fill a game's player slots; _playGame then calls oraclize_newRandomDSQuery, the only random source UBets has (no Qrng or other alternative, unlike the sibling ProgressiveRaffle code). The three-argument __callback requires msg.sender to be the registered Provable callback address and requires oraclize_randomDS_proofVerify__returnCode(...) == 0, reverting the whole transaction otherwise. That function calls verifySig, which recovers the Ledger session-key signature with safer_ecrecover, call(3000, 1, ...): a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, proofVerified is false, the return code is 2, and the require reverts: Provable's callback can never complete for any future game, and no function lets the owner pick a different random source. await_finish_block for the pending game is only cleared inside the successful branch of __callback, so a game whose callback keeps reverting stays pending; refundGame then lets the owner send each player's bet back once await_finish_block is more than 1,000 blocks old. At the block there is no game in progress (the one stored game, index 0, is already finished); the contract holds 0.094 ETH with no bet currently pending. Provable's two known callback senders, silent since early 2022, are not registered today (same mainnet resolver and connector as the sibling Oraclize cards); the connector's admin can register one, so the oracle path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: LOW (an update path exists): no function switches the random source or changes the ecrecover gas; setOraclizeGasLimit only sets the callback's own forwarded gas, not the 3,000 passed to the precompile.
- Ruled out: funds-locked as the final state: refundGame lets the owner return a stuck game's bets to its players once the pending callback is over 1,000 blocks old, but that does not fix the draw itself, which is dead for good under EIP-8151.
- Ruled out: not-affected: the path is not closed for good at the block (no game pending), but any new game reaches the same dead __callback; the connector's admin can also re-register a callback sender.
- Ruled out: a proxy: the tool reads no proxy and the source has no delegatecall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to operator and backed by the source line that sends a finished game's remainder to the owner (task #2225).
