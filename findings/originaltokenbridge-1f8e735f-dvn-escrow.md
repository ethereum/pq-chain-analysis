---
id: originaltokenbridge-1f8e735f-dvn-escrow
format: 2
title: Token bridge releases its locked funds on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26739200
contract:
  address: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  name: OriginalTokenBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1f8e735f424b7a49a885571a2fa104e8c13c26c7#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xc22d21612462d01e4a855973609ee9ac6183b195'
value:
  usd: 7526390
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
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 7507617171441
  says: the contract holds 7,507,617 USDC
  for:
  - evidence-1
  - whose
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 3779637852
  says: the contract holds 3,780 USDT
  for:
  - evidence-1
- id: held-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 310060
  says: the contract holds 0.0031 WBTC
  for:
  - evidence-1
- id: held-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: 10922728663383547784
  says: the contract holds 10.92 WETH
  for:
  - evidence-1
- id: tvl-weth
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: totalValueLockedSD(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 10922728663383547784
  says: all of its WETH is recorded as locked by users
  for:
  - whose
  - notes
- id: tvl-usdt
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: totalValueLockedSD(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 3779634922
  says: nearly all of its USDT is recorded as locked by users
  for:
  - whose
  - notes
- id: tvl-wbtc
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: totalValueLockedSD(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: 310055
  says: nearly all of its WBTC is recorded as locked by users
  for:
  - whose
  - notes
- id: supported-weth
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: supportedTokens(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is a supported token, so a message can release it
  for:
  - notes
- id: supported-usdt
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is a supported token, so a message can release it
  for:
  - notes
- id: supported-wbtc
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: supportedTokens(address)(bool)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: true
  says: WBTC is a supported token, so a message can release it
  for:
  - notes
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa90000000000000000000000001f8e735f424b7a49a885571a2fa104e8c13c26c70000000000000000000000000000000000000000000000000000000000000124'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 292: 2 required DVNs'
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
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 292
  is: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c71f8e735f424b7a49a885571a2fa104e8c13c26c7'
  says: the app trusts a sender on chain 292, so the pathway is live
  for:
  - what
  - notes
- id: remote-set
  logs: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  topic: '0xfa41487ad5d6728f0b19276fa1eddc16558578f5109fc39d2dc33c3230470dab'
  from: 20286923
  to: 20286923
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000124'
  says: the owner set the trusted sender for chain 292 in this block
  for:
  - notes
- id: remote-gate
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 37
  has: keccak256(_srcAddress) == keccak256(trustedRemote)
  says: lzReceive accepts only the trusted sender of the source chain
  for:
  - notes
- id: chain-gate
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 126
  has: require(srcChainId == remoteChainId
  says: a release must come from the one remote chain set in the contract
  for:
  - notes
- id: amount-line
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 128
  has: (uint8 packetType, address token, address to, uint withdrawalAmountSD, uint totalAmountSD, bool unwrapWeth)
  says: the amount paid and the amount deducted are separate fields of the message
  for:
  - notes
- id: no-pause
  selector: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: pause()
  absent: true
  says: the bridge has no pause function
  for:
  - what
  - notes
- id: not-blocked
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 292
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c71f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is: false
  says: no stored payload blocks the chain 292 pathway at the endpoint
  for:
  - what
  - notes
- id: receive-version
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  is:
  - 4
  - 5
  - '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  - '0xd231084bfb234c107d3ee2b22f97f3346fdaf705'
  says: the app set receive version 5 itself, not the endpoint default
  for:
  - notes
- id: app-dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x39e3f9380000000000000000000000001f8e735f424b7a49a885571a2fa104e8c13c26c70000000000000000000000000000000000000000000000000000000000000124'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the app sets its own 2 required DVNs and no optional ones for chain 292
  for:
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs two signers' signatures
  for:
  - notes
- id: size-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signerSize()(uint64)
  is: 3
  says: this DVN has three signers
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
- id: owner-safe
  call: '0xc22d21612462d01e4a855973609ee9ac6183b195'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - what
  - notes
- id: owner-owners
  call: '0xc22d21612462d01e4a855973609ee9ac6183b195'
  fn: getOwners()(address[])
  is:
  - '0xda1adb91e621fe475dfa2c3160f6aa9bfc2be3c0'
  - '0x19069fa7a2a7546d93c2a1397dde6afc85344472'
  - '0xc3a9d37f723b06feb1df317b10e39dd2de699369'
  - '0xc2dd6d8f219e63ce5add224d86f38ae9093efa9d'
  - '0xf479e227ba8368d7894ae7b22f16af500218c09c'
  says: of 5 owners
  for:
  - what
  - notes
- id: owner-1-eoa
  code: '0xc3a9d37f723b06feb1df317b10e39dd2de699369'
  is: empty
  says: the first Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-2-eoa
  code: '0xc2dd6d8f219e63ce5add224d86f38ae9093efa9d'
  is: empty
  says: the second Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-3-eoa
  code: '0xf479e227ba8368d7894ae7b22f16af500218c09c'
  is: empty
  says: the third Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-4-eoa
  code: '0xda1adb91e621fe475dfa2c3160f6aa9bfc2be3c0'
  is: empty
  says: the fourth Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: owner-5-eoa
  code: '0x19069fa7a2a7546d93c2a1397dde6afc85344472'
  is: empty
  says: the fifth Safe owner has no code, so it is one ECDSA key
  for:
  - what
  - notes
- id: a59ba433-signer-1
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: true
  says: 0x86f0...1d75 is a signer of DVN 0xa59ba433
  for:
  - notes
- id: a59ba433-signer-2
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
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: false
  says: 0x86f0...1d75 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: not-shared-2
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: false
  says: 0x598c...64f7 is not a signer of DVN 0x589dedbd
  for:
  - notes
- id: recent-release
  logs: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  topic: '0x5e3da8fba24af91505c66214c9e629ba712ce2c1b8c318f14f7024fdcba544a8'
  from: 26700000
  to: 26709999
  min: 1
  says: ReceiveToken events show the release path paid out shortly before the block
  for:
  - what
  - evidence-3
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
  - '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  - 292
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor for chain 292 is the default executor 0x17327273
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
- id: credit
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 141
  has: IERC20(token).safeTransfer(to, withdrawalAmountLD);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 109
  has: totalValueLockedSD[token] += amountSD;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: owner()(address)
  is: '0xc22d21612462d01e4a855973609ee9ac6183b195'
  says: the owner, who sets the app's LayerZero config
  for:
  - what
  - justification
  - action
  - notes
- id: set-config
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(uint16 _version, uint16 _chainId, uint _configType, bytes calldata _config) external override onlyOwner {
  says: setConfig is owner-only (LzApp), so the owner can repoint the app's verifiers and executor
  for:
  - what
  - justification
  - action
  - notes
- id: tvl-usdc
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: totalValueLockedSD(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 7507616966136
  says: all but 0.20 of its USDC is recorded as locked by users
  for:
  - notes
  - whose
- id: remote
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: remoteChainId()(uint16)
  is: 292
  says: the one source chain it accepts
  for:
  - notes
- id: supported
  call: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is a supported token
  for:
  - notes
- id: cap-line
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 132
  has: totalValueLockedSD[token] -= totalAmountSD;
  says: each release lowers the locked total, which reverts below zero
  for:
  - notes
- id: fee-line
  source: '0x1f8e735f424b7a49a885571a2fa104e8c13c26c7'
  file: contracts/OriginalTokenBridge.sol
  line: 64
  has: return IERC20(token).balanceOf(address(this)) - _amountSDtoLD(token, totalValueLockedSD[token]);
  says: the balance above the locked total is fees the owner withdraws
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: Live release path settled: only chain 292 passes (line 126), app's 2 DVNs (2/3, 1/2) and admin-only executor read at block, no pause or stored payload; owner Safe 2-of-3 (no modules) is fewest keys"
  claims: "4bff863198da87f729c30de33b15aa05662bddbb95f8937b8921fb38b794ceb9"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a forged 2-DVN message releases the bridge's 7.5M USDC (dvns, ecdsa-*, credit, amount-line); the 2-of-5 Safe of plain-key owners sets the app's verifiers (owner, owner-safe, set-config)"
  claims: "f2836bf25385c4808896649eed2f9f1035e6b00a815262b362ea35a8e803aed6"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-a59ba433-dvn-ecdsa-signers, safe-c22d2161-admin-owner-keys]
---

## What happens

This LayerZero v1 bridge holds users' locked USDC, USDT, WETH and WBTC and pays them out for transfers from chain 292; payouts are live. A quantum computer could forge the ECDSA keys of its 2 verifiers and executor, or 2 of its owner Safe's 5 keys to repoint them, and take the funds.

## Evidence

- The [bridge](https://etherscan.io/address/0x1f8e735f424b7a49a885571a2fa104e8c13c26c7#readContract) holds 7,507,617 USDC, 3,780 USDT, 10.92 WETH and 0.0031 WBTC.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 2 DVNs for chain 292.
- The [bridge's events](https://etherscan.io/address/0x1f8e735f424b7a49a885571a2fa104e8c13c26c7#events) show `ReceiveToken` payouts up to block 26,701,515.

## Reviewer notes

### Mechanism

A delivered unlock message pays from the balance. Guards: lzReceive takes only Endpoint v1 and the trusted remote (LzApp 33, 37); srcChainId must be 292 (line 126); the token must be supported (all are); no pause, rate limit, cap or stored payload. Paid and deducted amounts are separate message fields (line 128), so the locked total does not cap a forged release. Messages come through ReceiveUln301 (version 5, the app's); the app's config for chain 292 requires DVNs 0x589dedbd (2 of 3) and 0xa59ba433 (1 of 2), no optional DVNs. Only the app's executor commits the packet (ReceiveLibBaseE1 88): default executor 0x17327273, proxy to Executor 0x1ed8e51e, whose execute301 needs ADMIN_ROLE (line 152), held by 0xe93685f3, no code. No key is shared. The owner, a 2-of-5 Safe 0xc22d2161 whose owners have no code, can repoint verifiers and executor (setConfig, LzApp 71; setReceiveVersion); no upgrade. Fewest keys 2: two of the owner Safe's five keys could repoint the verifiers; through the verifiers themselves, 4 (3 DVN + 1 executor). The fix is a setting once DVN and executor operators ship post-quantum ones: several parties, MEDIUM; the owner route changes the attack, not the fix.

### Checks

- 15,241 bytes; proxy slots empty, not a clone, no DELEGATECALL or upgrade selector
- owner() at the block: Safe 0xc22d2161, threshold 2, 5 owners, each with no code
- Verified on Sourcify/Blockscout/Routescan as OriginalTokenBridge
- value: 0.00 ETH + 7 priced tokens = $7,526,390
- SetTrustedRemote(Address) logs from deployment (block 20,286,567) to the block: one, chain 292, still set: the only trusted chain.
- Read at the block: the LayerZero settings, the DVNs' quorums; getExecutor, its EIP-1967 slot, hasRole for 0xe93685f3 and its code, signers() of each DVN for it (false).
- 0xa59ba433's signers, from UpdateSigner logs since its deployment and signers() at the block: 0x86f0...1d75 and 0x598c...64f7, neither a signer of 0x589dedbd.
- Whose: totalValueLockedSD equals the WETH balance and is within 0.20 USDC and 0.003 USDT of the others; the rest is fees.
- ReceiveToken logs: the last payout before the block is in block 26,701,515.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-13: checked by a second reader for #2427: every trusted chain (292 only) and every guard read at the block, path live; 3 distinct keys release funds; whose set to users (fees are cents); WETH added to the holdings; MEDIUM kept (step 2: the owner Safe switches DVNs only after their operators ship post-quantum ones).
- 2026-12-14: executor added for #2427: only its admin key 0xe93685f3 delivers a packet; fewest keys 4 (3 DVN + 1 executor); MEDIUM kept (step 2 unchanged).
- 2026-12-14: owner route added for #2427: fewest keys 2 (owner Safe) against 4 (verifiers); MEDIUM kept (step 2 unchanged).
- 2026-12-29: #6541: re-read; the owner Safe has 5 owners, not 3.
