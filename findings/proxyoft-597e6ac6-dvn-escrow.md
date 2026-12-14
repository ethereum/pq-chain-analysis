---
id: proxyoft-597e6ac6-dvn-escrow
format: 2
title: WETH adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  name: ProxyOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x597e6ac6a5b2413169a9588ba5d72c73b9179929#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x84fddbd69f2a483f0140670e3f826edae2d2b0ab'
value:
  usd: 50482
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: receive-default
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: the app set no library of its own, so it follows the endpoint's default
  for:
  - notes
- id: receive-default-line
  source: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  file: contracts/Endpoint.sol
  line: 109
  has: 'require(defaultReceiveLibraryAddress == msg.sender, "LayerZero: invalid default library");'
  says: an app on the default version takes messages only from the default library
  for:
  - notes
- id: endpoint-owner
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: the endpoint owner, who sets the default receive version
  for:
  - notes
- id: endpoint-default-setter
  source: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  file: contracts/Endpoint.sol
  line: 166
  has: function setDefaultReceiveVersion(uint16 _newDefaultReceiveVersion) external onlyOwner
  says: only the endpoint owner changes the default receive library
  for:
  - notes
- id: defaults-owner-threshold
  call: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  fn: threshold()(uint256)
  is: 5
  says: the owner of the defaults is a multisig that needs 5 signatures
  for:
  - notes
- id: token
  call: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  fn: token()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the adapter's token is WETH
  for:
  - what
  - evidence-1
- id: held-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  is: 35747397486392768602
  says: the contract holds 35.75 WETH
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa9000000000000000000000000597e6ac6a5b2413169a9588ba5d72c73b917992900000000000000000000000000000000000000000000000000000000000000b1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 177: 2 confirmations, 4 required DVNs, no optional ones'
  for:
  - what
  - evidence-2
  - justification
- id: dvns-default
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x39e3f938000000000000000000000000597e6ac6a5b2413169a9588ba5d72c73b917992900000000000000000000000000000000000000000000000000000000000000b1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the app set no DVN config of its own for chain 177, so the default applies
  for:
  - notes
