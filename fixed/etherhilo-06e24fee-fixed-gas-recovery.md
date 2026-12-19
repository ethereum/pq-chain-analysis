---
id: etherhilo-06e24fee-fixed-gas-recovery
format: 2
title: EtherHiLo's fixed 3,000-gas recovery stops every game for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the proof's signature check is fixed in code, with no proxy and no setting
  that skips the proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  name: EtherHiLo
  code: verified
  code_url: https://etherscan.io/address/0x06e24feeaab8ff9b436dc466351852e972eef3ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
value:
  usd: 1083
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 0.6 ETH bankroll with transferBalance and move the game to a contract that gives the recovery
  all gas.
evidence_level: source
checks:
- id: gas
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1292
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1131
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: skip
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1641
  has: if (oraclize_randomDS_proofVerify__returnCode(rollId, _result, _proof) != 0) {
  says: the callback checks the Ledger proof of each roll
  for:
  - evidence-2
  - justification
  - what
- id: refund
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1645
  has: game.player.transfer(game.bet);
  says: a failed proof refunds the player's bet and deletes the game
  for:
  - evidence-2
  - what
- id: roll
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1655
  has: processDiceRoll(player, randomNumber);
  says: only a passed proof rolls the card
  for:
  - evidence-2
  - what
- id: ledger
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1685
  has: oraclize_setProof(proofType_Ledger);
  says: the owner's gas setting keeps the Ledger proof
  for:
  - justification
- id: withdraw
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1667
  has: to.transfer(amount);
  says: the owner can withdraw the balance
  for:
  - action
- id: destroy
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1706
  has: selfdestruct(_recipient);
  says: the owner can destroy the contract and take the balance
  for:
  - notes
- id: inplay
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1438
  has: balanceInPlay = SafeMath.add(balanceInPlay, game.bet);
  says: every accepted bet raises balanceInPlay
  for:
  - whose
- id: betrange
  source: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  file: EtherHiLo.sol
  line: 1425
  has: require(bet >= minBet && bet <= getMaxBet(), "Invalid bet");
  says: a bet must lie between minBet and getMaxBet
  for:
  - what
- id: inplay0
  call: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  fn: balanceInPlay()(uint256)
  is: '0'
  says: no bet is in play
  for:
  - whose
- id: maxbet
  call: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  fn: getMaxBet()(uint256)
  is: '25000000000000000'
  says: the maximum bet is 0.025 ETH
  for:
  - what
- id: minbet
  call: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  fn: minBet()(uint256)
  is: '100000000000000000'
  says: the minimum bet is 0.1 ETH, above the maximum
  for:
  - what
- id: running
  call: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  fn: gameRunning()(bool)
  is: true
  says: the game is switched on
  for:
  - notes
- id: owner
  call: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  fn: owner()(address)
  is: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
  is: 424
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
  is: '600000000000000000'
  says: ETH held at the block
  for:
  - action
  - whose
- id: no-proxy
  storage: '0x06e24feeaab8ff9b436dc466351852e972eef3ba'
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
- who: r-06e24fee, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherHiLo: every proof recovers with a fixed 3,000 gas; setRNGCallbackGasConfig always keeps
    the Ledger proof, so no switch; bets are refunded and none fits today (minimum above maximum); the owner withdraws
    the house''s 0.6 ETH: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

EtherHiLo's Provable callback gives ecrecover a fixed 3,000 gas to check each roll's proof; under EIP-8151 every game ends in a refund. No bet fits today (min 0.1, max 0.025 ETH). Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x06e24feeaab8ff9b436dc466351852e972eef3ba#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x06e24feeaab8ff9b436dc466351852e972eef3ba#code) refunds the bet when the proof fails; only a passed proof rolls the card.

## Reviewer notes

### Mechanism

beginGame and finishGame each send an Oraclize random query. __callback checks the Oraclize sender, then oraclize_randomDS_proofVerify__returnCode; verifySig compares the recovered address with the Ledger key, recovering through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the failed branch refunds the bet (2,300-gas transfer to the player) and deletes the game, so no game can finish. setRNGCallbackGasConfig changes only the callback gas and price and sets the Ledger proof again. balanceInPlay, which every accepted bet raises, is 0, so the 0.6 ETH is the house bankroll; the owner withdraws it with transferBalance or destroyAndSend. At the block getMaxBet (0.025 ETH) is below minBet (0.1 ETH), so no bet fits until the owner lowers minBet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the contract is no proxy and the gas is a literal in safer_ecrecover.
- Ruled out: locked funds: the owner, an account with no code that has sent transactions, can withdraw with transferBalance or destroyAndSend.
- Ruled out: the bet window: closed only by settings the owner can change (setMinBet, setMaxBetThresholdPct).
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
