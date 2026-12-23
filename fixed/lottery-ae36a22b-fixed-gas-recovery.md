---
id: lottery-ae36a22b-fixed-gas-recovery
format: 2
title: Lottery's fixed 3,000-gas recovery stops every draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  name: Lottery
  code: verified
  code_url: https://etherscan.io/address/0xae36a22bde48b53c9ee5b68383828c5c90272de2#code
  copies: 6
  family: 1d978b805a8747dc2d2ea6617a7a891e
  upgradeable: 'no'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Pause ticket sales with pause() from the owner account and move the game to a contract that gives the recovery
  all gas.
evidence_level: source
checks:
- id: gas
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1002
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 838
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 875
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: cb
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1180
  has: require (msg.sender == oraclize_cbAddress());
  says: only the Provable callback sender can settle a room
  for:
  - what
- id: skip
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1183
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed Ledger proof takes the refund branch
  for:
  - evidence-2
  - what
- id: refund
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1185
  has: rooms[_queryId].player1.transfer(ante);
  says: the refund branch sends each player's ante back
  for:
  - evidence-2
  - what
- id: pay
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1199
  has: pay (random, _queryId);
  says: only a passed proof pays the winner
  for:
  - evidence-2
  - what
- id: setproof
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1097
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: pausefn
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1146
  has: paused = true;
  says: the owner can pause ticket sales
  for:
  - action
- id: killfn
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1337
  has: owner.transfer(this.balance);
  says: kill sends the whole balance to the owner
  for:
  - notes
- id: room
  source: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  file: Lottery.sol
  line: 1297
  has: private_rooms[roomid].player1= msg.sender;
  says: a private room records its creator, who paid a ticket
  for:
  - notes
- id: no-proxy
  storage: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  storage: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  slot: '0x9'
  is: '0x000000000000000000000000b12d03b2382dea5c4a99b6d64969d3f4ff9c0956'
  says: the owner (private variable, slot 9)
  for:
  - action
- id: ownercode
  code: '0xb12d03b2382dea5c4a99b6d64969d3f4ff9c0956'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xb12d03b2382dea5c4a99b6d64969d3f4ff9c0956'
  is: 10
  says: the owner has sent transactions
  for:
  - action
- id: pause
  call: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  fn: pause()()
  from: '0xb12d03b2382dea5c4a99b6d64969d3f4ff9c0956'
  is: ''
  says: a simulated pause from the owner succeeds
  for:
  - action
- id: pausex
  call: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  fn: pause()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: kill
  call: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  fn: kill()()
  from: '0xb12d03b2382dea5c4a99b6d64969d3f4ff9c0956'
  is: ''
  says: a simulated kill from the owner succeeds
  for:
  - notes
- id: open
  call: '0xae36a22bde48b53c9ee5b68383828c5c90272de2'
  fn: paused()(bool)
  is: 'false'
  says: ticket sales are open at the block
  for:
  - what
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
reviews: []
related:
- lottery-c7eae23c-fixed-gas-recovery
---

## What happens

Lottery draws each two-player room in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every draw refunds instead. Sales are open. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xae36a22bde48b53c9ee5b68383828c5c90272de2#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xae36a22bde48b53c9ee5b68383828c5c90272de2#code) refunds the antes when the Ledger proof fails; only a passed proof pays a winner.

## Reviewer notes

### Mechanism

The same code family as 0xc7eae23c737b5c53ea661a2110e6c60402036445 (code hash 0xbeaab82489bec311b0c000c02acec1485a1740511738a887c6a6a31a563ab031), whose reviewed card (lottery-c7eae23c-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check ticket and what rests on it (whose), because it gives FAIL: 1639000000000000000.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out here: check rooms and what rests on it (whose), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check room0 and what rests on it (whose), because it gives FAIL: 0x0000000000000000000000000000000000000000, 0x0000000000000000000000000000.
- Left out with those parts: check bal.
- Left out with those parts: check count.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (lottery-c7eae23c-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