- id: uln-default-line
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/UlnBase.sol
  line: 87
  has: if (customConfig.requiredDVNCount == DEFAULT) {
  says: an app with no required DVNs of its own gets the library's default ones
  for:
  - notes
- id: uln-owner
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: ReceiveUln301's owner, the same address as the endpoint's
  for:
  - notes
- id: uln-default-setter
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/UlnBase.sol
  line: 55
  has: function setDefaultUlnConfigs(SetDefaultUlnConfigParam[] calldata _params) external onlyOwner {
  says: only ReceiveUln301's owner changes the default DVN config
  for:
  - notes
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - what
  - evidence-2
  - notes
- id: size-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signerSize()(uint64)
  is: 2
  says: this DVN lists two signers
  for:
  - notes
- id: signer-38027580-a
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x4777be04572cf445ff2c711fe924522bfd559193'
  is: true
  says: 0x4777...9193 is one of its signers
  for:
  - notes
- id: signer-38027580-b
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x8e5f5b2aa22ebc274e5e8da08aef90c60fb9b4e4'
  is: true
  says: 0x8e5f...b4e4 is the other one
  for:
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - what
  - evidence-2
  - notes
- id: size-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signerSize()(uint64)
  is: 3
  says: this DVN lists three signers
  for:
  - notes
- id: signer-589dedbd-a
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x03429038953855beec609022284894049746c164'
  is: true
  says: 0x0342...c164 is one of its signers
  for:
  - notes
- id: signer-589dedbd-b
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x9b16cf4574c8e1084a3b38c9d8da3631bb200190'
  is: true
  says: 0x9b16...0190 is one of its signers
  for:
  - notes
- id: signer-589dedbd-c
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x238fc6e3ffa0615925c96b23633f446881978ab5'
  is: true
  says: 0x238f...8ab5 is one of its signers
  for:
  - notes
- id: quorum-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: quorum()(uint64)
  is: 1
  says: this DVN accepts one signer's signature
  for:
  - what
  - evidence-2
  - notes
- id: size-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: signerSize()(uint64)
  is: 1
  says: this DVN lists one signer
  for:
  - notes
- id: signer-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: true
  says: 0x6a2f...ba5a is its only signer
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: this DVN accepts one signer's signature
  for:
  - what
  - evidence-2
  - notes
- id: size-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signerSize()(uint64)
  is: 2
  says: this DVN lists two signers
  for:
  - notes
- id: signer-a59ba433-a
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: true
  says: 0x86f0...1d75 is one of its signers
  for:
  - notes
- id: signer-a59ba433-b
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: true
  says: 0x598c...64f7 is the other one
  for:
  - notes
- id: shared-4777-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x4777be04572cf445ff2c711fe924522bfd559193'
  is: false
  says: a signer of 0x38027580 is not a signer of 0x589dedbd
  for:
  - notes
- id: shared-8e5f-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x8e5f5b2aa22ebc274e5e8da08aef90c60fb9b4e4'
  is: false
  says: nor is the other, so 0x38027580 and 0x589dedbd share no key
  for:
  - notes
- id: shared-6a2f-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: false
  says: the 0xa4fe5a5b signer is not a signer of 0x38027580
  for:
  - notes
- id: shared-6a2f-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: false
  says: nor of 0x589dedbd
  for:
  - notes
- id: shared-6a2f-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: false
  says: nor of 0xa59ba433
  for:
  - notes
- id: shared-86f0-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: false
  says: a signer of 0xa59ba433 is not a signer of 0x38027580
  for:
  - notes
- id: shared-86f0-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: false
  says: nor of 0x589dedbd
  for:
  - notes
- id: shared-598c-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: false
  says: its other signer is not a signer of 0x38027580
  for:
  - notes
- id: shared-598c-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: false
  says: nor of 0x589dedbd, so no key is shared among the four DVNs
  for:
  - notes
- id: executor-gate
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveLibBaseE1.sol
  line: 88
  has: if (msg.sender != getExecutor(_receiver, _srcEid)) revert LZ_MessageLib_OnlyExecutor();
  says: only the app's executor can deliver a verified packet
  for:
  - what
  - notes
- id: executor
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  fn: getExecutor(address,uint32)(address)
  args:
  - '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  - 177
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor for chain 177 packets, the default one
  for:
  - what
  - notes
- id: executor-impl
  storage: '0x173272739bd7aa6e4e214714048a9fe699453059'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  says: the executor is a proxy to Executor 0x1ed8e51e
  for:
  - notes
- id: executor-admin-only
  source: '0x1ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  file: contracts/Executor.sol
  line: 152
  has: function execute301(bytes calldata _packet, uint256 _gasLimit) external onlyRole(ADMIN_ROLE) nonReentrant {
  says: only an executor admin can deliver to a v1 app
  for:
  - what
  - notes
- id: executor-admin
  call: '0x173272739bd7aa6e4e214714048a9fe699453059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: true
  says: this address holds the executor's ADMIN_ROLE
  for:
  - what
  - notes
- id: executor-admin-eoa
  code: '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: empty
  says: the executor admin has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: admin-not-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: admin-not-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: admin-not-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: admin-not-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: last-delivery
  tx: '0x7940c6a419a73aeecf29df9726d89f4b0b73389ad886309c2818d23cd46dc664'
  to: '0x173272739bd7aa6e4e214714048a9fe699453059'
  ok: true
  says: the last delivery to the app went through the executor and succeeded
  for:
  - evidence-3
  - notes
- id: recent-receive
  logs: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  topic: '0xbf551ec93859b170f9b2141bd9298bf3f64322c6f7beb2543a0cb669834118bf'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000b1'
  from: 25890001
  count: 2
  says: two transfers from chain 177 paid out in the 700,000 blocks to the block
  for:
  - what
  - evidence-3
  - notes
- id: not-blocked
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 177
  - '0x2dfd4de5ae386cd3f4fc8e2cb39240852e47f5e8597e6ac6a5b2413169a9588ba5d72c73b9179929'
  is: false
  says: no stored payload blocks the chain 177 pathway
  for:
  - notes
- id: commit
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveUln301.sol
  line: 58
  has: _verifyAndReclaimStorage(config, keccak256(header), _packet.payloadHash());
  says: ReceiveUln301 commits a packet only once its DVN config is met
  for:
  - what
  - notes
- id: threshold
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: verification needs every required DVN and the optional threshold
  for:
  - what
  - notes
- id: ecdsa-38027580
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-a4fe5a5b
  source: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: peer
  call: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 177
  is: '0x2dfd4de5ae386cd3f4fc8e2cb39240852e47f5e8597e6ac6a5b2413169a9588ba5d72c73b9179929'
  says: the app trusts a sender on chain 177, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/token/oft/v1/ProxyOFT.sol
  line: 45
  has: innerToken.safeTransfer(_toAddress, _amount);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/token/oft/v1/ProxyOFT.sol
  line: 35
  has: innerToken.safeTransferFrom(_from, address(this), _amount);
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/lzApp/LzApp.sol
  line: 42
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  fn: owner()(address)
  is: '0x84fddbd69f2a483f0140670e3f826edae2d2b0ab'
  says: the owner, who sets the app's LayerZero config
  for:
  - what
  - justification
  - action
  - notes
- id: set-config
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/lzApp/LzApp.sol
  lines:
  - 115
  - 120
  has: ') external override onlyOwner {'
  says: setConfig, which sets the app's verifiers and executor, is owner-only (LzApp)
  for:
  - what
  - justification
  - action
  - notes
- id: set-receive-version
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/lzApp/LzApp.sol
  line: 128
  has: function setReceiveVersion(uint16 _version) external override onlyOwner {
  says: only the owner can move the app to another receive library
  for:
  - action
  - notes
- id: set-remote
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/lzApp/LzApp.sol
  line: 138
  has: function setTrustedRemote(uint16 _remoteChainId, bytes calldata _path) external onlyOwner {
  says: only the owner sets or clears a trusted sender
  for:
  - notes
- id: owner-eoa
  code: '0x84fddbd69f2a483f0140670e3f826edae2d2b0ab'
  is: empty
  says: the owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x84fddbd69f2a483f0140670e3f826edae2d2b0ab'
  is: 8
  says: the owner has sent 8 transactions, so its public key is on chain
  for:
  - notes
- id: remote-gate
  source: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  file: contracts/lzApp/LzApp.sol
  line: 47
  has: _srcAddress.length == trustedRemote.length && trustedRemote.length > 0 && keccak256(_srcAddress) == keccak256(trustedRemote)
  says: lzReceive accepts only the trusted sender of the source chain
  for:
  - what
  - notes
- id: remote-set
  logs: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  topic: '0xfa41487ad5d6728f0b19276fa1eddc16558578f5109fc39d2dc33c3230470dab'
  from: 18434365
  to: 18434365
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000000000b1
  says: the owner set the trusted sender for chain 177 in this block
  for:
  - notes
- id: no-pause
  selector: '0x597e6ac6a5b2413169a9588ba5d72c73b9179929'
  fn: paused()
  absent: true
  says: the contract has no pause switch on the release
  for:
  - what
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Live WETH release settled: chain 177 trusted, default ReceiveUln301 with 4 ECDSA DVNs (6 keys) plus executor admin, no pause or stored payload, owner EOA can repoint config; checks pass"
  claims: "8ff85cec7e8fb6cb25d6b473704c39be2129830614f8cf9df85fee91e167636e"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 WETH adapter holds 35.75 WETH users locked to bridge out and pays it out on a transfer from trusted chain 177, with no pause. A quantum computer could forge its owner's one ECDSA key to point it at verifiers of its choice, or the 7 keys its current ones need.

## Evidence

- The [contract](https://etherscan.io/address/0x597e6ac6a5b2413169a9588ba5d72c73b9179929#readContract) is an adapter for WETH and holds 35.75 WETH.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 4 DVNs for chain 177, whose signer quorums are 2, 2, 1 and 1.
- The executor delivered a transfer from chain 177 to the contract in [this transaction](https://etherscan.io/tx/0x7940c6a419a73aeecf29df9726d89f4b0b73389ad886309c2818d23cd46dc664), block 25,899,230.

## Reviewer notes

### Mechanism

The app set no library of its own (uaConfigLookup all zero), so the endpoint takes its messages from the default, ReceiveUln301 0x245b6e8f. lzReceive checks the endpoint and the trusted sender for chain 177, then _creditTo pays from the balance. There is no pause, cap or rate limit, and no stored payload blocks the pathway: the path is live. The DVN config for chain 177 is the library's default: required DVNs 0x38027580 (quorum 2 of 2), 0x589dedbd (2 of 3), 0xa4fe5a5b (1 of 1), 0xa59ba433 (1 of 2), no optional ones, 2 confirmations. Each has a card (ECDSA signer quorum); no signer is shared. ReceiveUln301 commits only when the app's executor calls it (line 88): the default executor 0x17327273, a proxy to Executor 0x1ed8e51e whose execute301 needs ADMIN_ROLE, held by 0xe93685f3, no code and no DVN signer. The defaults are set by the endpoint and library owner, a 5-signature multisig 0xbe010a7e. The app's owner 0x84fddbd6 can set its own library, DVNs and executor (setConfig, setReceiveVersion) or clear the trusted sender; the code cannot be upgraded. That owner has no code and has signed transactions. Fewest keys 1: its one key could repoint the library, verifiers and executor; through the verifiers themselves, 7 (2 + 2 + 1 + 1 signers and the executor admin). The fix is a setting once other operators ship post-quantum DVNs: several parties, MEDIUM. The owner route and the executor key change the attack, not the fix, so MEDIUM stands.

### Checks

- eth_getCode at block 26,590,000: 12,606 bytes; proxy slots empty, not a clone, no DELEGATECALL or upgrade selector
- Sourcify/Blockscout/Routescan: verified, name ProxyOFT
- value at block 26,590,000: 0.00 ETH + 1 priced token = $50,482
- Chain 177's trusted sender was set in block 18,434,365 and is still set at the block. No check here covers other chains; the fewest-keys count, 1 owner key, does not depend on them.
- Read at the block: uaConfigLookup and getAppUlnConfig all zero (defaults), hasStoredPayload false, each DVN's quorum and signerSize, signers checked across the four DVNs and the executor admin, the owner's code and nonce. The verified source has no pause, cap or owner withdrawal.
- ReceiveFromChain logs from chain 177 from block 25,890,001 to the block: 2, the last in block 25,899,230, delivered by 0xe93685f3 through the executor.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: second reader for #2427: chain 177 trusted, every guard read, path live; executor added as a trust point, fewest keys 7 (6 signers + 1 executor admin); MEDIUM kept (step 2: post-quantum DVNs must ship first).
- 2026-12-14: owner route added for #2427: the owner has no code, so 1 key could repoint the verifiers; fewest keys 1 (verifier route 7); MEDIUM kept (step 2: the fix is unchanged).
