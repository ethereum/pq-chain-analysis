---
id: tokenbridge-50002cdf-dvn-escrow
format: 2
title: Token bridge releases its locked funds on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged owner or verifier keys release users' locked funds; the owner can switch once post-quantum verifiers exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  name: TokenBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x50002cdfe7ccb0c41f519c6eb0653158d11cd907#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
value:
  usd: 114987
  whose: mixed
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
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: 99776593182
  says: the contract holds 99,777 USDT
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa900000000000000000000000050002cdfe7ccb0c41f519c6eb0653158d11cd907000000000000000000000000000000000000000000000000000000000000006c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 108: 3 required DVNs'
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
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 108
  is: '0xf22bede237a07e121b56d91a491eb7bcdfd1f5907926a9e58338f964a01b17fa50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  says: the app trusts a sender on chain 108, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 231
  has: IERC20(token).safeTransfer(to, amountLD);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 67
  has: tvlSDs[_token] += amountSD;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: LzApp.sol
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: owner()(address)
  is: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
  says: the owner, who sets the app's LayerZero config
  for:
  - what
  - justification
  - action
  - notes
- id: set-config
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: LzApp.sol
  line: 71
  has: function setConfig(uint16 _version, uint16 _chainId, uint _configType, bytes calldata _config) external override onlyOwner {
  says: setConfig, which sets the app's verifiers and executor, is owner-only (LzApp)
  for:
  - what
  - justification
  - action
  - notes
- id: tvl-usdt
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: tvlSDs(address)(uint64)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 99707374430
  says: the USDT it records as locked, which caps a USDT release
  for:
  - notes
  - whose
- id: src-chain
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: aptosChainId()(uint16)
  is: 108
  says: the one source chain it accepts
  for:
  - notes
- id: not-paused
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: globalPaused()(bool)
  is: false
  says: releases are not paused
  for:
  - notes
- id: usdt-not-paused
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: pausedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: false
  says: USDT is not paused
  for:
  - notes
- id: supported
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is a supported token
  for:
  - notes
- id: cap-line
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 218
  has: 'require(tvlSD >= amountSD, "TokenBridge: insufficient liquidity");'
  says: a release cannot exceed the locked total
  for:
  - notes
- id: fee-line
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 161
  has: uint feeLD = accruedFeeLD(_token);
  says: the balance above the locked total is fees the owner withdraws
  for:
  - whose
- id: fee-usdt
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: accruedFeeLD(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 69218752
  says: 69 USDT of its balance is fees, the operator's part
  for:
  - whose
  - notes
- id: held-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: 31020173
  says: the contract holds 0.31 WBTC
  for:
  - evidence-1
- id: tvl-wbtc
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: tvlSDs(address)(uint64)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: 301441
  says: 0.30 WBTC is recorded as locked by users (6 shared decimals)
  for:
  - evidence-1
  - whose
  - notes
- id: wbtc-not-paused
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: pausedTokens(address)(bool)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: false
  says: WBTC is not paused
  for:
  - notes
- id: wbtc-supported
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: supportedTokens(address)(bool)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: true
  says: WBTC is a supported token
  for:
  - notes
- id: chain-gate
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 210
  has: 'require(_srcChainId == aptosChainId, "TokenBridge: invalid source chain id");'
  says: a release must come from the one chain set as aptosChainId
  for:
  - notes
- id: pause-line
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 213
  has: 'require(!globalPaused && !pausedTokens[token], "TokenBridge: paused");'
  says: a release checks the global and per-token pause
  for:
  - notes
- id: remote-gate
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: LzApp.sol
  line: 37
  has: keccak256(_srcAddress) == keccak256(trustedRemote)
  says: lzReceive accepts only the trusted sender of the source chain
  for:
  - notes
- id: remote-set
  logs: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  topic: '0xfa41487ad5d6728f0b19276fa1eddc16558578f5109fc39d2dc33c3230470dab'
  from: 15778991
  to: 15778991
  count: 1
  has: '000000000000000000000000000000000000000000000000000000000000006c'
  says: the owner set the trusted sender for chain 108 in this block
  for:
  - notes
- id: not-blocked
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 108
  - '0xf22bede237a07e121b56d91a491eb7bcdfd1f5907926a9e58338f964a01b17fa50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: false
  says: no stored payload blocks the chain 108 pathway at the endpoint
  for:
  - what
  - notes
- id: no-emergency
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: emergencyWithdrawEnabled()(bool)
  is: false
  says: the owner's emergency withdrawal of the locked funds is not unlocked
  for:
  - notes
- id: recent-release
  logs: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  topic: '0xfd19781f43410d9594fd4c02dd1d98dbe99099cbd222d5851a6e183c468d33ca'
  from: 26580000
  min: 1
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: Receive events show the release path paid out shortly before the block
  for:
  - what
  - evidence-3
  - notes
- id: receive-version
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: the app set no library of its own, so the endpoint default applies
  for:
  - notes
- id: app-dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x39e3f93800000000000000000000000050002cdfe7ccb0c41f519c6eb0653158d11cd907000000000000000000000000000000000000000000000000000000000000006c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the app set no DVN config of its own for chain 108, so defaults apply
  for:
  - notes
- id: uln-owner
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: the library owner who sets the default DVNs this app uses
  for:
  - notes
- id: owner-safe
  call: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - what
  - notes
- id: owner-safe-owners
  call: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
  fn: getOwners()(address[])
  is:
  - '0xfd3f88eca6cc5301b6d7068a09dc924ae9dfa3c3'
  - '0xa37b4a8a5538d2f21c4ea8a27db8eda8c6260d1d'
  - '0x79e2b9c1f6c9ed1375c93aaf139e6c4537f48523'
  - '0x00bd5c12508a346e4355c8ee085ae2bcb742e814'
  - '0xf02cc4dc84ac59bd6089baddceb9d4ef3aefb0f0'
  says: the owner Safe has five owners
  for:
  - what
  - notes
- id: owner-safe-modules
  call: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: the owner Safe has no module that acts without its owners' signatures
  for:
  - notes
- id: safe-owner-fd3f88ec
  code: '0xfd3f88eca6cc5301b6d7068a09dc924ae9dfa3c3'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: safe-owner-a37b4a8a
  code: '0xa37b4a8a5538d2f21c4ea8a27db8eda8c6260d1d'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: safe-owner-79e2b9c1
  code: '0x79e2b9c1f6c9ed1375c93aaf139e6c4537f48523'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: safe-owner-00bd5c12
  code: '0x00bd5c12508a346e4355c8ee085ae2bcb742e814'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: safe-owner-f02cc4dc
  code: '0xf02cc4dc84ac59bd6089baddceb9d4ef3aefb0f0'
  is: empty
  says: this Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - notes
- id: size-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signerSize()(uint64)
  is: 2
  says: this DVN has two signers
  for:
  - notes
- id: size-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signerSize()(uint64)
  is: 3
  says: this DVN has three signers
  for:
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: this DVN accepts one signer's signature
  for:
  - notes
- id: size-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signerSize()(uint64)
  is: 2
  says: this DVN has two signers
  for:
  - notes
- id: signer-38027580-1
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x4777be04572cf445ff2c711fe924522bfd559193'
  is: true
  says: 0x4777...9193 is a signer of DVN 0x38027580
  for:
  - notes
- id: signer-38027580-2
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x8e5f5b2aa22ebc274e5e8da08aef90c60fb9b4e4'
  is: true
  says: 0x8e5f...b4e4 is the other signer of DVN 0x38027580
  for:
  - notes
- id: signer-a59ba433-1
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: true
  says: 0x86f0...1d75 is a signer of DVN 0xa59ba433
  for:
  - notes
- id: signer-a59ba433-2
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: true
  says: 0x598c...64f7 is the other signer of DVN 0xa59ba433
  for:
  - notes
- id: not-shared-1
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x4777be04572cf445ff2c711fe924522bfd559193'
  is: false
  says: 0x4777...9193 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: not-shared-2
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x8e5f5b2aa22ebc274e5e8da08aef90c60fb9b4e4'
  is: false
  says: 0x8e5f...b4e4 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: not-shared-3
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: false
  says: 0x86f0...1d75 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: not-shared-4
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: false
  says: 0x598c...64f7 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: not-shared-5
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: false
  says: 0x86f0...1d75 is not a signer of DVN 0x38027580
  for:
  - notes
- id: not-shared-6
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: false
  says: 0x598c...64f7 is not a signer of DVN 0x38027580
  for:
  - notes
- id: only-executor
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveLibBaseE1.sol
  line: 88
  has: if (msg.sender != getExecutor(_receiver, _srcEid)) revert LZ_MessageLib_OnlyExecutor();
  says: only the app's executor can commit and deliver a verified packet
  for:
  - what
  - justification
  - notes
- id: executor
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  fn: getExecutor(address,uint32)(address)
  args:
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  - 108
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor for chain 108 is the default executor 0x17327273
  for:
  - notes
- id: executor-impl
  storage: '0x173272739bd7aa6e4e214714048a9fe699453059'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  says: the executor is a proxy to the Executor implementation 0x1ed8e51e
  for:
  - notes
- id: execute301-admin
  source: '0x1ed8e51e8ab2a00b2805aecf2c6ac0bb6521eae0'
  file: contracts/Executor.sol
  line: 152
  has: function execute301(bytes calldata _packet, uint256 _gasLimit) external onlyRole(ADMIN_ROLE) nonReentrant {
  says: the executor delivers a ReceiveUln301 packet only for an admin
  for:
  - justification
  - notes
- id: executor-admin
  call: '0x173272739bd7aa6e4e214714048a9fe699453059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: true
  says: 0xe93685f3 holds the executor's admin role
  for:
  - justification
  - notes
- id: executor-admin-eoa
  code: '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: empty
  says: the executor admin has no code, so it is one ECDSA key
  for:
  - justification
  - notes
- id: admin-not-signer-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of DVN 0x38027580
  for:
  - notes
- id: admin-not-signer-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: admin-not-signer-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0xe93685f3bba03016f02bd1828badd6195988d950'
  is: false
  says: the executor admin is not a signer of DVN 0xa59ba433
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
  note: "tools/verify_card.py, another model, from --prepare: Live release path settled by the checks: one source chain 108, default ULN301 with 3 ECDSA DVNs (2+2+1), executor-admin delivery, 3-of-5 Safe owner (setConfig); not paused, recent Receive"
  claims: "6be9cd85058a92d7fb3b133a4ab5f798c032774064c57553b6ce3c33437cd696"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 bridge holds users' locked USDT and WBTC and pays them out for transfers from chain 108; it is not paused and paid out just before this date. A quantum computer could forge 3 of its owner Safe's keys to repoint its verifiers, or the 6 keys its current ones need, and take the funds.

## Evidence

- The [bridge](https://etherscan.io/address/0x50002cdfe7ccb0c41f519c6eb0653158d11cd907#readContract) holds 99,777 USDT and 0.31 WBTC, of which it records 99,707 USDT and 0.30 WBTC as locked by users.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 3 DVNs for chain 108.
- The [bridge's events](https://etherscan.io/address/0x50002cdfe7ccb0c41f519c6eb0653158d11cd907#events) show a `Receive` payout of USDC in block 26,587,609.

## Reviewer notes

### Mechanism

Users lock tokens (sendToAptos adds to tvlSDs); a delivered message pays from the balance. Guards: lzReceive takes only Endpoint v1 and the trusted remote (LzApp 33, 37); srcChainId must be aptosChainId 108 (line 210); no global or token pause (line 213; USDT and WBTC unpaused); the token must be supported; the amount must not exceed tvlSDs (line 218), so a forged release takes at most the locked totals, not the fees; no stored payload blocks the pathway; the app is nonblocking: the path is live. The app set no library or DVN config (uaConfigLookup, getAppUlnConfig empty): defaults apply: ReceiveUln301 0x245b6e8f, 3 required DVNs 0x38027580 (quorum 2 of 2), 0x589dedbd (2 of 3), 0xa59ba433 (1 of 2), no optional DVNs, 260 confirmations. Each is an ECDSA signer quorum; no signer is shared. Only the app's executor can commit and deliver (ReceiveLibBaseE1 88): the default executor 0x17327273, a proxy to Executor 0x1ed8e51e whose execute301 needs ADMIN_ROLE, held by 0xe93685f3, no code and no DVN signer. The library owner 0xbe010a7e sets these defaults. The app's owner, a 3-of-5 Safe 0x65bb797c (no module), can set its own library, DVNs and executor (setConfig, setReceiveVersion), clear the trusted remote or pause; the code cannot be upgraded. Fewest keys 3: three of the Safe's five owners, all with no code, could repoint verifiers and executor; through the verifiers, 6 (2 + 2 + 1 signers, executor admin). The fix is a setting once other operators ship post-quantum DVNs and executors: several parties, MEDIUM; the owner route and executor key change the attack, not the fix.

### Checks

- eth_getCode at block 26,590,000: 18,979 bytes; proxy slots empty; no DELEGATECALL or upgrade selector; verified as TokenBridge
- value at block 26,590,000: 0.03 ETH + 5 priced tokens = $114,987
- SetTrustedRemote(Address) logs since deployment (block 15,778,949): one, chain 108, still set: the only trusted chain.
- RegisterToken logs: WETH, USDT, USDC, USDD, WBTC; all supported and unpaused. Each balance is above its tvlSDs; the rest is fees (accruedFeeLD), the operator's: mixed, mostly users'.
- Read at the block: library and DVN config, quorums, signers across DVNs, executor slot and admin, the Safe's threshold, owners and their code, modules, hasStoredPayload, emergencyWithdrawEnabled (false).

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: checked by a second reader for #2427: every trusted chain (108 only) and every guard read, path live; executor added as a trust point, fewest keys 6 (5 signers + 1 executor admin); MEDIUM kept (step 2: the owner Safe switches only after post-quantum DVNs and executors ship).
- 2026-12-14: owner route added for #2427: Safe owners have no code; fewest keys 3 (verifier route 6); MEDIUM kept (step 2: same fix).
