---
id: pool-38ea4522-oracle-relayer-release
format: 2
title: Stargate USDT pool pays out on forgeable LayerZero v1 messages
status: confirmed
severity: MEDIUM
justification: A forged oracle signer and relayer key deliver a payout; the owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  name: Pool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 302479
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
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the endpoint takes this app's messages from UltraLightNodeV2
  for:
  - what
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  is: 302662899285
  says: the contract holds 302,663 USDT
  for:
  - evidence-1
  - whose
- id: app-config
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xa4662222000000000000000000000000000000000000000000000000000000000000006e000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: 'getAppConfig for chain 110: oracle 0xa59ba433, relayer 0x902f0971, library version 2'
  for:
  - what
  - evidence-2
  - justification
- id: relayer-gate
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 81
  has: 'require(uaConfig.relayer == msg.sender, "LayerZero: invalid relayer");'
  says: only the app's relayer can submit a packet proof
  for:
  - what
  - notes
- id: oracle-hash
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 88
  has: uint storedConfirmations = hashLookup[uaConfig.oracle][_srcChainId][_lookupHash][_blockData];
  says: the proof is checked against a block hash the app's oracle posted
  for:
  - what
  - evidence-2
  - notes
- id: deliver
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 113
  has: endpoint.receivePayload(_srcChainId, pathData, _dstAddress, _packet.nonce, _gasLimit, _packet.payload);
  says: a proven packet is delivered to the app
  for:
  - what
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The app's oracle recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: peer
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 110
  is: '0x352d8275aae3e0c2404d9f68f6cee084b5beb3dd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge accepts chain 110 messages from its configured peer
  for:
  - what
  - notes
- id: router-of-bridge
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: router()(address)
  is: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  says: the Bridge forwards to the Router
  for:
  - what
- id: bridge-of-router
  call: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  fn: bridge()(address)
  is: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Router accepts calls only from this Bridge
  for:
  - what
- id: pool-router
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: router()(address)
  is: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  says: the pool accepts calls only from this Router
  for:
  - what
- id: pool-token
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool holds USDT
  for:
  - what
  - evidence-1
- id: bridge-endpoint
  source: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  file: contracts/Bridge.sol
  line: 64
  has: 'require(msg.sender == address(layerZeroEndpoint), "Stargate: only LayerZero endpoint can call lzReceive");'
  says: Bridge.lzReceive accepts only the endpoint
  for:
  - what
  - notes
- id: bridge-swap
  source: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  file: contracts/Bridge.sol
  line: 91
  has: router.swapRemote(_srcChainId, _srcAddress, _nonce, srcPoolId, dstPoolId, dstGasForCall, toAddress, s, payload);
  says: a swap message goes to Router.swapRemote with the amounts it carries
  for:
  - what
  - evidence-2
  - notes
- id: router-gate
  source: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  file: contracts/Router.sol
  line: 58
  has: 'require(msg.sender == address(bridge), "Bridge: caller must be Bridge.");'
  says: Router.swapRemote accepts only the Bridge
  for:
  - what
  - notes
