---
id: diceroll-00edca46-fixed-gas-recovery
format: 2
title: DiceRoll's fixed 3,000-gas recovery stops every roll from settling for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  name: DiceRoll
  code: verified
  code_url: https://etherscan.io/address/0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
value:
  usd: 318
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause bets with ownerPauseGame and move the game to a contract that gives the signature check all gas.
evidence_level: source
checks:
- id: gas
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1157
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 996
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1341
  has: function __callback(bytes32 queryId, string result, bytes proof) public onlyOraclize {
  says: the oracle callback settles each roll
  for:
  - what
- id: skip
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1342
  has: if (oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) != 0) {
  says: a failed Ledger proof takes the refund branch
  for:
  - evidence-2
  - what
- id: refund
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1345
  has: playerAddress[queryId].transfer(playerBetAmount[queryId]);
  says: the refund branch sends the bet back
  for:
  - evidence-2
  - what
- id: setproof
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1318
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: setpause
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1493
  has: gamePaused = newStatus;
  says: the owner can pause or resume bets
  for:
  - action
- id: xfer
  source: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  file: DiceRoll.sol
  line: 1501
  has: sendTo.transfer(amount);
  says: the owner can send ETH out without a signature
  for:
  - notes
- id: gameon
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: gamePaused()(bool)
  is: false
  says: bets are open at the block
  for:
  - what
- id: refundon
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: refundPaused()(bool)
  is: false
  says: refunds are on at the block
  for:
  - what
- id: owner
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: owner()(address)
  is: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  is: 31
  says: the owner has sent transactions
  for:
  - action
- id: pause
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: ownerPauseGame(bool)()
  args:
  - true
  from: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  is: ''
  says: a simulated ownerPauseGame from the owner succeeds
  for:
  - action
- id: pausex
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: ownerPauseGame(bool)()
  args:
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: withdraw
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: ownerTransferEther(address,uint256)()
  args:
  - '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  - '176266595543285759'
  from: '0x3d21e00dcebc6de7577b2f98eaf186c1afe6886a'
  is: ''
  says: a simulated withdrawal of the whole balance by the owner succeeds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  is: '176266595543285759'
  says: ETH held at the block
  for:
  - notes
- id: jackpot
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: jackpotBlance()(uint256)
  is: '1282051282051282'
  says: jackpot balance booked inside the holding
  for:
  - notes
- id: no-proxy
  storage: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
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
- id: wagered
  call: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  fn: totalWeiWagered()(uint256)
  is: '300000000000000000'
  says: 0.3 ETH wagered in all
  for:
  - whose
- id: results
  logs: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  topic: '0x3ef051192aa038857423e513efdb6082bdb178c4eb30dab5d64ab649f0831463'
  from: 5814500
  to: 5816400
  count: 2
  says: two rolls settled
  for:
  - whose
- id: refunds
  logs: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  topic: '0xdfe17142f032a740d63f2cc5e8bf4e1666a075e32f09c4dd2ba728be9d22d5e1'
  from: 5814500
  to: 5816400
  count: 1
  says: one roll refunded
  for:
  - whose
- id: betvalue
  logs: '0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c'
  topic: '0x3ef051192aa038857423e513efdb6082bdb178c4eb30dab5d64ab649f0831463'
  from: 5814500
  to: 5816400
  has: 016345785d8a0000
  says: the settled bets were 0.1 ETH each, so no bet is pending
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
- who: r-00edca46, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: should be the operator''s own: all three bets ever placed (0.3 ETH = totalWeiWagered)
    settled, none is pending; and ''Bets are open'' should read ''the game still accepts bets'' (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: DiceRoll: each roll''s proof recovers with a fixed 3,000 gas, no update path, so under EIP-8151
    every roll is refunded; Provable dormant (senders silent since early 2022, unregistered). Only three bets were
    ever placed (0.3 ETH), all settled or refunded, so the 0.176 ETH is the operator''s bankroll, which the owner
    pauses and withdraws. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The refuter''s objection (whose operator)
    was applied by the reader with its log checks.'
related: []
---

## What happens

DiceRoll settles rolls in an Oraclize callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every roll is refunded. Bets are open. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c#code) refunds the bet when the Ledger proof fails; only a passed proof settles a roll.

## Reviewer notes

### Mechanism

playerRoll and oddEven (open while gamePaused is false) send a Provable random query. __callback (line 1341) checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode (line 1342). The Ledger proof's signatures go through verifySig (line 996 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1157, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and every callback takes the refund branch (line 1345, transfer of the bet back; refundPaused is false), so no roll is ever settled. The proof type is set only in the constructor (line 1318); ownerSetOraclizeGas changes only the callback gas and price. The owner, an account with no code that has sent transactions, can pause bets and send out the 0.176 ETH with ownerTransferEther, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof type.
- Ruled out: locked funds: the owner can withdraw the whole balance with ownerTransferEther (simulated) or ownerkill, without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- Open bets are players' money: do any Oraclize queries sent by playerRoll or oddEven at 0x00edca4652f6e117c0c1f04f2280a86ae08bdd0c lack a later LogResult or LogRefund event? That decides whose (operator alone, or mixed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
