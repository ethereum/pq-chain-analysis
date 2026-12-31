---
id: usdcproxyoft-e3c3a57e-dvn-escrow
format: 2
title: USDC adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  name: UsdcProxyOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab#code
  proxy_of: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x965b104e250648d01d4b3b72bac751cde809d29e'
value:
  usd: 973169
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
  - '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: ua-config
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  is:
  - 4
  - 5
  - '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  - '0xd231084bfb234c107d3ee2b22f97f3346fdaf705'
  says: the app set receive version 5 itself, so the endpoint's default library does not apply
  for:
  - notes
- id: library-gate
  source: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  file: contracts/Endpoint.sol
  line: 111
  has: 'require(uaConfig.receiveLibraryAddress == msg.sender, "LayerZero: invalid library");'
  says: the endpoint delivers only what the app's own receive library passes in
  for:
  - what
  - notes
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  is: 973276200349
  says: the contract holds 973,276 USDC
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa9000000000000000000000000e3c3a57e4747a2e2454ec175840b6fddc2e2c5ab00000000000000000000000000000000000000000000000000000000000000c6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: 'getUlnConfig for chain 198: 1 required DVNs and 1 of 3 optional'
  for:
  - what
  - evidence-2
  - justification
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
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: the required DVN needs two of its signers' signatures
  for:
  - notes
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: this optional DVN needs two signers' signatures
  for:
  - notes
- id: quorum-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: quorum()(uint64)
  is: 1
  says: this optional DVN accepts one signer's signature
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: this optional DVN accepts one signer's signature
  for:
  - notes
- id: signer-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: true
  says: this key signs alone for the 1-of-1 optional DVN
  for:
  - notes
- id: signer-not-shared
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  is: false
  says: that key is not a signer of the required DVN, so the keys add up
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
  - '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  - 198
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor for chain 198 packets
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
- id: admin-not-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor key is not a signer of the required DVN
  for:
  - notes
- id: admin-not-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor key is not a signer of the 1-of-1 optional DVN
  for:
  - notes
- id: admin-not-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor key is not a signer of the other 1-of-1 optional DVN
  for:
  - notes
- id: not-blocked
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 198
  - '0x76bf5e7d2bcb06b1444c0a2742780051d8d0e304e3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  is: false
  says: no stored payload blocks the chain 198 pathway
  for:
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
  call: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 198
  is: '0x76bf5e7d2bcb06b1444c0a2742780051d8d0e304e3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  says: the app trusts a sender on chain 198, so the pathway is live
  for:
  - what
  - evidence-3
  - notes
- id: remote-set
  logs: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  topic: '0xfa41487ad5d6728f0b19276fa1eddc16558578f5109fc39d2dc33c3230470dab'
  from: 18169075
  to: 18169075
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000000000c6
  says: the owner set the trusted sender for chain 198 in this block
  for:
  - evidence-3
  - notes
- id: remote-gate
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 46
  has: 'require(_srcAddress.length == trustedRemote.length && trustedRemote.length > 0 && keccak256(_srcAddress) == keccak256(trustedRemote)'
  says: lzReceive accepts only the trusted sender of the source chain
  for:
  - what
  - notes
- id: no-pause
  selector: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  fn: paused()
  absent: true
  says: the implementation has no pause switch on the release
  for:
  - what
  - notes
- id: credit
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 83
  has: innerToken.safeTransfer(_to, _amount);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 62
  has: outboundAmount += amount;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 42
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  fn: owner()(address)
  is: '0x45f16a36e11b60a15b7e524249eded7e1a084502'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 89
  has: 'function setConfig(uint16 _version, uint16 _chainId, uint _configType, bytes calldata _config) external override onlyOwner {'
  says: only the owner can set the app's verifiers and executor (LzApp setConfig)
  for:
  - justification
  - action
  - notes