- id: router-swap
  source: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  file: contracts/Router.sol
  line: 403
  has: try pool.swapRemote(_srcChainId, _srcPoolId, _to, _s) returns (uint256 amountLD) {
  says: the Router calls the pool's swapRemote
  for:
  - what
  - notes
- id: pool-gate
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/Pool.sol
  line: 118
  has: 'require(msg.sender == router, "Stargate: only the router can call this method");'
  says: the pool accepts only the Router
  for:
  - what
- id: pool-lkb
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/Pool.sol
  line: 325
  has: chainPaths[chainPathIndex].lkb = chainPaths[chainPathIndex].lkb.sub(_s.lkbRemove);
  says: the only bookkeeping guard subtracts an amount the message names
  for:
  - what
  - notes
- id: pool-pay
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/Pool.sol
  lines:
  - 328
  - 329
  has: _safeTransfer(token, _to, amountLD);
  says: swapRemote pays the amount the message names from the pool's balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  file: contracts/Router.sol
  line: 103
  has: _safeTransferFrom(pool.token(), msg.sender, address(pool), _amountLD);
  says: liquidity providers deposit into the pool
  for:
  - whose
- id: fees
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/Pool.sol
  line: 321
  has: protocolFeeBalance = protocolFeeBalance.add(_s.protocolFee);
  says: the pool also books protocol fees, which its owner side withdraws
  for:
  - whose
- id: owner
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: owner()(address)
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the Bridge owner, who sets its LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  file: contracts/Bridge.sol
  lines:
  - 239
  - 244
  has: onlyOwner
  says: setConfig on the Bridge is owner-only
  for:
  - justification
  - action
- id: owner-onesig
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the Bridge owner is a multisig that needs 5 signatures
  for:
  - notes
- id: owner-is-onesig
  source: '0xbe634b030feaab661300667eaf82510a3a025413'
  file: contracts/OneSig.sol
  line: 18
  has: contract OneSig is MultiSig, ReentrancyGuard, ExecutorStore {
  says: the Bridge owner is a OneSig multisig contract, not a Safe
  for:
  - notes
- id: onesig-ecdsa
  source: '0xbe634b030feaab661300667eaf82510a3a025413'
  file: contracts/MultiSig.sol
  line: 180
  has: address currentSigner = ECDSA.recover(_digest, signature);
  says: OneSig checks each of its threshold signatures with ECDSA recovery
  for:
  - notes
- id: onesig-signers
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: getSigners()(address[])
  is:
  - '0xa37b4a8a5538d2f21c4ea8a27db8eda8c6260d1d'
  - '0xc85afb9a1bbaa945cb332a0a1937d71df229ca01'
  - '0xc6a38f3da88ff791e296c6e05cd669d22a979e03'
  - '0x79e2b9c1f6c9ed1375c93aaf139e6c4537f48523'
  - '0x7af22925107a18f27a86f53e75a81073a9b751e2'
  - '0x502da99deb1e79feface951bd9f7605d3f26dec6'
  - '0xddbb3ff1f4c50fa3304e33e4c9e2b46e24280101'
  says: the OneSig has seven signers
  for:
  - notes
- id: onesig-signer-a37b4a8a
  code: '0xa37b4a8a5538d2f21c4ea8a27db8eda8c6260d1d'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-c85afb9a
  code: '0xc85afb9a1bbaa945cb332a0a1937d71df229ca01'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-c6a38f3d
  code: '0xc6a38f3da88ff791e296c6e05cd669d22a979e03'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-79e2b9c1
  code: '0x79e2b9c1f6c9ed1375c93aaf139e6c4537f48523'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-7af22925
  code: '0x7af22925107a18f27a86f53e75a81073a9b751e2'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-502da99d
  code: '0x502da99deb1e79feface951bd9f7605d3f26dec6'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: onesig-signer-ddbb3ff1
  code: '0xddbb3ff1f4c50fa3304e33e4c9e2b46e24280101'
  is: empty
  says: this OneSig signer has no code, so it is one ECDSA key
  for:
  - notes
- id: set-receive-version
  source: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  file: contracts/Bridge.sol
  line: 252
  has: function setReceiveVersion(uint16 version) external override onlyOwner {
  says: only the Bridge owner can move it to another receive library
  for:
  - action
  - notes
- id: peer-set-once
  source: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  file: contracts/Bridge.sol
  line: 208
  has: 'require(bridgeLookup[_chainId].length == 0, "Stargate: Bridge already set!");'
  says: a peer, once set, cannot be changed or cleared
  for:
  - notes
- id: receive-version
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: uaConfigLookup(address)(uint16,uint16,address,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is:
  - 2
  - 2
  - '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  - '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the Bridge chose UltraLightNodeV2 itself, not the endpoint default
  for:
  - notes
- id: paths
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: getChainPathsLength()(uint256)
  is: 26
  says: the pool has 26 chain paths, over 17 chain ids
  for:
  - notes
- id: peer-101
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 101
  is: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 101 (Ethereum itself) has a peer
  for:
  - notes
- id: peer-102
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 102
  is: '0x6694340fc020c5e6b96567843da2df01b2ce1eb6296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 102 has a peer
  for:
  - what
  - notes
- id: peer-106
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 106
  is: '0x9d1b1669c73b033dfe47ae5a0164ab96df25b944296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 106 has a peer
  for:
  - what
  - notes
- id: peer-109
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 109
  is: '0x9d1b1669c73b033dfe47ae5a0164ab96df25b944296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 109 has a peer
  for:
  - what
  - notes
- id: peer-111
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 111
  is: '0x701a95707a0290ac8b90b3719e8ee5b210360883296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 111 has a peer
  for:
  - what
  - notes
- id: peer-112
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 112
  is: '0x45a01e4e04f14f7a4a6702c74187c5f6222033cd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 112 has a peer
  for:
  - what
  - notes
- id: peer-177
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 177
  is: '0x45f1a95a4d3f3836523f5c83673c797f4d4d263b296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 177 has a peer
  for:
  - what
  - notes
- id: peer-181
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 181
  is: '0x45f1a95a4d3f3836523f5c83673c797f4d4d263b296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 181 has a peer
  for:
  - what
  - notes
- id: peer-184
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 184
  is: '0xaf54be5b6eec24d6bfacf1cce4eaf680a8239398296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: chain 184 has a peer
  for:
  - what
  - notes
- id: own-config-102
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 102
  is: [2, 20, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 102 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-106
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 106
  is: [2, 12, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 106 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-109
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 109
  is: [2, 512, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 109 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-110
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 110
  is: [2, 20, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 110 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-111
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 111
  is: [2, 20, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 111 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-112
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 112
  is: [2, 5, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 112 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-177
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 177
  is: [2, 2, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 177 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-181
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 181
  is: [2, 2, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 181 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-184
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 184
  is: [2, 10, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5']
  says: the Bridge's own config for chain 184 names oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - what
  - evidence-3
  - notes
- id: own-config-101
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: appConfig(address,uint16)(uint16,uint64,address,uint16,uint64,address)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  - 101
  is: [0, 0, '0x0000000000000000000000000000000000000000', 0, 0, '0x0000000000000000000000000000000000000000']
  says: the Bridge sets nothing for chain 101, so it takes the library's defaults
  for:
  - notes
- id: config-101
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: getAppConfig(uint16,address)((uint16,uint64,address,uint16,uint64,address))
  args:
  - 101
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: [2, 15, '0x902f09715b6303d4173037652fa7377e5b98089e', 2, 15, '0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc']
  says: chain 101 uses default oracle 0xd56e4eab and the same relayer
  for:
  - notes
- id: defaults-source
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 256
  has: if (config.oracle == address(0x0)) {
  says: a field the app leaves empty takes the library's default
  for:
  - notes
- id: uln-owner
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: the owner of UltraLightNodeV2, who sets its defaults
  for:
  - notes
- id: uln-owner-onesig
  call: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  fn: threshold()(uint256)
  is: 5
  says: the library owner is a multisig that needs 5 signatures
  for:
  - notes
- id: quorum-d56e4eab
  call: '0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc'
  fn: quorum()(uint64)
  is: 2
  says: the chain 101 default oracle needs two signers
  for:
  - notes
- id: inbound-nonce-101
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getInboundNonce(uint16,bytes)(uint64)
  args:
  - 101
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: 2
  says: two messages from chain 101 have been delivered
  for:
  - notes
- id: old-ids-closed
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 85
  has: 'require(remoteAddressSize != 0, "LayerZero: incorrect remote address size");'
  says: a chain with no address size set cannot deliver a packet
  for:
  - notes
- id: size-1
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 1
  is: 0
  says: chain id 1 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-2
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 2
  is: 0
  says: chain id 2 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-6
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 6
  is: 0
  says: chain id 6 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-9
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 9
  is: 0
  says: chain id 9 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-10
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 10
  is: 0
  says: chain id 10 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-11
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 11
  is: 0
  says: chain id 11 has no address size, so no packet arrives from it
  for:
  - notes
- id: size-12
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: chainAddressSizeMap(uint16)(uint256)
  args:
  - 12
  is: 0
  says: chain id 12 has no address size, so no packet arrives from it
  for:
  - notes
- id: peer-2
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 2
  is: '0x6694340fc020c5e6b96567843da2df01b2ce1eb6'
  says: old chain ids have a 20-byte peer, shorter than any delivered path
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: the oracle accepts one signer's signature
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: oracle-not-paused
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: paused()(bool)
  is: false
  says: the oracle is not paused
  for:
  - notes
- id: quorum-admin
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: a signer quorum alone can make any account an admin that sends calls
  for:
  - notes
- id: signer-not-relayer-owner
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  is: false
  says: the relayer owner is not one of the oracle's signers
  for:
  - notes
- id: relayer-impl
  storage: '0x902f09715b6303d4173037652fa7377e5b98089e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b830a5afcbebb936c30c607a18bbba9f5b0a592f'
  says: the relayer is a proxy to RelayerV2
  for:
  - notes
- id: relayer-approved
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  lines:
  - 97
  - 102
  has: if (owner() != msg.sender) {
  says: the relayer's owner, or an address it approves, can submit proofs
  for:
  - what
  - evidence-3
  - notes
- id: relayer-proof
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  line: 336
  has: ') external payable onlyApproved nonReentrant {'
  says: validateTransactionProofV2 is limited to approved senders
  for:
  - notes
- id: relayer-owner
  call: '0x902f09715b6303d4173037652fa7377e5b98089e'
  fn: owner()(address)
  is: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  says: the relayer's owner
  for:
  - what
  - evidence-3
  - notes
- id: relayer-owner-key
  code: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  is: empty
  says: the relayer's owner has no code, so it is one ECDSA key
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: relayer-proxy-admin
  storage: '0x902f09715b6303d4173037652fa7377e5b98089e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000a658742d33ebd2ce2f0bdff73515aa797fd161d9'
  says: the relayer proxy's admin contract
  for:
  - notes
- id: relayer-proxy-admin-owner
  call: '0xa658742d33ebd2ce2f0bdff73515aa797fd161d9'
  fn: owner()(address)
  is: '0x76f6d257ceb5736cbcaab5c48e4225a45f74d6e5'
  says: the owner of the relayer's proxy admin
  for:
  - notes
- id: relayer-proxy-admin-owner-key
  code: '0x76f6d257ceb5736cbcaab5c48e4225a45f74d6e5'
  is: empty
  says: that owner has no code, so it is one ECDSA key too
  for:
  - notes
- id: not-blocked-110
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 110
  - '0x352d8275aae3e0c2404d9f68f6cee084b5beb3dd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: false
  says: no stored payload blocks the chain 110 path
  for:
  - notes
- id: stop-swap
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/Pool.sol
  line: 172
  has: 'require(!stopSwap, "Stargate: swap func stopped");'
  says: the pool's stop flag guards only local swaps, not swapRemote
  for:
  - notes
- id: pool-of-router
  call: '0x06d538690af257da524f25d0cd52fd85b1c2173e'
  fn: getPool(uint256)(address)
  args:
  - 2
  is: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  says: the Router's factory maps pool id 2 to this pool
  for:
  - what
  - notes
- id: recent-payouts
  logs: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  topic: '0xfb2b592367452f1c437675bed47f5e1e6c25188c17d7ba01a12eb030bc41ccef'
  from: 26580001
  count: 11
  says: the pool paid 11 swaps from other chains in the 10,000 blocks to the block
  for:
  - what
  - evidence-1
  - notes
- id: recent-delivery
  tx: '0x6d7bf8653e0f64696ac62b9e8bef5305ab1d4dea56ce8e844060fb38e5ff5ff1'
  to: '0x902f09715b6303d4173037652fa7377e5b98089e'
  ok: true
  says: a relayer call in block 26,586,373 delivered a chain 111 swap the pool paid
  for:
  - notes
- id: lp-liquidity
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: totalLiquidity()(uint256)
  is: 204032573054
  says: 204,033 USDT of the balance is liquidity providers' deposits
  for:
  - whose
- id: protocol-fees
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: protocolFeeBalance()(uint256)
  is: 856606437
  says: 857 USDT of the balance is protocol fees, the operator's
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
  note: "tools/verify_card.py, another model, from --prepare: Bridge.lzReceive->Router->Pool.swapRemote pays the named amount (Pool.sol:328-329); nine chains on oracle 0xa59ba433 quorum 1 plus single-key relayer owner; 11 payouts show it live"
  claims: "29d87e425ab2198f4e57a429d3b1a4b45c85c5314c3fa79a9f88e5dba9722a3a"
related:
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
- pool-38ea4522-signed-shortcut-lost
---

## What happens

This Stargate pool holds 302,663 USDT and pays the amount a swap message names. The path is live. A message from any of nine chains needs one signature from its oracle and a proof sent by its relayer's owner: two ECDSA keys a quantum computer could derive, enough to drain it.

## Evidence

- The [pool](https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#events) holds 302,663 USDT and paid 11 swaps from other chains in the 10,000 blocks before this date.
- [Bridge.lzReceive](https://etherscan.io/address/0x296f55f8fb28e498b858d0bcda06d955b2cb3f97#code) passes a swap message to the Router, which has the pool pay the amount the message names.
- [UltraLightNodeV2](https://etherscan.io/address/0x4d73adb72bc3dd368966edd0f0b2148401a178e2#readContract) takes the Bridge's messages on its oracle 0xa59ba433, quorum 1, and its relayer, whose owner is one key.

## Reviewer notes

### Mechanism

Bridge 0x296f55f8.lzReceive (only the endpoint and the source chain's peer) decodes a swap and calls Router 0x8731d54e.swapRemote (only the Bridge), which calls Pool.swapRemote (only the Router; the factory maps pool id 2 here); it lowers lkb by the message's lkbRemove and pays amount + eqReward from its balance. stopSwap guards only local swaps; the Bridge and Router have no pause and no rate limit; no stored payload blocks a path. The Bridge chose UltraLightNodeV2 itself. A packet is delivered when the app's relayer 0x902f0971 (msg.sender) proves it against a block hash posted by the app's oracle. For chains 102, 106, 109, 110, 111, 112, 177, 181 and 184 the Bridge sets its own config: oracle 0xa59ba433 (a DVN, quorum 1, not paused; quorumChangeAdmin lets one signer appoint the admin that sends calls) and relayer 0x902f0971, a proxy to RelayerV2 whose proofs only its owner 0x9f403140, an account with no code, or an address it approves can send. Fewest keys 2: one oracle signer and the relayer owner, who is not a signer; the relayer's proxy admin is owned by another single key. Chain 101 (Ethereum itself, two messages delivered) takes the library defaults: oracle 0xd56e4eab, quorum 2, and the same relayer: 3 keys; its defaults are set by UltraLightNodeV2's owner, a 5-signature multisig. Chain ids 1, 2, 6, 9, 10, 11 and 12 have chain paths and 20-byte peers but no address size in the library, so no packet arrives from them. The path is live: 11 payouts in the 10,000 blocks to the block. Peers are set once and cannot be cleared; the Bridge owner 0xbe634b03, a OneSig (not a Safe) needing 5 of its 7 signers, all with no code, checked by ECDSA, can change the oracle and relayer (setConfig) or the library (setReceiveVersion): an owner route of 5 keys. The fix is a setting once other operators ship post-quantum verifiers: several parties, MEDIUM; the owner route changes the attack, not the fix.

### Checks

- eth_getCode at block 26,590,000: 17,626 bytes; proxy slots empty, not a clone, no DELEGATECALL or upgrade selector; owner() and admin(): no answer; verified, name Pool
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $302,479
- 26 chain paths name 17 chain ids; for each: bridgeLookup, appConfig, getAppConfig, ulnLookup, chainAddressSizeMap, inboundProofLibrary (version 2 set where open), getInboundNonce, hasStoredPayload.
- Balance split: totalLiquidity 204,033 USDT (liquidity providers), protocolFeeBalance 857 USDT (operator).

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: second reader for #2427: all 17 chain ids read, nine on oracle 0xa59ba433 (2 keys), chain 101 on 0xd56e4eab (3 keys); path live; MEDIUM kept (step 2: several parties).
- 2026-12-14: owner route added for #2427: the Bridge owner is a OneSig, 5 of 7 signers with no code; fewest keys stay 2 (owner route 5); MEDIUM kept (step 2: same fix).
