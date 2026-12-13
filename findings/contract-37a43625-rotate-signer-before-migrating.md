---
id: contract-37a43625-rotate-signer-before-migrating
format: 2
title: Peg-in acknowledgments stop counting for operation keys moved to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operation key moves to real code; each party can rotate its key first with setOperationEthKey.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37a436253454c718d33d271bd829d15d7d372300'
  code: bytecode
  code_url: https://etherscan.io/address/0x37a436253454c718d33d271bd829d15d7d372300#code
  proxy_of: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  copies: 3
  family: 6af391e447c598b6192f97e67f1250fa
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 75
impact: liveness
action: Have each party rotate its operation key with setOperationEthKey, and let older peg-ins finish, before that
  key's account takes real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: 60015afa
  says: the vault library calls the ecrecover precompile (address 1) and forwards all remaining gas
  for:
  - evidence-3
  - justification
  - what
- id: len65
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: fce698f7
  says: the library carries OpenZeppelin ECDSA's signature-length error, so it recovers 65-byte ECDSA signatures
  for:
  - evidence-3
  - what
- id: libnoerc
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: libnolegacy
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: 20c13b0b
  absent: true
  says: the library holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-3
  - what
- id: a082noerc
  bytecode: '0xa082ba4532d9f0fd7da36373df2244dd1ec0de62'
  has: 1626ba7e
  absent: true
  says: the second library the implementation calls holds no ERC-1271 selector either
  for:
  - evidence-3
- id: implnoerc
  bytecode: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: implnolegacy
  bytecode: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-3
  - what
- id: libcall
  bytecode: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  has: 739dfb6cf2d486aa95db0b209721905155f964c218
  says: the implementation names the vault library as a constant it delegate-calls
  for:
  - what
- id: libsel
  bytecode: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  has: 6339b2b9c560e21b
  says: the implementation builds the library selector 0xe6cae714 (0x39b2b9c5 shifted left by 2), which both acknowledgment
    functions call
  for:
  - what
- id: selbatch
  selector: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  fn: submitPeginACKBatch((bytes32,bytes)[])
  says: the implementation has submitPeginACKBatch
  for:
  - what
- id: selone
  selector: '0x49b8c6bb9dee089115d956aad1d33db8da3a819b'
  fn: submitPeginACK(bytes32,bytes)
  says: the implementation has submitPeginACK
  for:
  - what
- id: epochsel
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: 63438f5bcf
  says: the library asks the application registry getOperationEthKeyAtEpoch(address,address,uint64) for app keeper
    keys
  for:
  - notes
- id: epochsel2
  bytecode: '0x9dfb6cf2d486aa95db0b209721905155f964c218'
  has: 63b6de7ab1
  says: the library asks getOperationEthKeyAtEpoch(address,uint64) for challenger and vault provider keys
  for:
  - notes
- id: tx
  tx: '0x97e50638637683679ae740c4483df4500df9ff62bd06e1d87bb25c24f7e03317'
  to: '0x37a436253454c718d33d271bd829d15d7d372300'
  ok: true
  says: a real submitPeginACKBatch with five signatures succeeded on this address
  for:
  - evidence-1
  - what
- id: ackvp
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: vaultACKs(bytes32,address)(bool)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  - '0xed37c6d9fa7bc396a5b3dd39da21831e02699a83'
  is: true
  says: the vault's acknowledgment from operation key 0xed37c6d9fa7bc396a5b3dd39da21831e02699a83 is recorded
  for:
  - evidence-1
  - what
- id: ackk1
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: vaultACKs(bytes32,address)(bool)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  - '0x0c1556cc925007e7ec27905b281f59f91f50658e'
  is: true
  says: the vault's acknowledgment from operation key 0x0c1556cc925007e7ec27905b281f59f91f50658e is recorded
  for:
  - evidence-1
  - what
- id: ackk2
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: vaultACKs(bytes32,address)(bool)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  - '0x53ac51ab198950249a76ba3e3eaa97375cdac86a'
  is: true
  says: the vault's acknowledgment from operation key 0x53ac51ab198950249a76ba3e3eaa97375cdac86a is recorded
  for:
  - evidence-1
  - what
- id: acku1
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: vaultACKs(bytes32,address)(bool)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  - '0xf8b314c4e68080af01ee914c907455e6e7e9ca72'
  is: true
  says: the vault's acknowledgment from operation key 0xf8b314c4e68080af01ee914c907455e6e7e9ca72 is recorded
  for:
  - evidence-1
  - what