- id: set-receive-version
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 97
  has: function setReceiveVersion(uint16 _version) external override onlyOwner {
  says: only the owner can move the app to another receive library
  for:
  - action
  - notes
- id: owner-safe
  call: '0x45f16a36e11b60a15b7e524249eded7e1a084502'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - justification
  - notes
- id: owner-threshold
  call: '0x45f16a36e11b60a15b7e524249eded7e1a084502'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - notes
- id: owner-owners
  call: '0x45f16a36e11b60a15b7e524249eded7e1a084502'
  fn: getOwners()(address[])
  is:
  - '0x155e596a3901d937902c72f49a24a2815ec94f8a'
  - '0x277280e8337e64a3a8e8b795d4e8e5e00bf6e203'
  - '0x15c90659450ad918408aa114974a79e5a6700b2c'
  - '0xbd432ec32125b7254b17940d6e00bff7fd37238e'
  - '0xbfb2bfb599826704a17445e2ccd9c9950f406019'
  says: of 5 owners
  for:
  - notes
- id: owner-key-1
  code: '0x155e596a3901d937902c72f49a24a2815ec94f8a'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - notes
- id: owner-key-2
  code: '0x277280e8337e64a3a8e8b795d4e8e5e00bf6e203'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - notes
- id: owner-key-3
  code: '0x15c90659450ad918408aa114974a79e5a6700b2c'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - notes
- id: owner-key-4
  code: '0xbd432ec32125b7254b17940d6e00bff7fd37238e'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - notes
- id: owner-key-5
  code: '0xbfb2bfb599826704a17445e2ccd9c9950f406019'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - notes
- id: proxyadmin-owner
  call: '0x965b104e250648d01d4b3b72bac751cde809d29e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the ProxyAdmin that can upgrade the proxy has no owner, so the code cannot change
  for:
  - upgradeable
  - notes
- id: proxyadmin-upgrade
  source: '0x965b104e250648d01d4b3b72bac751cde809d29e'
  file: solc_0.7/openzeppelin/proxy/ProxyAdmin.sol
  line: 64
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public onlyOwner {
  says: the ProxyAdmin upgrades only for its owner
  for:
  - upgradeable
  - notes
- id: proxy-admin-fixed
  source: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  file: solc_0.7/proxy/OptimizedTransparentUpgradeableProxy.sol
  line: 42
  has: _ADMIN = initialAdmin;
  says: the proxy's admin is an immutable set at deployment
  for:
  - upgradeable
  - notes
- id: proxy-upgrade
  source: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  file: solc_0.7/proxy/OptimizedTransparentUpgradeableProxy.sol
  line: 100
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only that admin can upgrade the proxy
  for:
  - upgradeable
  - notes
- id: cap
  call: '0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab'
  fn: outboundAmount()(uint256)
  is: 973276189416
  says: what users locked to send out, about its whole balance, which caps a release
  for:
  - what
  - whose
  - notes
- id: cap-line
  source: '0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 70
  has: outboundAmount -= _amount;
  says: each release lowers outboundAmount, which reverts below zero
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Checks pass at the block: ReceiveUln301 config 1 required + 1-of-3 optional ECDSA DVNs, admin-only executor, trusted chain 198, no pause or stored payload, 2-of-5 Safe owner can repoint"
  claims: "5e7efc9142c3d0febdce72a8cd830974067ba8a99ed5bf77e5bf698ae253883b"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-589dedbd-ecdsa-signer-quorum, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a59ba433-dvn-ecdsa-signers, gnosissafel2-45f16a36-admin-owner-keys]
---

## What happens

This LayerZero v1 USDC adapter holds 973,276 USDC users locked to bridge out, and pays it out on a transfer from trusted chain 198. Nothing pauses this. Delivery needs 1 required verifier, 1 of 3 optional ones and the executor's key, all ECDSA keys a quantum computer could forge.

## Evidence

- The [contract](https://etherscan.io/address/0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab#readContract) holds 973,276 USDC.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 1 DVN plus 1 of 3 optional ones for chain 198.
- The [contract](https://etherscan.io/address/0xe3c3a57e4747a2e2454ec175840b6fddc2e2c5ab#readContract) `trustedRemoteLookup` names a trusted sender for chain 198.

## Reviewer notes

### Mechanism

The endpoint calls lzReceive only from the app's own library, ReceiveUln301 0x245b6e8f (version 5). lzReceive checks the endpoint and the trusted sender, then _creditTo pays from the balance; no pause or rate limit. Only outboundAmount, about the whole balance, caps a release. For chain 198 the app's own ULN config needs DVN 0x589dedbd (quorum 2) and 1 of 0x38027580 (quorum 2), 0xa4fe5a5b (quorum 1) and 0xa59ba433 (quorum 1), 5 confirmations. ReceiveUln301 then delivers only when called by the app's executor 0x17327273 (proxy to 0x1ed8e51e), whose execute301 is ADMIN_ROLE-only; admin 0xe93685f3 has no code. The path is live. The owner, a 2-of-5 Safe 0x45f16a36 whose five owners have no code, can set other DVNs and executor (setConfig) or library (setReceiveVersion). Fewest keys 2 on the routes read: two of the owner Safe's five keys could repoint the verifiers and executor; through the verifiers themselves, 4 (2 + 1 DVN signers + 1 executor key, none shared). The owner route changes the attack, not the fix: post-quantum DVNs from other operators must ship first: MEDIUM. The ProxyAdmin 0x965b104e has no owner and the proxy's admin is immutable, so the code cannot change.

### Checks

- eth_getCode at block 26,590,000: 1,554 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5b0e68a82568e9af16337b1a07e9b8ed583f85e1
- EIP-1967 admin slot at block 26,590,000: 0x965b104e250648d01d4b3b72bac751cde809d29e
- Verified: 0xe3c3a57e as OptimizedTransparentUpgradeableProxy, 0x5b0e68a8 as UsdcProxyOFT
- value at block 26,590,000: 0.00 ETH + 1 priced token = $973,169
- Chain 198's trusted sender was set at block 18,169,075 and is still set; no check here covers other chains.
- Read at the block: getUlnConfig equals getAppUlnConfig for chain 198; quorum() of the four DVNs; the current signers of 0xa4fe5a5b (0x6a2fd45c) and 0xa59ba433 (0x86f0f839, 0x598ca393), from UpdateSigner logs, none a signer of 0x589dedbd; the executor key signs for none of the three; uaConfigLookup (receive version 5, its own library); hasStoredPayload for chain 198 false; the owner Safe; the ProxyAdmin's owner(). The source has no pause, rate limit or owner withdrawal. The receive library is ReceiveUln301 for every chain, so no ULNv2 oracle or relayer is trusted.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-13: checked by a second reader for #2427: every trusted chain and every guard on the release path read at the block, path live; upgradeable corrected to no (the ProxyAdmin has no owner); MEDIUM kept (step 2: the owner Safe switches DVNs only after their operators ship post-quantum ones).
- 2026-12-14: executor added as a trust point (its ADMIN_ROLE key): fewest keys 3 to 4; MEDIUM kept (step 2).
- 2026-12-14: owner route added (2-of-5 Safe, owners without code, can repoint the verifiers): fewest keys 4 to 2; MEDIUM kept (step 2).
