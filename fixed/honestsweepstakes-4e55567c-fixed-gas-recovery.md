---
id: honestsweepstakes-4e55567c-fixed-gas-recovery
format: 2
title: HonestSweepStakes gives ecrecover a fixed 3,000 gas; no draw pays under EIP-8151
status: confirmed
severity: CRITICAL
justification: 'A literal 3,000 gas, no proxy, no draw without the proof; dormant: one 0.01 ETH stake, the initiator''s
  own.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  name: HonestSweepStakes
  code: verified
  code_url: https://etherscan.io/address/0x4e55567c52cfde3a09441693a5a82a5c381226f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call stopSweepStake, then prizeWithdrawal, to take back the 0.01 ETH stake; no draw here can pay out under
  EIP-8151.
evidence_level: source
checks:
- id: gas
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile a literal 3,000 gas
  line: 971
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls 0x01 with constant gas 0x0bb8 (3,000)
  for:
  - evidence-1
  - justification
- id: rc
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: if (proofVerified == false) return 2;
  says: a proof that fails returns a non-zero code instead of reverting
  line: 868
  for:
  - evidence-2
  - what
- id: cb
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || msg.sender == initializedBy)
    {
  says: a failed proof, or a call by the initiator, sends the round to failedQuery
  line: 1285
  for:
  - evidence-2
  - what
- id: draw
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: chooseWinners(uint8(randomNumber), _queryId);
  says: only a verified proof draws winners
  line: 1291
  for:
  - evidence-2
  - justification
  - what
- id: refund
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: prizes[qd.participants[i]] += amount;
  says: failedQuery credits every participant of the round with its stake
  lines:
  - 1384
  - 1388
  for:
  - evidence-2
  - what
- id: join
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: require(!sweepStakeStopped);
  says: join is open while the sweepstake is not stopped
  line: 1151
  for:
  - what
- id: full
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: if(participantNumberInRound == max){
  says: a round is queued when its 100th participant joins
  line: 1215
  for:
  - what
- id: run
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: bytes32 queryId = oraclize_newRandomDSQuery(delay, N, callbackGas);
  says: anyone can run a queued round, which asks Provable for a proven random number
  lines:
  - 1227
  - 1269
  for:
  - what
- id: stop
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: sweepStakeStopped = true;
  says: the initiator can stop the sweepstake, crediting the stakes of unfilled rounds
  lines:
  - 1445
  - 1447
  for:
  - action
- id: prizew
  source: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  file: HonestSweepStakes.sol
  has: if (msg.sender.send(amount)) {
  says: a participant withdraws its credit with send
  lines:
  - 1396
  - 1406
  for:
  - action
- id: slot5
  storage: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  slot: '0x5'
  is: '0x01005ceaccbc9b757411bcbd9bc57fecaef64d53b44500000000000000010064'
  says: initiator 0x5cea...b445, not stopped, 100 per round, one 0.01 ETH participant and none at other levels
  for:
  - justification
  - whose
- id: p0
  storage: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  slot: '0x54cdd369e4e8a8515e52ca72ec816c2101831ad1f18bf44102ed171459c9b4f8'
  is: '0x0000000000000000000000005ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  says: the only participant (0.01 ETH level, number 0) is the initiator
  for:
  - action
  - justification
  - whose
- id: rounds
  call: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  fn: checkRoundsNumberToRun()(uint16)
  is: 0
  says: no round is queued
  for:
  - justification
- id: queries
  call: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  fn: checkOutstandingQueries()(uint256)
  from: '0x5ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  is: 0
  says: no Provable query is outstanding
  for:
  - whose
- id: prizes
  call: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  fn: checkTotalPrizesWaiting()(uint256)
  from: '0x5ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  is: 0
  says: no prize is waiting
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  is: '10000000000000000'
  says: 0.01 ETH held at the block
  for:
  - justification
  - whose
- id: initcode
  code: '0x5ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  is: empty
  says: the initiator is an account with no code
  for:
  - action
- id: initnonce
  nonce: '0x5ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  is: 2
  says: the initiator has sent transactions
  for:
  - action
- id: stopok
  call: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  data: '0xecf862cc'
  from: '0x5ceaccbc9b757411bcbd9bc57fecaef64d53b445'
  is: 0x
  says: the initiator can call stopSweepStake at the block
  for:
  - action
- id: stoprand
  call: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
  data: '0xecf862cc'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - action
- id: noproxy
  storage: '0x4e55567c52cfde3a09441693a5a82a5c381226f9'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4e55567c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: HonestSweepstakes: the proof recovers with a fixed 3,000 gas; a failed proof refunds the round
    rather than reverting, so under EIP-8151 every full round is refunded and never drawn (liveness, nothing locked);
    no update path; the only stake is the initiator''s 0.01 ETH. Re-rated MEDIUM to CRITICAL by the PQ-14 rule.
    Refuter agreed.'
related: []
---

## What happens

Its draw checks Provable's proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails, so each full round is refunded and never drawn. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x4e55567c52cfde3a09441693a5a82a5c381226f9#code) calls precompile 0x01 with a literal 3,000 gas.
- [__callback](https://etherscan.io/address/0x4e55567c52cfde3a09441693a5a82a5c381226f9#code) refunds the round when the proof fails; only a verified proof draws winners.

## Reviewer notes

### Mechanism

join (lines 1149-1222) takes 0.01, 0.1, 1 or 10 ETH; the 100th participant of a level queues a round, and runSweepStake (anyone) asks Provable for a random number with a Ledger proof. __callback (line 1281) accepts the connector's sender or the initiator and calls oraclize_randomDS_proofVerify__returnCode, whose recoveries all go through safer_ecrecover, a call to 0x01 with a literal 3,000 gas (line 971). Under EIP-8151 a recovery costs up to 6,100 gas, so the call fails, the proof check returns 2 (line 868) and the round goes to failedQuery, which credits each participant its stake; chooseWinners is never reached. No proxy, no setter for the gas or for skipping the proof. At the block one participant, the initiator, holds the one 0.01 ETH stake; no round is queued and no query is outstanding, so no sender ever answered a draw here. The callback path is dormant, not closed for good: the connector's admin can register a callback sender, and join stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy slot, no setter for the recovery's gas, the proof type set in runSweepStake itself (line 1264).
- Ruled out: locked funds: a failed proof refunds the round (failedQuery), and stopSweepStake with prizeWithdrawal or withdrawRestOfBalance moves the ETH without any recovery.
- Ruled out: a wrong verdict: a failed proof refunds every stake; nobody is paid another's stake.
- Ruled out: an open game: no round is queued, no query outstanding, no prize waiting (initiator-only views read from the initiator).
- Ruled out: the fixed Ledger key row on this address: checked only inside this fixed-gas proof path, so this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
