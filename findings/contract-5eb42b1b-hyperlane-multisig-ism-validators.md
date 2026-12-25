---
id: contract-5eb42b1b-hyperlane-multisig-ism-validators
format: 2
title: Hyperlane Base merkle-root ISM trusts 3-of-5 ECDSA validators a Safe can replace
status: candidate
severity: LOW
justification: Three forged Base validator keys pass it; the Mailbox's owner Safe can reroute Base, or a key holder
  pause, by a call.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  name: StaticMerkleRootMultisigIsm
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5#code
  copies: 1
value:
  usd: 21934692
  whose: users
  basis: escrow
activity:
  txs_90d: 12
impact: funds-loss
action: Have the owner Safe point Base at a post-quantum ISM with set(8453, …) on the routing ISM, and pause the
  default ISM until then.
evidence_level: source
checks:
- id: vt
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the clone's fixed set is 5 validators with a threshold of 3
  for:
  - justification
  - what
- id: mt
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: moduleType()(uint8)
  is: '4'
  says: the clone reports the multisig ISM type of its implementation
  for:
  - notes
- id: clone
  bytecode: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for:
  - evidence-1
- id: noowner
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for:
  - notes
- id: args
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 86
  - 96
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for:
  - evidence-1
  - justification
  - what
- id: process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13115
  - 13159
  has: 'require( ism.verify(_metadata, _message), "Mailbox: ISM verification failed" ); // Deliver the message to
    the recipient. IMessageRecipient(recipient).handle{value: msg.value}('
  says: process is open to anyone; after version, destination and replay checks, the recipient's ISM verify decides
    delivery
  for:
  - what
- id: mb-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the Mailbox owner is a Safe
  for:
  - justification
- id: safe-thr
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner Safe needs 6 owner signatures
  for:
  - notes
- id: safe-ver
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: setdef
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13274
  has: function setDefaultIsm(address _module) public onlyOwner {
  says: the Mailbox owner replaces the default ISM by a call
  for:
  - justification
- id: default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  says: the Mailbox default ISM at the block
  for:
  - what
- id: top
  call: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
    - '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  - 2
  says: the default ISM requires both the routing ISM and the pausable ISM
  for:
  - what
- id: route-owner
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing ISM is owned by the same Safe
  for:
  - action
  - justification
- id: route-set
  source: '0xbbadb49b1fd1a0574c8d2b0589cd9b8a79452e67'
  file: contracts/isms/routing/DomainRoutingIsm.sol
  lines:
  - 65
  - 69
  has: function set(uint32 _domain, IInterchainSecurityModule _module) external onlyOwner { _set(_domain, address(_module));
  says: the routing ISM owner points an origin at another ISM by a call
  for:
  - action
  - justification
- id: pause-src
  source: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  file: contracts/isms/PausableIsm.sol
  lines:
  - 28
  - 36
  has: function pause() external onlyOwner {
  says: the pausable ISM rejects every message while paused; its owner pauses it
  for:
  - action
  - justification
- id: paused
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: paused()(bool)
  is: false
  says: the pausable ISM is not paused at the block
  for:
  - notes
- id: pauser
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: owner()(address)
  is: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  says: the pausable ISM's owner
  for:
  - action
  - justification
- id: pauser-eoa
  code: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: empty
  says: that owner is a plain key account
  for:
  - notes
- id: pause-gate
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: pause()()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: a plain address cannot pause
  for:
  - notes
- id: base-route
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: module(uint32)(address)
  args:
  - '8453'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: the routing ISM sends Base (domain 8453) to this aggregation ISM
  for:
  - action
  - what
- id: base-agg
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: Base messages pass when one of the two multisig clones verifies
  for:
  - what
- id: agg-src
  source: '0xc2ccfc65d2d5719e78a77ea5f6c10aa4cdec6719'
  file: contracts/isms/aggregation/AbstractAggregationIsm.sol
  lines:
  - 56
  - 70
  has: _threshold -= 1; } require(_threshold == 0, "!threshold");
  says: the aggregation counts each module that verifies until the threshold is met
  for:
  - what
- id: prover-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: recipientIsm(address)(address)
  args:
  - '0xec08fb4647f3f50d1162a578d481266687c60fc5'
  is: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  says: HyperProver uses the Mailbox default ISM
  for:
  - evidence-2
  - what
- id: prover-tx
  tx: '0x60d023cc97c83223847aae6f0d42d72350b4c0f6ce1ca8eedc3e5504d1aa5ec3'
  to: '0xc005dc82818d67af737725bd4bf75435d065d239'
  ok: true
  says: a message from Base was delivered to HyperProver through process
  for:
  - evidence-2
  - what
- id: prover-handle
  source: '0xec08fb4647f3f50d1162a578d481266687c60fc5'
  file: contracts/prover/HyperProver.sol
  lines:
  - 74
  - 85
  has: ) public payable only(MAILBOX) {
  says: HyperProver takes a message from the Mailbox and processes intent proofs from it
  for:
  - what
- id: prover-proof
  source: '0xec08fb4647f3f50d1162a578d481266687c60fc5'
  file: contracts/prover/BaseProver.sol
  lines:
  - 92
  - 99
  has: emit IntentProven(intentHash, claimant, destination);
  says: a delivered proof records a claimant for an intent
  for:
  - what
- id: digest
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/AbstractMerkleRootMultisigIsm.sol
  lines:
  - 49
  - 58
  has: bytes32 _signedRoot = MerkleLib.branchRoot(
  says: the signed digest covers a checkpoint root that a merkle proof ties to the message
  for:
  - notes
- id: "m-held"
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: "160947745220452"
  says: "M0's HubPortal holds 160,947,745.22 M"
  for:
  - what
  - evidence-3
  - notes
- id: "m-adapter"
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "supportedBridgeAdapter(uint32,address)(bool)"
  args: [8453, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from Base through its Hyperlane adapter 0xfcc1d596"
  for:
  - what
  - evidence-3
  - notes
- id: "m-default"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the adapter names no module, so the Mailbox's default applies"
  for:
  - what
  - evidence-3
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000002105000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001005c1a6b4f000000000000000000009261912e6764000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Base has the portal pay all of it to an address it names"
  for:
  - what
  - evidence-3
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000002105000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001005c1a6b4f00000000000000000000926191c6fde4000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0xdb42144d"
  says: "the same message for 10 M more is refused, so the M paid is the portal's own"
  for:
  - notes
- id: "ezeth-lockbox"
  call: "0xbf5495efe5db9ce00f80364c8b423567e58d2110"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc8140da31e6bca19b287cc35531c2212763c2059"]
  is: "10615657819830088946009"
  says: "the lockbox 0xc8140da3 holds 10,615.66 ezETH"
  for:
  - what
  - notes
- id: "ezeth-release"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Base takes 1,000 ezETH out of that lockbox"
  for:
  - what
  - notes
- id: "ezeth-limit"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003643aa647986040000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x0b6842aa"
  says: "the same message for 1,001 ezETH is refused"
  for:
  - notes
- id: "ezeth-second"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a2400000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000001bbd535438a5f17f960c599f5645680c0ed4dc46"
  says: "the second check of the ezETH route sends Base messages to 0x1bbd5354"
  for:
  - notes
- id: "ezeth-second-one"
  call: "0x1bbd535438a5f17f960c599f5645680c0ed4dc46"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a2400000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005667ee8fd27d136ca8b9825c833781a10eaa3161000000000000000000000000ec369d8e39f7049107e50e96fdb5769348047242"
  says: "0x1bbd5354 wants one of its two modules, 0xec369d8e among them"
  for:
  - notes
- id: "ezeth-second-set"
  call: "0xec369d8e39f7049107e50e96fdb5769348047242"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25ba4ee5268cbfb8d69bac531aa10368778702bd", "0xe957310e17730f29862e896709cce62d24e4b773"], 1]
  says: "that second committee needs one signature"
  for:
  - notes
- id: "own-holds"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67899664446ccfadf75e0d3f5668be262acd1069"]
  is: "243895473662"
  says: "the route 0x67899664 holds 243,895.47 USDC"
  for:
  - notes
- id: "own-ism"
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  fn: "interchainSecurityModule()(address)"
  is: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  says: "that route names its own module"
  for:
  - notes
- id: "own-path-1"
  call: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000003ede2f2e4ba434242eb1865f52d279da43cbfd02000000000000000000000000435e9f0e54af1e0c37a6075233059f7625f2cfc900000000000000000000000052d10c47e9e4a20e4561271a8440e32c44c00f45"
  says: "for a message from Base to it, 0xa076bf16 passes the check on to 0x3ede2f2e"
  for:
  - notes
- id: "own-path-2"
  call: "0x3ede2f2e4ba434242eb1865f52d279da43cbfd02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b05bbc4793d8db2b87115bb7e6304f0216a8c6eb"
  says: "for a message from Base to it, 0x3ede2f2e passes the check on to 0xb05bbc47, the Mailbox's default module"
  for:
  - notes
- id: "own-x"
  source: "0x36fda966cffff8a9cdc814f546db0e6378bfef35"
  file: "TestRecipient.sol"
  lines: [7657, 7659]
  has: "lastData = _data;"
  says: "the one route that skips the default is a test contract: a message only sets its last sender and data"
  for:
  - notes
- id: "switch"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the Mailbox's owner names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "switch-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (implementation sources from Sourcify, full read of the live default-ISM tree, historical default
    ISM reads, Mailbox Process events)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5eb42b1b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-5): a live immutable Hyperlane multisig ISM clone for Base (3 of 5 validators):
    the default ISM accepts it alone for Base messages unless the pausable ISM is paused, so three forged validator
    keys reach recipients such as HyperProver; the 6-of-10 owner Safe can reroute Base and a live key can pause:
    LOW (candidate). Re-rated MEDIUM to LOW. Refuter agreed (wording notes: the validators are fixed; the Safe replaces
    the route).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run. Forged M and ezETH messages pay out; every route but a test contract defers to the Mailbox's default at the block, so one Safe can switch them: LOW holds."
  claims: "7a5a2202f4382dc81074af347b0a73328f9dc27e18ef0c69abfbf0ca98486a91"
related: []
---

## What happens

This clone passes a message from Base when 3 of its 5 fixed validators sign it with ECDSA. Three forged keys can fake one and take the 160.9 million M in M0's portal. Other routes from Base stand for about $21.9 million more, most of it ezETH in a lockbox.

## Evidence

- [verify](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers threshold ECDSA signatures and matches them to the clone's fixed validators in order.
- A [Base message to HyperProver](https://etherscan.io/tx/0x60d023cc97c83223847aae6f0d42d72350b4c0f6ce1ca8eedc3e5504d1aa5ec3) was delivered through the default ISM.
- [M0's portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd) holds 160,947,745.22 M and pays it out on a message from Base that this module passes.

## Reviewer notes

### Mechanism

The 342-byte clone is a meta-proxy of 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm); its validators and threshold (3 of 5) are appended to its code and cannot change, and it has no owner. Mailbox.process is open to anyone. recipientIsm returns the app's ISM or the default 0xb05bbc47, a static 2-of-2 aggregation of the routing ISM 0xb9343ec5 and the PausableIsm 0xcb6e681c (not paused). The routing ISM sends Base (8453) to 0x53718f08, a 1-of-2 aggregation of 0x5eb42b1b (merkle-root) and 0xeb2a48dd (message-id), the same five validators. AbstractMultisigIsm.verify recovers threshold signatures over the checkpoint digest and requires them in validator order. The forger writes the sender too, so an app's check of the sender doesn't help. Fix paths: the Mailbox owner, a 6-of-10 Safe 1.3.0, owns the routing ISM (set, onlyOwner) and can replace the default ISM (setDefaultIsm). The PausableIsm's owner 0x60cc386c, a plain key account, can pause every default-ISM delivery. Both sign with ECDSA keys too. At the block 142 contracts take Base messages that this clone passes, 36 of them through a module of their own. All but one of those modules hand the check on to the Mailbox's default, so the Safe's setDefaultIsm switches them too; the exception, 0x36fda966, is a test contract that only stores the last message. Value basis escrow: ETH and priced tokens the routes hold, and three lockboxes (10,615.66 ezETH, at most 1,000 at a time, a limit that refills; 356,637.18 USDT; 28.51 XAUt). The ezETH route also wants one signature of a second committee, 0xec369d8e; one of the five validators here sits on it too. M0's HubPortal (0xd925c84b) sets no limit for Base; M has no price in the repository's token list, so value.usd leaves it out. The twin guards the same routes: don't add the two.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Funds in the clone: it holds none. The value counts what routes from Base hold or release.
- Ruled out: An in-place fix: the clone has no owner and its validators are code; the fix is a reroute, which one Safe can do. The twin 0xeb2a48dd carries the same set and is its own card.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: counted what routes from Base release, M0's M among it, and answered the open question: 36 of 142 routes name their own module, and all but a test contract defer to the Mailbox's default, so LOW stands.
