---
id: usdcproxyoftv2-28a92dde-dvn-escrow
format: 2
title: USDC adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the owner can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26739200
contract:
  address: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  name: USDCProxyOFTV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x28a92dde19d9989f39a49905d7c9c2fac7799bdf#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
value:
  usd: 1178190
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero DVNs that check post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- id: token
  call: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the adapter's token is USDC
  for:
  - what
  - evidence-1
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  is: 1178495616438
  says: the contract holds 1,178,496 USDC
  for:
  - what
  - evidence-1
  - whose
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - evidence-2
  - notes
- id: receive-default
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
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
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa900000000000000000000000028a92dde19d9989f39a49905d7c9c2fac7799bdf0000000000000000000000000000000000000000000000000000000000000070'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 112: 5 confirmations, 3 required DVNs, no optional ones'
  for:
  - what
  - evidence-2
  - justification
- id: dvns-default
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x39e3f93800000000000000000000000028a92dde19d9989f39a49905d7c9c2fac7799bdf0000000000000000000000000000000000000000000000000000000000000070'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the app set no DVN config of its own for chain 112, so the default applies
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
- id: executor-gate
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveLibBaseE1.sol
  line: 88
  has: if (msg.sender != getExecutor(_receiver, _srcEid)) revert LZ_MessageLib_OnlyExecutor();
  says: only the app's executor can commit a verified packet to the endpoint
  for:
  - what
  - notes
- id: executor
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  fn: getExecutor(address,uint32)(address)
  args:
  - '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  - 112
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor for this app's chain 112 messages
  for:
  - notes
- id: executor-impl
  storage: '0x173272739bd7aa6e4e214714048a9fe699453059'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  says: the executor is a proxy to Executor 0x1ed8e51e
  for:
  - notes