- id: acku2
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: vaultACKs(bytes32,address)(bool)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  - '0x1d7ad61fe1b8f4e96127844fa306110a78540eda'
  is: true
  says: the vault's acknowledgment from operation key 0x1d7ad61fe1b8f4e96127844fa306110a78540eda is recorded
  for:
  - evidence-1
  - what
- id: vpof
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: getVaultProvider(bytes32)(address)
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  is: '0x29a4686781fb37d1b14d27f663fcd74da97c74d0'
  says: the vault's provider
  for:
  - evidence-1
  - what
- id: keyvp
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: getOperationEthKeyAtEpoch(address,uint64)(address)
  args:
  - '0x29a4686781fb37d1b14d27f663fcd74da97c74d0'
  - 1
  is: '0xed37c6d9fa7bc396a5b3dd39da21831e02699a83'
  says: the vault provider's operation key at epoch 1
  for:
  - evidence-1
  - what
- id: keyk1
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: getOperationEthKeyAtEpoch(address,address,uint64)(address)
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0x209a705d8a3e64aabce37ee2334f52c72777cc59'
  - 4
  is: '0x0c1556cc925007e7ec27905b281f59f91f50658e'
  says: the first app keeper's operation key at epoch 4
  for:
  - evidence-1
  - what
- id: keyk2
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: getOperationEthKeyAtEpoch(address,address,uint64)(address)
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  - 4
  is: '0x53ac51ab198950249a76ba3e3eaa97375cdac86a'
  says: the second app keeper's operation key at epoch 4
  for:
  - evidence-1
  - what
- id: keyu1
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: getOperationEthKeyAtEpoch(address,uint64)(address)
  args:
  - '0xbdc9d4f62f0d85827b537dd5fa2e6534520fb09c'
  - 2
  is: '0xf8b314c4e68080af01ee914c907455e6e7e9ca72'
  says: the first challenger's operation key at epoch 2
  for:
  - evidence-1
  - what
- id: keyu2
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: getOperationEthKeyAtEpoch(address,uint64)(address)
  args:
  - '0x9f11bf6c5e65fd14027a6e778e7ca0d8d934a28b'
  - 2
  is: '0x1d7ad61fe1b8f4e96127844fa306110a78540eda'
  says: the second challenger's operation key at epoch 2
  for:
  - evidence-1
  - what
- id: oldkey
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: getOperationEthKeyAtEpoch(address,uint64)(address)
  args:
  - '0xbdc9d4f62f0d85827b537dd5fa2e6534520fb09c'
  - 0
  is: '0xbdc9d4f62f0d85827b537dd5fa2e6534520fb09c'
  says: at an earlier epoch the same challenger's key is still its earlier one
  for:
  - action
  - evidence-2
- id: keepers
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: getVaultKeepersByVersion(address,uint16)((address,bytes32)[])
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - 1
  is:
  - - '0x209a705d8a3e64aabce37ee2334f52c72777cc59'
    - '0xf36560c13c8c5fc75d45cf96716e0597fecbcbb6a518c5c357a42fdfc72ad1f4'
  - - '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
    - '0xe795576172c94a09d107753490dd29a3199bea5cefe96eca729d166f3e31e026'
  says: the application's app keepers in version 1
  for:
  - evidence-1
  - what
- id: ucs
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: getUniversalChallengersByVersion(uint16)((address,bytes32)[])
  args:
  - 1
  is:
  - - '0xbdc9d4f62f0d85827b537dd5fa2e6534520fb09c'
    - '0x3e2592a99412d1fc53fe283a22443c600c732facd391ed6fb1ef06aea6b50a95'
  - - '0x9f11bf6c5e65fd14027a6e778e7ca0d8d934a28b'
    - '0x133ca51ee21546e6e2164268b7fb6b1133e7e0bdb95432ca06bac952790830bd'
  says: the universal challengers in version 1
  for:
  - evidence-1
  - what
