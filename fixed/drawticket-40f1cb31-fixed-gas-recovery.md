---
id: drawticket-40f1cb31-fixed-gas-recovery
format: 2
title: 'DrawTicket''s draws stop at EIP-8151: its proof check has a fixed 3,000 gas'
status: candidate
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  name: DrawTicket
  code: verified
  code_url: https://etherscan.io/address/0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f#code
  copies: 2
  family: 0ad1d896a6df6860f380aee2cf45425e
  upgradeable: 'no'
  admin: '0x5f7efa06f6380885697683c874db4123f7a3827d'
value:
  usd: 131
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: null
evidence_level: source
checks:
- id: gas
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile a fixed 3,000 gas
  line: 1181
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 1020
  for:
  - evidence-1
  - what
- id: sig1
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every proof's session signature goes through verifySig
  line: 1126
  for:
  - what
- id: key
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same verifySig
  line: 1057
  for:
  - notes
- id: cb
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only the oracle's callback sender can deliver a draw
  line: 1274
  for:
  - what
- id: skip
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed proof takes the empty branch
  line: 1276
  for:
  - evidence-2
  - what
- id: log
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: LogResults(_potName, _fromTicket, _toTicket, winningTicket);
  says: only a passed proof logs the winning ticket
  line: 1285
  for:
  - evidence-2
  - what
- id: oar
  source: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  file: DrawTicket.sol
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract uses Provable's resolver 0x1d3b...06ed
  line: 328
  for:
  - what
- id: ownernonce
  nonce: '0x5f7efa06f6380885697683c874db4123f7a3827d'
  is: 11166
  says: the owner has sent 11,166 transactions
  for:
  - notes
- id: no-proxy
  storage: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: no-setowner
  selector: '0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f'
  fn: setOwner(address)
  absent: true
  says: the code has no owner setter
  for:
  - notes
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
- drawticket-18dd9ae3-fixed-gas-recovery
---

## What happens

DrawTicket logs a winning ticket only if Provable's random proof passes; each proof signature check gets a fixed 3,000 gas, so under EIP-8151 no draw resolves. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0x40f1cb31363cb3dea9d6a23d57e37fee08a0e47f#code) logs the winning ticket only when the proof verifies; a failed proof does nothing.

## Reviewer notes

### Mechanism

The same code family as 0x18dd9ae3383de623db1ea37d8da5dde1dc74d356 (code hash 0xf1460eac91bc2019608d53a1045623832048a1abae201c64b153f5b80b066eb0), whose reviewed card (drawticket-18dd9ae3-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check getwin and what rests on it (whose), because it gives FAIL: DrawTicket.sol lines 1289-1290: function getWinningTicket(string potName, .
- Left out here: check withdraw and what rests on it (action, whose), because it gives FAIL: DrawTicket.sol lines 1311-1313: function withdrawETH() { require(msg.sende.
- Left out with those parts: check owner.
- Left out with those parts: check ownercode.
- Left out with those parts: check bal.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (drawticket-18dd9ae3-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