- id: executor-admin-line
  source: '0x1ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  file: contracts/Executor.sol
  line: 152
  has: function execute301(bytes calldata _packet, uint256 _gasLimit) external onlyRole(ADMIN_ROLE) nonReentrant {
  says: only an executor admin can call execute301
  for:
  - notes
- id: executor-admin
  call: '0x173272739bd7aa6e4e214714048a9fe699453059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: true
  says: 0xe936...d950 holds the executor's ADMIN_ROLE
  for:
  - notes
- id: executor-admin-eoa
  code: '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: empty
  says: that admin has no code, so one ECDSA key acts for it
  for:
  - notes
- id: admin-not-signer-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: admin-not-signer-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
  for:
  - notes
- id: admin-not-signer-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of this DVN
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
- id: required-all
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 98
  has: if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {
  says: a packet commits only once every required DVN has verified it
  for:
  - what
  - evidence-2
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
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - evidence-2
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
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - evidence-2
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
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: this DVN accepts one signer's signature
  for:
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
  - '0x0f1c93bd0615ff0c495d0eed0c57cc7cb37a0647'
  is: true
  says: 0x0f1c...0647 is one of its signers
  for:
  - notes
- id: signer-38027580-b
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0xa456953c79c10d853d5e2f44395dae363e267206'
  is: true
  says: 0xa456...7206 is the other one
  for:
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
- id: recent-receive
  logs: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  topic: '0xbf551ec93859b170f9b2141bd9298bf3f64322c6f7beb2543a0cb669834118bf'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000070'
  from: 26730000
  min: 1
  says: a ReceiveFromChain from chain 112 shows the release path paid out shortly before the block
  for:
  - what
  - notes
- id: deployed-after
  code: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  is: empty
  at: 17622049
  says: the adapter had no code before block 17,622,050
  for:
  - notes
- id: remote-set
  logs: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  topic: '0xfa41487ad5d6728f0b19276fa1eddc16558578f5109fc39d2dc33c3230470dab'
  from: 17622050
  to: 17622059
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000070'
  says: the one SetTrustedRemote event, for chain 112, right after deployment
  for:
  - notes
- id: peer
  call: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 112
  is: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  says: the app still trusts a sender on chain 112
  for:
  - what
  - notes
- id: endpoint-gate
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
  - notes
- id: remote-gate
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 37
  has: 'keccak256(_srcAddress) == keccak256(trustedRemote), "LzApp: invalid source sending contract");'
  says: lzReceive accepts only the trusted sender of the source chain
  for:
  - notes
- id: not-blocked
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 112
  - '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  is: false
  says: no stored payload blocks the chain 112 pathway
  for:
  - what
  - notes
- id: no-pause
  selector: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  fn: paused()
  absent: true
  says: the adapter has no pause switch
  for:
  - what
  - notes
- id: credit
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/v2/ProxyOFTV2.sol'
  line: 75
  has: innerToken.safeTransfer(_to, _amount);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-3
  - notes
- id: cap-line
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/v2/ProxyOFTV2.sol'
  line: 62
  has: outboundAmount -= _amount;
  says: each release lowers outboundAmount, which reverts below zero
  for:
  - notes
- id: cap
  call: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  fn: outboundAmount()(uint256)
  is: 1178495050077
  says: what it recorded as sent out, which caps what releases can pay
  for:
  - notes
- id: deposit
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/v2/ProxyOFTV2.sol'
  line: 54
  has: outboundAmount += amount;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: lock-line
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/v2/ProxyOFTV2.sol'
  line: 45
  has: 'require(_from == _msgSender(), "ProxyOFT: owner is not send caller");'
  says: a user locks only its own USDC when sending it out
  for:
  - whose
- id: owner
  call: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  fn: owner()(address)
  is: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
  says: the owner, who sets the app's LayerZero config
  for:
  - what
  - justification
  - action
  - notes
- id: owner-threshold
  call: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - what
  - justification
  - notes
- id: owner-owners
  call: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
  fn: getOwners()(address[])
  is:
  - '0x7a69957582661d2e1b0102d00bc22a44ffe8c5ab'
  - '0x0e1b8b9714830dcc8bba324edc5d0f500a78f3b7'
  - '0x9134ff6e5f2d42adf0e8cb7462616f18a8def6dc'
  - '0xb9539a3cfec8b6ce1953245204efdd0d8ef8244e'
  says: of 4 owners
  for:
  - what
  - notes
- id: owner-1-eoa
  code: '0x7a69957582661d2e1b0102d00bc22a44ffe8c5ab'
  is: empty
  says: the first Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-2-eoa
  code: '0x0e1b8b9714830dcc8bba324edc5d0f500a78f3b7'
  is: empty
  says: the second Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-3-eoa
  code: '0x9134ff6e5f2d42adf0e8cb7462616f18a8def6dc'
  is: empty
  says: the third Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-4-eoa
  code: '0xb9539a3cfec8b6ce1953245204efdd0d8ef8244e'
  is: empty
  says: the fourth Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: set-config
  source: '0x28a92dde19d9989f39a49905d7c9c2fac7799bdf'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(uint16 _version, uint16 _chainId, uint _configType, bytes calldata _config) external override onlyOwner {
  says: setConfig is owner-only (LzApp), so the owner can repoint the app's DVNs and executor
  for:
  - what
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Checks settle each claim: USDC escrow 1,193,662, 3 required ECDSA DVNs (quorums 2,2,1) for chain 112, admin-only executor, live path (payout 26,584,325), 2-of-4 Safe owner can repoint"
  claims: "dec0815dce9fa5394a9f48a67a352264cc3323b52fe2e455a56b6f79b6365c04"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 3 ECDSA DVNs must verify, then the adapter pays its 1,178,496 USDC (dvns, required-all, ecdsa-*, credit); the 2-of-4 Safe of plain-key owners sets its DVNs (owner, owner-*, set-config)"
  claims: "d167ffe8ed537f438ad47f9d1189527381357913dd9fbbdc9bd3299c6a59296d"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-589dedbd-ecdsa-signer-quorum, dvn-a59ba433-dvn-ecdsa-signers, gnosissafe-246f3777-admin-owner-keys]
---

## What happens

This LayerZero v1 OFT adapter holds 1,178,496 USDC and pays it out for transfers from trusted chain 112; nothing pauses that live path. A quantum computer could forge the ECDSA keys of its 3 DVNs and executor, or 2 of its owner Safe's 4 keys to repoint them, and take the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x28a92dde19d9989f39a49905d7c9c2fac7799bdf#readContract) is an OFT adapter for USDC and holds 1,178,496 USDC.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 3 DVNs for chain 112, whose signer quorums are 2, 2 and 1.
- The adapter's [verified source](https://etherscan.io/address/0x28a92dde19d9989f39a49905d7c9c2fac7799bdf#code) pays a delivered transfer out of its own USDC balance (ProxyOFTV2.sol line 75).

## Reviewer notes

### Mechanism

The endpoint delivers a packet once ReceiveUln301 0x245b6e8f commits it: every required DVN must verify (no optional DVNs). lzReceive accepts only the endpoint and the trusted sender for chain 112; _creditTo pays from the contract's balance, capped by outboundAmount (1,178,495 USDC, about all it holds). There is no pause or rate limit, no stored payload blocks the pathway, and it paid out in block 26,730,979: the path is live. The DVNs are 0x38027580 (quorum 2 of 2), 0x589dedbd (2 of 3) and 0xa59ba433 (1 of 2), each with a card showing an ECDSA signer quorum; no signer is shared. ReceiveUln301 commits only when the app's executor calls it (line 88): the default executor 0x17327273, a proxy to Executor 0x1ed8e51e whose execute301 needs ADMIN_ROLE, held by 0xe93685f3, an account with no code and no DVN signer. The library and DVN config are defaults, which their owner 0xbe010a7e can change. The app's owner, a 2-of-4 Safe 0x246f3777 whose 4 owners have no code, can set its own library, DVNs and executor (setConfig, LzApp 71; setReceiveVersion) or clear the trusted remote; the code cannot be upgraded. Fewest keys 2 on the routes read: two of the owner Safe's four keys could repoint the verifiers; through the verifiers themselves, 6 (2 + 2 + 1 signers + 1 executor admin). The fix is a setting once DVN operators ship post-quantum ones: several parties, MEDIUM; the owner route changes the attack, not the fix.

### Checks

- 15,954 bytes; proxy slots empty, not a clone, no DELEGATECALL or upgrade selector
- owner() at the block: Safe 0x246f3777
- Sourcify/Blockscout/Routescan for 0x28a92dde19d9989f39a49905d7c9c2fac7799bdf: verified, name USDCProxyOFTV2
- value: 0.00 ETH + 1 priced token = $1,178,190
- Chain 112's trusted sender was set in block 17,622,059 and is still set at the block; no check here covers other chains.
- Read at the block: uaConfigLookup and getAppUlnConfig all zero (defaults), hasStoredPayload false, each DVN's quorum, the Safe's threshold and owners, each owner's code (empty).
- Signer sets confirmed by signers() and signerSize(); 0x589dedbd and 0xa59ba433 from their UpdateSigner logs: 0x38027580 {0x0f1c, 0xa456}, 0x589dedbd {0x0342, 0x9b16, 0x238f}, 0xa59ba433 {0x86f0, 0x598c}; no address in two sets.
- ReceiveFromChain logs from chain 112: the last before the block is in block 26,730,979.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: second reader for #2427: chain 112 trusted, every guard read, path live; MEDIUM kept (step 2).
- 2026-12-14: executor added: committing needs the executor's admin key, so the fewest keys are 6 (5 signers + 1 executor admin); MEDIUM kept.
- 2026-12-14: owner route added for #2427: fewest keys 2 (owner Safe, owners with no code) against 6 (verifiers); MEDIUM kept (step 2 unchanged).
- 2026-12-29: #6541: re-read; DVN 0x38027580 replaced both signers, still 2 of 2.