- id: pinfo
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: getBtcVaultProtocolInfo(bytes32)((bytes,uint16,uint16,uint16,uint256,bytes32,bytes32,uint8,bytes,bytes32,uint16,uint256,uint16,uint64,uint64,uint64))
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  is:
  - '0x03000000000101d5dfe82d3c620830369af4bb339bcc8cfe6b327451b05b7d29abdc8f478a626f0000000000feffffff03a086010000000000225120a375bf2ecaa0a769822cf0c3b84a2d3fa8e069d5d7e46efd609019c33a51f611b339000000000000225120555de3787237811afe7476110c3f33eb05a3250e663b320db22ef5c755f94901f0000000000000000451024e73034041ddd30e78e560777439365916efd942c1aacf9aac787ac6fbb7373113933bf74b563dfcb291dd78adcd3db1dddcd9ff3a312a5f5f301ba1a1b58776fd34b6fbf782012088a82058499938106dc0ca18d8b60eb679d71445ffca77a1ef5dde636f7e30eefa0b5a882013e99764484afa4b007ad281418d79c83324afc212df96be8a2c4f5880999886ad20e96f991551b5da9e6594a21a877c8ac25d370bf456b42ee98721711d583079efad20e795576172c94a09d107753490dd29a3199bea5cefe96eca729d166f3e31e026ac20f36560c13c8c5fc75d45cf96716e0597fecbcbb6a518c5c357a42fdfc72ad1f4ba529d20133ca51ee21546e6e2164268b7fb6b1133e7e0bdb95432ca06bac952790830bdac203e2592a99412d1fc53fe283a22443c600c732facd391ed6fb1ef06aea6b50a95ba529c41c150929b74c1a04954b78b4b6035e97a5e078a5a0f28ec96d547bfee9ace803ac0e7a70ceadf5d29b4243d7d605ef1bef22da419a3bd734d9470e71c0f08ffa89200000000'
  - 1
  - 1
  - 2
  - 26429333
  - '0xab832b71e76388fda1e866d7378253fbd58d6342d81d65ca1631eb2f6fffe0f3'
  - '0x58499938106dc0ca18d8b60eb679d71445ffca77a1ef5dde636f7e30eefa0b5a'
  - 0
  - '0x0140058a0a7bc3939ec0691595bb469034c14a4f3270715c031bcdecf49f87a595efca4f26faf1a356202857dc71115b4e4e651ecbcfddf0a25960b4c89bdf54cf13'
  - '0x6f628a478fdcab297d5bb05174326bfe8ccc9b33bbf49a363008623c2de8dfd5'
  - 100
  - 0
  - 1
  - 1
  - 4
  - 2
  says: the vault uses challengers and keepers version 1, was verified at block 26,429,333 (the batch's block) and
    fixes key epochs 1, 4 and 2
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: binfo
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: getBtcVaultBasicInfo(bytes32)((address,bytes32,uint256,address,uint8,address,uint256))
  args:
  - '0xd55a2620577d6224cc50bde25a384654e9fcd580e39b053efb9a568cc69a1fd8'
  is:
  - '0xb095bce296e13cc9ac2ffb9f97e7f0485e4c3ceb'
  - '0x13e99764484afa4b007ad281418d79c83324afc212df96be8a2c4f5880999886'
  - 100000
  - '0x29a4686781fb37d1b14d27f663fcd74da97c74d0'
  - 3
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - 26428539
  says: the vault belongs to a depositor other than its provider and records 100,000 satoshis
  for:
  - whose
- id: rotvp
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: setOperationEthKey(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x29a4686781fb37d1b14d27f663fcd74da97c74d0'
  reverts_with: '0xf645eedf'
  says: called by the vault provider, setOperationEthKey passes the caller check and stops only at the new key's
    ECDSA proof
  for:
  - action
  - evidence-2
  - justification
- id: rotvpno
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: setOperationEthKey(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xcd408fe8'
  says: called by an unregistered address, setOperationEthKey reverts VaultProviderNotRegistered
  for:
  - evidence-2
- id: rotuc
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: setOperationEthKey(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0xbdc9d4f62f0d85827b537dd5fa2e6534520fb09c'
  reverts_with: '0xf645eedf'
  says: a challenger passes the caller check of the protocol parameters' setOperationEthKey
  for:
  - action
  - evidence-2
  - justification
- id: rotucno
  call: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  fn: setOperationEthKey(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: another address gets Unauthorized
  for:
  - evidence-2
- id: rotk
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: setOperationEthKey(address,address,bytes)()
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x209a705d8a3e64aabce37ee2334f52c72777cc59'
  reverts_with: '0xf645eedf'
  says: an app keeper passes the caller check of the application registry's setOperationEthKey
  for:
  - action
  - evidence-2
  - justification
- id: rotkno
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: setOperationEthKey(address,address,bytes)()
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0x000000000000000000000000000000000000dead'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xc2732b47'
  says: another address is refused
  for:
  - evidence-2
- id: rotuctx
  tx: '0x8854119c8a0b026ca235146972f6a4ec4a225c809bb9736cf77f52101d8e9c21'
  to: '0x7f142e2786ef6ea25095fc9155c046ca547ada5c'
  ok: true
  says: a challenger's setOperationEthKey call succeeded
  for:
  - evidence-2
- id: rotktx
  tx: '0x747f95947d0b7fe66db8437219e65c81793f9ace30e167478e6148c7bb3780c3'
  to: '0x1e183b23103ade31d88218419739d37e16036b41'
  ok: true
  says: an app keeper's setOperationEthKey call succeeded
  for:
  - evidence-2
- id: state
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  fn: pauseState()(uint8)
  is: 0
  says: the registry is neither frozen (1) nor paused (2)
  for:
  - what
- id: pauser
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  data: '0x8456cb59'
  from: '0x9c7db4fcce9a7168b95ef662408129b24848d1b7'
  is: ''
  says: a role holder can pause the registry
  for:
  - what
- id: pauseno
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  data: '0x8456cb59'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf901270b'
  says: an address without the role cannot pause
  for:
  - what
- id: freezer
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  data: '0x62a5af3b'
  from: '0x6faea415b4ab2fc7bb835533e08af43c3bd44b11'
  is: ''
  says: a role holder can freeze the registry
  for:
  - what
- id: freezeno
  call: '0x37a436253454c718d33d271bd829d15d7d372300'
  data: '0x62a5af3b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf901270b'
  says: an address without the role cannot freeze
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37a43625, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified vault registry: a peg-in is marked verified only after its vault provider, two app keepers
    and two challengers each sign an ECDSA acknowledgment with their operation key, with no ERC-1271 path; each
    party can replace its own key with setOperationEthKey. Candidate INFORMATIONAL PQ-17 (not PQ-15: signatures
    are checked once, in the call that records them), live: last success at block 26,429,333. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five recorded ACKs match each party's key at the vault's epochs (tx, vaultACKs, getOperationEthKeyAtEpoch); setOperationEthKey callers pass; pauseState 0, path live"
  claims: "feccc86579bf3c8cce1c131cc7cd4e4f49c163d759c0c5d9f6e9df8670145b30"
related: []
---

## What happens

A peg-in is verified once its vault provider, app keepers and challengers each sign an ECDSA acknowledgment with their operation key. Live: not paused or frozen, which role holders can change. A key moved to real code stops counting and peg-ins needing it stall; an EIP-7702 delegation still works.

## Evidence

- [A real batch](https://etherscan.io/tx/0x97e50638637683679ae740c4483df4500df9ff62bd06e1d87bb25c24f7e03317) recorded five acknowledgments, each from that party's operation key at the vault's key epoch.
- [setOperationEthKey](https://etherscan.io/tx/0x8854119c8a0b026ca235146972f6a4ec4a225c809bb9736cf77f52101d8e9c21) lets each party replace its own key; vaults requested earlier keep the earlier key.
- [The implementation's code](https://etherscan.io/address/0x49b8c6bb9dee089115d956aad1d33db8da3a819b#code) and its library hold no ERC-1271 check; the library recovers signers with ECDSA only.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The proxy runs implementation 0x49b8...819b. submitPeginACK(bytes32,bytes) and submitPeginACKBatch((bytes32,bytes)[]) both delegate-call library 0x9dfb...c218 at selector 0xe6cae714 with the vault's storage, the application registry 0x1e18...6b41 and the protocol parameters 0x7f14...da5c. The library reads the vault's keeper and challenger versions and its fixed key epochs, asks getOperationEthKeyAtEpoch for each party's operation key (application registry for app keepers, protocol parameters for challengers, the registry itself for the vault provider), recovers each acknowledgment with OpenZeppelin ECDSA (65 bytes, ecrecover with all gas) and records vaultACKs for the recovered key. In the cited batch the five recorded keys are exactly the provider's key at epoch 1, the two keepers' keys at epoch 4 and the two challengers' keys at epoch 2, and verifiedAt equals the batch's block. Each party replaces its key by calling setOperationEthKey from its registered address with an ECDSA proof by the new key; a new epoch starts, and vaults already requested keep the key of their epoch. pauseState is 0; addresses holding the pause and freeze roles can stop the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 or another path for keys with code: neither the implementation nor the library holds 0x1626ba7e or 0x20c13b0b.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: A signature checked later that another party relies on: the vault provider submits acknowledgments as it collects them and the contract checks them in that call; a party that will not acknowledge can already withhold its signature without migrating.
- Ruled out: A direct acknowledgment by the key's own address: both acknowledgment functions pass the signature to the same library recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
