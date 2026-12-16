---
id: functionscoordinator-8b515383-rotate-signer-before-migrating
format: 2
title: Functions coordinator signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can replace signers with setConfig first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  name: FunctionsCoordinator
  code: verified
  code_url: https://etherscan.io/address/0x8b51538396e5f79b3607720c63e7bc6dee1495b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with setConfig before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/ocr/OCR2Base.sol
  line: 355
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/ocr/OCR2Base.sol
  lines:
  - 356
  - 358
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the Signer role, and each signer counts once
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/ocr/OCR2Base.sol
  lines:
  - 329
  - 335
  has: expectedNumSignatures = (configInfo.n + configInfo.f) / 2 + 1;
  says: with unique reports, (n + f) / 2 + 1 signatures are required
  for:
  - evidence-2
  - what
- id: unique
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/FunctionsCoordinator.sol
  line: 48
  has: OCR2Base(true)
  says: the coordinator is built with uniqueReports set to true
  for:
  - evidence-2
  - what
- id: nf
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000401'
  says: the stored config has f = 1 and n = 4 signers, so 3 signatures are needed
  for:
  - evidence-2
  - what
- id: s0
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x000000000000000000000000d76e4dc3f7d3e5b4244bf828d66f53ccdfe0d36c'
  says: the first stored signer is 0xd76e...d36c
  for:
  - evidence-2
  - what
- id: s1
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1'
  is: '0x000000000000000000000000b09364b19fd03610be8dd4325542db1e00499423'
  says: the second stored signer is 0xb093...9423
  for:
  - evidence-2
  - what
- id: s2
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db2'
  is: '0x000000000000000000000000d39cb184c35700427738a095500ba92860bfa097'
  says: the third stored signer is 0xd39c...a097
  for:
  - evidence-2
  - what
- id: s3
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db3'
  is: '0x000000000000000000000000ee1d403f2618fac21f0f2bc5e134ff67b172c39c'
  says: the fourth stored signer is 0xee1d...c39c
  for:
  - evidence-2
  - what
- id: c0
  code: '0xd76e4dc3f7d3e5b4244bf828d66f53ccdfe0d36c'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: c1
  code: '0xb09364b19fd03610be8dd4325542db1e00499423'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: c2
  code: '0xd39cb184c35700427738a095500ba92860bfa097'
  is: empty
  says: the third signer has no code
  for:
  - evidence-2
- id: c3
  code: '0xee1d403f2618fac21f0f2bc5e134ff67b172c39c'
  is: empty
  says: the fourth signer has no code
  for:
  - evidence-2
