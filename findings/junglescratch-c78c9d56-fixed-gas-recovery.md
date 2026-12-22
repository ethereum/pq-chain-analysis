---
id: junglescratch-c78c9d56-fixed-gas-recovery
format: 2
title: 'JungleScratch: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  name: JungleScratch
  code: verified
  code_url: https://etherscan.io/address/0xc78c9d561cd66d1ab28cc0643a1941b93915629b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc16b4023b40ced846fb3b7de592380f3d9a44617'
value:
  usd: 502
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Set LimitEther to 0 with OwnerManage so no one buys a ticket whose draw needs Provable to warm the signer.
evidence_level: source
checks:
- id: gas
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1168
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1326
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: ver
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1007
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: skip
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1328
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0) {
  says: a ticket is scratched only when the Ledger proof passes; otherwise nothing happens
  for:
  - justification
  - what
- id: ticket
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1420
  has: TicketPool[queryId] = Ticket(msg.sender,false,false,times,0);
  says: a bought ticket waits for its callback
  for:
  - what
- id: limit
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1410
  has: require(msg.value <= LimitEther);
  says: a ticket must not cost more than LimitEther
  for:
  - action
  - what
- id: ownerexit
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1298
  has: if((address(this).balance - withdrawEther_) >= 100 ether){
  says: the owner can withdraw only while at least 100 ETH would stay
  for:
  - evidence-2
  - what
- id: owe
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1311
  has: require(TicketPool[_queryId].game_result != 0);
  says: chargeOwe pays only a result a callback set
  for:
  - what
- id: lim
  call: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  fn: LimitEther()(uint256)
  is: '40000000000000000'
  says: tickets of 0.02 and 0.04 ETH can be bought at the block
  for:
  - what
- id: owner
  call: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  fn: owner()(address)
  is: '0xc16b4023b40ced846fb3b7de592380f3d9a44617'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xc16b4023b40ced846fb3b7de592380f3d9a44617'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xc16b4023b40ced846fb3b7de592380f3d9a44617'
  is: 18
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  is: '278366260247347200'
  says: ETH held at the block
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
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
- id: setlimit
  source: '0xc78c9d561cd66d1ab28cc0643a1941b93915629b'
  file: JungleScratch.sol
  line: 1302
  has: LimitEther = LimitEther_;
  says: the owner sets LimitEther
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c78c9d56, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Jungle Scratch: tickets are drawn only through a fixed 3,000-gas proof check, no update path;
    under EIP-8151 tickets are never drawn or refunded, and the owner withdraws only above 100 ETH (0.278 ETH held),
    so the funds lock: funds-locked; the action sets LimitEther to 0. Re-rated MEDIUM to CRITICAL by the PQ-14 rule.
    Refuter agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by gas (line 1168), cb-sender (line 1326), skip, ownerexit and bal: players lose, only Provable's callback sender could warm the signer."
  claims: "3c141aaeb96384907c2dc3e743db6baa7a7f1e65a04d11e35c11efdd860a9339"
related: []
---

## What happens

JungleScratch's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and no ticket is drawn or refunded; its 0.28 ETH stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc78c9d561cd66d1ab28cc0643a1941b93915629b#code) calls the precompile with a fixed 3,000 gas.
- [OwnerManage](https://etherscan.io/address/0xc78c9d561cd66d1ab28cc0643a1941b93915629b#code) sends the owner ETH only while 100 ETH would stay in the contract.

## Reviewer notes

### Mechanism

buy_tickey (0.02, 0.04 or 0.06 ETH, at most LimitEther, 0.04 ETH at the block) stores a ticket and sends a Provable random query. __callback checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode; verifySig compares the recovered address with the Ledger key, recovering through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails, no proof verifies, and the callback does nothing: the ticket is never played or paid, and there is no refund. The ETH leaves only as prizes (callback send, or chargeOwe for a result a callback set) or through OwnerManage, which pays the owner only while at least 100 ETH would remain; the contract holds 0.278 ETH, so with no draws nothing can take it out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the contract is no proxy, the gas is a literal in safer_ecrecover, and OwnerManage changes only the callback gas, its price and LimitEther.
- Ruled out: an owner exit: OwnerManage transfers only when balance minus the amount is at least 100 ETH; a larger amount wraps that subtraction but the transfer then exceeds the balance.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### Questions

- Whose is the 0.28 ETH: are any winnings owed (Owe events at 0xc78c9d561cd66d1ab28cc0643a1941b93915629b without a later OwePay for the same queryId)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
