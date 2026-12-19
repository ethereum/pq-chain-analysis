---
id: emojirandomgame-ed340c0c-fixed-gas-recovery
format: 2
title: emojiRandomGame's fixed 3,000-gas recovery makes every bet fail its proof
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in code that is not a proxy; the owner can only add pools and change the
  fee address.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  name: emojiRandomGame
  code: verified
  code_url: https://etherscan.io/address/0xed340c0c30afb421c4165a90d0c69af8c1de99e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6618b85b1c66e806fef44216e64e39a9877275d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Retire this game, or redeploy it with a recovery that forwards all gas: no function here can change the
  proof check.'
evidence_level: source
checks:
- id: gasline
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1561
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a literal 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gascall
  bytecode: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: recover
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1426
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: verifySig recovers the proof's signer through safer_ecrecover
  for:
  - what
- id: step5
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1513
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) {
  says: every proof check verifies the session key's signature, before and regardless of the session-key cache
  for:
  - what
- id: cbfail
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  lines:
  - 1812
  - 1817
  has: provable_randomDS_proofVerify__returnCode(
  says: the callback branches on the proof check's return code
  for:
  - evidence-2
  - what
- id: refund
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  lines:
  - 1823
  - 1825
  has: address(uint160(userRandom[_queryId].sender)).transfer(
  says: on a failed proof the callback sends the bet's value back to the player
  for:
  - evidence-2
  - what
  - whose
- id: points
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1872
  has: userpool.total_points = userpool.total_points.add(randomNumber);
  says: points are added only in the callback's success branch
  for:
  - evidence-2
  - what
- id: buy
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  lines:
  - 1893
  - 1897
  has: function buychips(
  says: players place bets with their own ETH through payable buychips
  for:
  - whose
- id: noproxy
  storage: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: noupgrade
  selector: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: setadd
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1777
  has: function add(uint256 _multiplier) public onlyOwner {
  says: the owner can add pools
  for:
  - action
  - justification
- id: setdev
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1763
  has: function replaceDev(address payable _newDev) public onlyOwner {
  says: the owner can replace the fee address; no setter touches the recovery
  for:
  - action
  - justification
- id: owner
  call: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  fn: owner()(address)
  is: '0xb6618b85b1c66e806fef44216e64e39a9877275d'
  says: the owner at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xb6618b85b1c66e806fef44216e64e39a9877275d'
  is: 9
  says: the owner is an account that has sent 9 transactions
  for:
  - notes
- id: users
  call: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  fn: totalUsers()(uint256)
  is: '4'
  says: 4 players have bet
  for:
  - notes
- id: invested
  call: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  fn: historyTotalInvested()(uint256)
  is: '800000000000000000'
  says: 0.8 ETH has been bet in total
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Provable's first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Provable's second known sender's count at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count at block 14,000,000 (2022-01-13)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: oar
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: Provable's mainnet resolver points to the connector whose cbAddress the callback checks
  for:
  - what
- id: unreg1
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not a registered callback address at the block
  for:
  - what
- id: unreg2
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not a registered callback address at the block
  for:
  - what
- id: usevalue
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1957
  has: uint256 useValue = Investamount.sub(queryPrice);
  says: the stored refund amount is the bet net of fees, bonuses and the oracle price
  for:
  - evidence-2
  - what
- id: usevalue-stored
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1980
  has: useValue,
  says: useValue is what userRandom.value holds
  for:
  - evidence-2
  - what
- id: devfee
  source: '0xed340c0c30afb421c4165a90d0c69af8c1de99e4'
  file: emojiRandomGame.sol
  line: 1903
  has: devaddr.transfer(
  says: the marketing fee leaves at bet time
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-ed340c0c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and evidence-2: a failed proof does not refund the bet; it returns the bet less the 1.5%
    marketing fee, any referral bonuses and the oracle price, so the card should say the player gets back only part
    of the bet and never gets points. (the card was edited after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: emojiRandomGame (verified): its own code gives the Provable proof''s recovery a fixed 3,000 gas
    on every callback, and only a passing proof awards points; not upgradeable. Re-rated MEDIUM to CRITICAL, PQ-14.
    The refuter''s objection was accepted: a failed proof returns only useValue, the bet net of the marketing fee,
    referral bonuses and the oracle price (lines 1903, 1951, 1957, 1980), not the whole bet; what-2 and evidence-2
    now say so, with the refuter''s three checks added. Dormant (senders silent since January 2022).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: emojiRandomGame (verified): its own code gives the Provable proof's recovery a fixed 3,000 gas on every callback, and only a passing proof awards points; not upgradeable. Re-rated MEDIUM to CRITICA..."
  claims: "76b03f98af3570bfc132faba46c57aad7b15ff1fbf79e9ccff6c1e3e601e7e20"
related: []
---

## What happens

The game gives a bet its points only when Provable's random proof passes, and checks that proof's signatures with a fixed 3,000 gas. Under EIP-8151 the check always fails, so each bet gets back only its net value, with no points. Provable's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xed340c0c30afb421c4165a90d0c69af8c1de99e4#code) calls the precompile with a literal 3,000 gas; the deployed code does the same.
- [__callback](https://etherscan.io/address/0xed340c0c30afb421c4165a90d0c69af8c1de99e4#code) returns only the bet net of fees and the oracle price when the proof fails; points come only on success.

## Reviewer notes

### Mechanism

buychips takes a player's ETH (at least 0.1 ETH), pays the fee and referral bonuses, and sends a Provable random query with a 350,000-gas callback. __callback (lines 1794-1888) runs provable_randomDS_proofVerify__returnCode; on any non-zero code it refunds the bet's remaining value with transfer and emits VerificationFailed; on 0 it adds random points to the player and the pool. The proof check always runs step 5 (line 1513: verifySig of sig1 against the session key), whatever the session-key cache holds, and verifySig recovers through safer_ecrecover, which calls address 1 with a literal 3,000 gas (line 1561; runtime bytes 60006001610bb8f1). Under EIP-8151 the recovery costs more than 3,000, the call fails, the returned address is the stale hash, the comparison fails, and the callback takes the refund branch. withdraw pays only players with points, so no new bet can win. The contract holds 0 ETH at the block; 4 players and 0.8 ETH have gone through it. Not a proxy, no upgrade function; the owner (an account with nonce 9) can only add pools, replace the fee address and transfer ownership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A full-gas path to the same act: the only recovery is safer_ecrecover (ecrecovery, the other helper, also goes through it and is never called), and points are awarded only in __callback.
- Ruled out: The session-key cache: it skips only the attestation steps 6 and 7; step 5 (line 1513) recovers on every callback.
- Ruled out: Recovery only in deployed children: the contract creates no contracts; the 3,000-gas CALL is in this address's runtime code.
- Ruled out: Failure handled harmlessly: the refund returns the bet minus fee, referral and query price, but the game's only effect, awarding points, dies; nothing is locked (balance 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