- id: report
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/FunctionsBilling.sol
  line: 273
  has: _getRouter().fulfill(
  says: a verified report's results are passed to the router's fulfill
  for:
  - what
- id: rotate
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/ocr/OCR2Base.sol
  lines:
  - 119
  - 126
  has: checkConfigValid(_signers.length, _transmitters.length, _f) onlyOwner {
  says: setConfig, callable by the owner, sets a new signer list
  for:
  - action
  - justification
- id: clear
  source: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  file: src/v0.8/functions/dev/1_0_0/ocr/OCR2Base.sol
  lines:
  - 138
  - 157
  has: s_signers.push(args.signers[i]);
  says: setConfig removes the old signers and stores the new ones
  for:
  - action
- id: owner
  call: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: the coordinator's owner is 0x21f7...73ca
  for:
  - action
  - justification
- id: owner-threshold
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  is: '4'
  says: the coordinator's owner is a Safe that needs 4 owner signatures
  for:
  - action
- id: owner-nonce
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: nonce()(uint256)
  is: '2252'
  says: the coordinator's owner Safe has executed 2,252 transactions
  for:
  - action
- id: no1271
  selector: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the coordinator's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: router-imm
  bytecode: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  has: 65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6
  says: the coordinator's code holds the router address 0x65dc...4bd6
  for:
  - what
- id: route
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: getContractById(bytes32)(address)
  args:
  - '0x66756e2d657468657265756d2d6d61696e6e65742d3100000000000000000000'
  is: '0x2557392efb550ddee9b8799ea478e624e964d49b'
  says: the router sends the id fun-ethereum-mainnet-1 to coordinator 0x2557...d49b
  for:
  - what
- id: newer
  call: '0x2557392efb550ddee9b8799ea478e624e964d49b'
  fn: typeAndVersion()(string)
  is: Functions Coordinator v1.3.1
  says: the routed coordinator is Functions Coordinator v1.3.1
  for:
  - what
- id: proposed
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  data: '0xbadc3eb6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the router has no proposed route change pending
  for:
  - what
- id: router-send
  source: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  file: src/v0.8/functions/dev/1_0_0/FunctionsRouter.sol
  line: 202
  has: IFunctionsCoordinator coordinator = IFunctionsCoordinator(getContractById(donId));
  says: sendRequest forwards a request to the coordinator routed for its DON id
  for:
  - what
- id: router-propose
  source: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  file: src/v0.8/functions/dev/1_0_0/FunctionsRouter.sol
  lines:
  - 507
  - 510
  has: ) external override onlyOwner {
  says: proposeContractsUpdate, callable by the router's owner, proposes new routes
  for:
  - what
- id: router-update
  source: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  file: src/v0.8/functions/dev/1_0_0/FunctionsRouter.sol
  line: 539
  has: function updateContracts() external override onlyOwner {
  says: updateContracts, callable by the router's owner, applies the proposed routes
  for:
  - what
- id: router-owner
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: owner()(address)
  is: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  says: the router's owner is 0xcc4b...950d
  for:
  - what
- id: router-threshold
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: getThreshold()(uint256)
  is: '4'
  says: the router's owner is a Safe that needs 4 owner signatures
  for:
  - what
- id: owner-version
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: VERSION()(string)
  is: 1.1.1
  says: the coordinator's owner reports Safe version 1.1.1
  for:
  - notes
- id: router-version
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: VERSION()(string)
  is: 1.3.0
  says: the router's owner reports Safe version 1.3.0
  for:
  - notes
- id: tx
  tx: '0xfb979261a40728367d0702c73c686f95a82af5a55c74d730eb4ed5f3fdfd714e'
  to: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  ok: true
  says: a transmit to this coordinator succeeded on chain
  for:
  - evidence-3
- id: switch-before
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: getContractById(bytes32)(address)
  args:
  - '0x66756e2d657468657265756d2d6d61696e6e65742d3100000000000000000000'
  is: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  at: 18692845
  says: until block 18,692,845 the router routed fun-ethereum-mainnet-1 to this coordinator
  for:
  - what
- id: switch-after
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: getContractById(bytes32)(address)
  args:
  - '0x66756e2d657468657265756d2d6d61696e6e65742d3100000000000000000000'
  is: '0xca89dd653ea2b2130d7918e08bff229e44c9123d'
  at: 18692846
  says: from block 18,692,846 the route points to another coordinator
  for:
  - what
- id: route-back
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  from: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  data: '0x3e871e4d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000166756e2d657468657265756d2d6d61696e6e65742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000008b51538396e5f79b3607720c63e7bc6dee1495b3'
  is: 0x
  says: the router's owner can propose routing fun-ethereum-mainnet-1 back to this coordinator
  for:
  - what
- id: not-paused
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: paused()(bool)
  is: 'false'
  says: the router is not paused, so fulfill and timeoutRequests run
  for:
  - what
- id: pend-c1
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0xf807a4e6a73d002368fbc31674c9d020b737614c3a75f2aa739aece97ea7c3c5'
  is: '0x26461ca74f38e325ab86e3bff03942f36d87905c1c44c25929fa448f1ac22a3b'
  says: the coordinator still stores the commitment of request 0x8ce51af0... (subscription 1)
  for:
  - what
- id: pend-c2
  storage: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  slot: '0xd4e26d01747c65312869425c2617ce5f5d4f57ecbf57d4c07ca41eb74128f734'
  is: '0x8fe54f4a33677ac06507db5219939614fc6fcede7b5b3f022ec908b9f92179e1'
  says: the coordinator still stores the commitment of request 0x7ae2d188... (subscription 3)
  for:
  - what
- id: pend-r1
  storage: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  slot: '0x65e1d827b742839d4d530f362805eadd5d7203236a7126361a4037ba6e2a11b5'
  is: '0x26461ca74f38e325ab86e3bff03942f36d87905c1c44c25929fa448f1ac22a3b'
  says: the router still stores the same commitment for request 0x8ce51af0...
  for:
  - what
- id: pend-r2
  storage: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  slot: '0xfc5c32e38acea1145b9f1735ee8f13d19d61cded2f7c4d98acc8ddd213df08d9'
  is: '0x8fe54f4a33677ac06507db5219939614fc6fcede7b5b3f022ec908b9f92179e1'
  says: the router still stores the same commitment for request 0x7ae2d188...
  for:
  - what
- id: sub1
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  data: '0xa47c76960000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000007ce66c50e2840000000000000000000000000000c25a6b0c0c8c45e484cc0cdd1c7d79460010296f00000000000000000000000000000000000000000000000010b5018b69c31430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff709faafa0c90261584ef0e1cdf9435d49dac14'
  says: subscription 1 holds 9 LINK and still blocks 1.2039 LINK for its pending request
  for:
  - what
- id: sub3
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  data: '0xa47c76960000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000049961074d05af7c8000000000000000000000000f9bf35761ec84f1952704de5ddb23a683af31a9a0000000000000000000000000000000000000000000000002cb14d0b04e21640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002969f388243f13e907c5f7765c11b38b58b875e6'
  says: subscription 3 holds about 5.30 LINK and still blocks 3.2204 LINK for its pending request
  for:
  - what
- id: fulfill-guard
  source: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  file: src/v0.8/functions/dev/1_0_0/FunctionsRouter.sol
  lines:
  - 310
  - 318
  has: if (msg.sender != commitment.coordinator) {
  says: the router's fulfill accepts the coordinator named in the commitment, not the current route
  for:
  - what
- id: timeout-anyone
  source: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  file: src/v0.8/functions/dev/1_0_0/FunctionsSubscriptions.sol
  line: 504
  has: function timeoutRequests(FunctionsResponse.Commitment[] calldata requestsToTimeoutByCommitment) external
    override {
  says: timeoutRequests has no owner guard
  for:
  - notes
- id: feed-ok
  call: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  fn: getWeiPerUnitLink()(uint256)
  is: '5120117464318263'
  says: the price read used in fulfilment does not revert at the block
  for:
  - what
- id: setconfig-owner
  call: '0x8b51538396e5f79b3607720c63e7bc6dee1495b3'
  from: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000040000000000000000000000001111111111111111111111111111111111111111000000000000000000000000d76e4dc3f7d3e5b4244bf828d66f53ccdfe0d36c000000000000000000000000d39cb184c35700427738a095500ba92860bfa097000000000000000000000000ee1d403f2618fac21f0f2bc5e134ff67b172c39c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000ea47a1374f4892cdfc2307016a463abcc0c66852000000000000000000000000723def6e1e05de717b5b8558794031f5d9f18a69000000000000000000000000d25baa7caefe6d448111f985ff78c0785f7d478d00000000000000000000000094274f778b33d6835a5df55bb3283dd03ff9865d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the coordinator's owner can replace a signer with setConfig at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8b515383, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the path is not only dormant for new requests; two September 2023 requests (subscriptions
    1 and 3) are still pending in this coordinator and the router, the router is unpaused and does not check route
    or timeout in fulfill, so a 3-of-4 signed transmit here can still fulfill them (anyone may time them out instead);
    the card should state this alongside the route-back by the router''s owner (the card was edited after this answer)'
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: dormant for new requests (routed to a newer coordinator, the router
    owner can route back), but two pending requests can still be fulfilled here by 3 of 4 signers. ECDSA-only, the
    owner Safe can replace signers; PQ-17 INFORMATIONAL, candidate while another DON id routing here is open.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 stored EOA signers recovered via ecrecover (OCR2Base.sol:355-358); route reads show it dormant for new requests, two pending commitments still fulfillable; setConfig simulated"
  claims: "7eb6a25513b5478c974cc08edef17f7a3d56562d793a95e206efdc3897f97764"
related: []
---

## What happens

Oracle results need ECDSA signatures of 3 of its 4 stored signers. Dormant for new requests, sent to a newer coordinator unless the router's owner routes them back; two old pending requests can still be fulfilled here. A signer with real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x8b51538396e5f79b3607720c63e7bc6dee1495b3#code) recovers each report signature with ecrecover and requires a stored signer.
- At the block the [coordinator](https://etherscan.io/address/0x8b51538396e5f79b3607720c63e7bc6dee1495b3) stores 4 signers, none with code, and needs 3 of them per report.
- A [transmit](https://etherscan.io/tx/0xfb979261a40728367d0702c73c686f95a82af5a55c74d730eb4ed5f3fdfd714e) by a node succeeded on this coordinator.

## Reviewer notes

### Mechanism

transmit (OCR2Base.sol 302-365) checks the config digest, the calldata length, the signature count and that the sender is a stored transmitter, then recovers each signature with the ecrecover builtin and requires a stored Signer, once each. With uniqueReports true it needs (n + f) / 2 + 1 signatures; storage holds n = 4 and f = 1, so 3. _report calls _fulfillAndBill, which matches the stored request commitment and calls the router's fulfill. setConfig, callable by the owner (a Safe 1.1.1 with a threshold of 4 and nonce 2252), replaces the signers; a simulated call from it succeeds. The router routed fun-ethereum-mainnet-1 here until block 18,692,845 and to another coordinator from 18,692,846; at the block it routes to a v1.3.1 coordinator, no change is proposed, and its owner, a Safe 1.3.0 with a threshold of 4, can propose this coordinator again (simulated). Two request commitments, for subscriptions 1 and 3, are still stored here and in the router; the router is not paused, its fulfill checks the commitment's coordinator, not the current route, and both subscriptions still hold LINK. timeoutRequests on the router has no owner guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature(bytes32,bytes) selector and transmit has no such call (lines 354-361).
- Ruled out: a fixed gas amount: transmit calls the ecrecover builtin with all gas; the dossier lists no replay.
- Ruled out: a signature checked later: each signature is checked in the transmit call that uses it.
- Ruled out: closed for good: two pending requests can still be fulfilled here, and the router's owner can route new requests back.

### Questions

- Does any other DON id route to this coordinator? That would make the path live for new requests; it needs the router's ContractUpdated logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
