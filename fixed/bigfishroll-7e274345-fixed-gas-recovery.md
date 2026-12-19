---
id: bigfishroll-7e274345-fixed-gas-recovery
format: 2
title: BigFishRoll's fixed 3,000-gas recovery stops every roll for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the proof's signature check is fixed in code, with no proxy and no setting
  that skips the proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  name: BigFishRoll
  code: verified
  code_url: https://etherscan.io/address/0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 678
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 0.38 ETH bankroll with transferEther and move the game to a contract that gives the recovery
  all gas.
evidence_level: source
checks:
- id: gas
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1176
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1015
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: skip
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1403
  has: if(oraclize_randomDS_proofVerify__returnCode(myid, result, proof) != 0 || houseNumber == 0 || current.number
    == 0) {
  says: a failed Ledger proof sends the bet to the refund branch
  for:
  - evidence-2
  - justification
  - what
- id: refund
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1405
  has: if(!current.player.send(current.value)){
  says: the refund branch sends the bet back
  for:
  - evidence-2
  - what
- id: active
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1369
  has: require(gameActive);
  says: a bet needs the game switched on
  for:
  - what
- id: setactive
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1628
  has: gameActive = newGameState;
  says: an owner can switch the game on again
  for:
  - what
- id: xfer
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1302
  has: recepient.transfer(value);
  says: the owners can send ETH out once every owner votes the same transfer
  for:
  - action
- id: suicide
  source: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  file: BigFishRoll.sol
  line: 1312
  has: selfdestruct(recepient);
  says: the owners can destroy the contract to an address they vote for
  for:
  - notes
- id: gameoff
  call: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  fn: gameActive()(bool)
  is: false
  says: the game is switched off at the block
  for:
  - what
- id: nobets
  call: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  fn: getTotalActiveBets()(uint256)
  is: '0'
  says: no bet is open
  for:
  - whose
- id: norefund
  call: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  fn: getTotalRefund()(uint256)
  is: '0'
  says: no bet is owed a refund
  for:
  - whose
- id: owner0
  call: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  fn: owners(uint256)(address)
  args:
  - '0'
  is: '0xbebb87f84e1864c44181df9782b39697227697fc'
  says: the first owner
  for:
  - action
- id: owner1
  call: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  fn: owners(uint256)(address)
  args:
  - '1'
  reverts: true
  says: 'there is no second owner: the vote needs this one owner only'
  for:
  - action
- id: ownercode
  code: '0xbebb87f84e1864c44181df9782b39697227697fc'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xbebb87f84e1864c44181df9782b39697227697fc'
  is: 7
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
  is: '375877162872515799'
  says: ETH held at the block
  for:
  - action
  - whose
- id: no-proxy
  storage: '0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1'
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
- who: r-7e274345, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Big Fish Roll: every roll''s proof recovers with a fixed 3,000 gas, no update path; every roll
    would refund; the game is off and its owner withdraws the 0.376 ETH; no player is owed (no active bets, no refunds,
    every tracked withdrawal 0). Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

BigFishRoll's callback gives ecrecover a fixed 3,000 gas to check each roll's proof; under EIP-8151 every roll ends in a refund. The game is off; its owner can switch it on. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1#code) refunds the bet when the Ledger proof fails.

## Reviewer notes

### Mechanism

playerRoll (needs gameActive) sends a Provable random query. __callback checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode; verifySig compares the recovered address with the Ledger key, recovering through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and every callback takes the refund branch (send of the bet back, or a withdrawal credit), so no roll is ever settled. setGasForOraclize changes only the callback gas. At the block gameActive is false, no bet is open (getTotalActiveBets 0, getTotalRefund 0), and owners holds one address, so that owner alone passes the transferEther and suicideContract votes and can take the 0.376 ETH bankroll.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the contract is no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof type.
- Ruled out: locked funds: the single owner, an account with no code that has sent transactions, can withdraw with transferEther or suicideContract.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- Players' withdrawal credits (from TransferFail events without a later PlayerWithdraw) are not summed: getTotalWithdraws returns only the last player's credit. Do any TransferFail events at 0x7e2743451b1f3d2849e44cf67164bfe4538fd0f1 lack a matching PlayerWithdraw?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
