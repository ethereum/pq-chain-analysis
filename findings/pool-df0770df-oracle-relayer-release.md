---
id: pool-df0770df-oracle-relayer-release
format: 2
title: Stargate USDC pool pays out on forgeable LayerZero v1 messages
status: confirmed
severity: MEDIUM
justification: Two forged ECDSA keys, an oracle signer and a relayer, deliver a payout; the owner can switch verifiers later.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  name: Pool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xdf0770df86a8034b3efef0a1bb3c889b8332ff56#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 244371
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
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  is: 244397733423
  says: the contract holds 244,398 USDC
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
  - evidence-3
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
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: router()(address)
  is: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  says: the pool accepts calls only from this Router
  for:
  - what
- id: pool-token
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool holds USDC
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
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/Pool.sol
  line: 118
  has: 'require(msg.sender == router, "Stargate: only the router can call this method");'
  says: the pool accepts only the Router
  for:
  - what
- id: pool-lkb
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/Pool.sol
  line: 325
  has: chainPaths[chainPathIndex].lkb = chainPaths[chainPathIndex].lkb.sub(_s.lkbRemove);
  says: the only bookkeeping guard subtracts an amount the message names
  for:
  - what
  - notes
- id: pool-pay
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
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
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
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
- id: peer-101
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 101
  is: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 101
  for:
  - notes
- id: peer-102
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 102
  is: '0x6694340fc020c5e6b96567843da2df01b2ce1eb6296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 102
  for:
  - notes
- id: peer-106
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 106
  is: '0x9d1b1669c73b033dfe47ae5a0164ab96df25b944296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 106
  for:
  - notes
- id: peer-109
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 109
  is: '0x9d1b1669c73b033dfe47ae5a0164ab96df25b944296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 109
  for:
  - notes
- id: peer-111
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 111
  is: '0x701a95707a0290ac8b90b3719e8ee5b210360883296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 111
  for:
  - notes
- id: peer-112
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 112
  is: '0x45a01e4e04f14f7a4a6702c74187c5f6222033cd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 112
  for:
  - notes
- id: peer-181
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 181
  is: '0x45f1a95a4d3f3836523f5c83673c797f4d4d263b296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 181
  for:
  - notes
- id: peer-184
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 184
  is: '0xaf54be5b6eec24d6bfacf1cce4eaf680a8239398296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 184
  for:
  - notes
- id: peer-214
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 214
  is: '0x45f1a95a4d3f3836523f5c83673c797f4d4d263b296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  says: the Bridge trusts a 40-byte path from chain 214
  for:
  - notes
- id: own-config-102
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f970000000000000000000000000000000000000000000000000000000000000066'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 102 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-106
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97000000000000000000000000000000000000000000000000000000000000006a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 106 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-109
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97000000000000000000000000000000000000000000000000000000000000006d'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000200000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 109 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-111
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97000000000000000000000000000000000000000000000000000000000000006f'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 111 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-112
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f970000000000000000000000000000000000000000000000000000000000000070'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 112 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-181
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f9700000000000000000000000000000000000000000000000000000000000000b5'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 181 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-184
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f9700000000000000000000000000000000000000000000000000000000000000b8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 184 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-214
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f9700000000000000000000000000000000000000000000000000000000000000d6'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 214 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: chain-paths
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: getChainPathsLength()(uint256)
  is: 26
  says: the pool lists 26 chain paths, which name the chains its Bridge may trust
  for:
  - notes
- id: short-peer
  call: '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  fn: bridgeLookup(uint16)(bytes)
  args:
  - 2
  is: '0x6694340fc020c5e6b96567843da2df01b2ce1eb6'
  says: the low chain ids 1 to 12 keep a 20-byte entry, which no 40-byte path matches
  for:
  - notes
- id: path-data
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 111
  has: bytes memory pathData = abi.encodePacked(_packet.srcAddress, _packet.dstAddress);
  says: the path handed to lzReceive is the remote and local addresses, 40 bytes
  for:
  - notes
- id: receive-version
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveVersion(address)(uint16)
  args:
  - '0x296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: 2
  says: the Bridge pins receive version 2, UltraLightNodeV2
  for:
  - notes
- id: default-version
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: defaultReceiveVersion()(uint16)
  is: 5
  says: the endpoint default is version 5, so version 2 is the Bridge's own choice
  for:
  - notes
- id: own-config-110
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97000000000000000000000000000000000000000000000000000000000000006e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: chain 110 uses the Bridge's own config with oracle 0xa59ba433 and relayer 0x902f0971
  for:
  - notes
- id: own-config-101
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f970000000000000000000000000000000000000000000000000000000000000065'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: chain 101 has no config of the Bridge's own, so it takes the library defaults
  for:
  - notes
- id: default-config-101
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xa46622220000000000000000000000000000000000000000000000000000000000000065000000000000000000000000296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc'
  says: chain 101 resolves to the default oracle 0xd56e4eab and relayer 0x902f0971
  for:
  - notes
- id: uln-owner
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: the UltraLightNodeV2 owner, who sets the chain 101 defaults
  for:
  - notes
- id: uln-owner-threshold
  call: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  fn: threshold()(uint256)
  is: 5
  says: that owner is a multisig needing 5 signatures
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: the oracle of nine chains accepts one signer's signature
  for:
  - evidence-3
  - justification
  - notes
- id: quorum-admin-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the quorum alone can make itself an admin, so no admin key is needed
  for:
  - notes
- id: quorum-d56e4eab
  call: '0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc'
  fn: quorum()(uint64)
  is: 2
  says: the chain 101 default oracle needs two signers' signatures
  for:
  - notes
- id: ecdsa-d56e4eab
  source: '0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc'
  file: contracts/uln/MultiSig.sol
  line: 65
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: the chain 101 default oracle recovers its signers with ECDSA
  for:
  - notes
- id: relayer-proxy
  storage: '0x902f09715b6303d4173037652fa7377e5b98089e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b830a5afcbebb936c30c607a18bbba9f5b0a592f'
  says: the relayer is a proxy to RelayerV2 0xb830a5af
  for:
  - notes
- id: relayer-approved
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  lines:
  - 97
  - 102
  has: 'require(isApproved(msg.sender), "Relayer: not approved");'
  says: only the relayer's owner or an approved address may pass this guard
  for:
  - evidence-3
  - notes
- id: relayer-validate
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  line: 336
  has: external payable onlyApproved nonReentrant
  says: validateTransactionProofV2, which submits the proof, has that guard
  for:
  - notes
- id: relayer-owner
  call: '0x902f09715b6303d4173037652fa7377e5b98089e'
  fn: owner()(address)
  is: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  says: the relayer's owner
  for:
  - evidence-3
  - justification
  - notes
- id: relayer-owner-key
  code: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  is: empty
  says: the relayer's owner has no code, a single ECDSA key
  for:
  - evidence-3
  - justification
  - notes
- id: bridge-owner-threshold
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the Bridge owner is a multisig needing 5 signatures
  for:
  - justification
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
- id: router-owner
  call: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  fn: owner()(address)
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the Router has the same owner
  for:
  - notes
- id: no-block-110
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 110
  - '0x352d8275aae3e0c2404d9f68f6cee084b5beb3dd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: false
  says: 'guard: no stored payload blocks the chain 110 path'
  for:
  - notes
- id: nonce-110
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getInboundNonce(uint16,bytes)(uint64)
  args:
  - 110
  - '0x352d8275aae3e0c2404d9f68f6cee084b5beb3dd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: 229722
  says: the Bridge has received 229,722 messages from chain 110
  for:
  - what
  - notes
- id: nonce-110-before
  at: 26286880
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getInboundNonce(uint16,bytes)(uint64)
  args:
  - 110
  - '0x352d8275aae3e0c2404d9f68f6cee084b5beb3dd296f55f8fb28e498b858d0bcda06d955b2cb3f97'
  is: 229688
  says: 34 fewer at the pool's last payout, so the path still delivered after it
  for:
  - what
  - notes
- id: last-payout
  logs: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  topic: '0xfb2b592367452f1c437675bed47f5e1e6c25188c17d7ba01a12eb030bc41ccef'
  from: 26286880
  to: 26286880
  min: 1
  says: the pool paid a SwapRemote in block 26,286,880
  for:
  - notes
- id: swap-stop-local
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/Pool.sol
  line: 172
  has: 'require(!stopSwap, "Stargate: swap func stopped");'
  says: 'guard: stopSwap sits in the local swap, not in swapRemote'
  for:
  - notes
- id: liquidity
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: totalLiquidity()(uint256)
  is: 244297834433
  says: 244,298 USDC of the balance is liquidity providers' deposits
  for:
  - whose
- id: fee-balance
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: protocolFeeBalance()(uint256)
  is: 3524172
  says: 3.52 USDC is protocol fees, which only the fee owner withdraws
  for:
  - whose
- id: fee-owner
  source: '0x8731d54e9d02c286767d56ac03e8037c07e01e98'
  file: contracts/Router.sol
  line: 519
  has: 'require(protocolFeeOwner == msg.sender, "Stargate: only protocolFeeOwner");'
  says: protocol fees go to the operator's fee owner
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim checks out: Bridge.sol:64-91 to Router.sol:403 to Pool.sol:315-329 pays a message's amount; chain 110 config is a quorum-1 DVN plus a one-key relayer; no pause; live by nonce delta"
  claims: "9b1be6f447bc368c4524d3cde2d074f015ecf6e48e93bdb9bd7fc298fab5ffc8"
related:
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This Stargate pool holds 244,398 USDC and pays the amount a swap message names, via the Bridge and Router. No pause sits on that path, so it is live. From nine chains a message needs only one oracle signer key and one relayer key, both ECDSA keys a quantum computer could forge.

## Evidence

- The [pool](https://etherscan.io/address/0xdf0770df86a8034b3efef0a1bb3c889b8332ff56#readContract) holds 244,398 USDC, and only Stargate's Router can call it.
- [Bridge.lzReceive](https://etherscan.io/address/0x296f55f8fb28e498b858d0bcda06d955b2cb3f97#code) passes a swap message to the Router, which has the pool pay the amount the message names.
- [UltraLightNodeV2](https://etherscan.io/address/0x4d73adb72bc3dd368966edd0f0b2148401a178e2#readContract) `getAppConfig` names an oracle that takes one signature and a relayer owned by one key.

## Reviewer notes

### Mechanism

Bridge 0x296f55f8.lzReceive (only the endpoint, only the peer path) calls Router 0x8731d54e.swapRemote (only the Bridge), which calls Pool.swapRemote (only the Router); the pool subtracts the message's own lkbRemove and pays amount + eqReward from its balance. stopSwap guards only local swaps; there is no pause, cap or rate limit. The Bridge pins receive version 2 (UltraLightNodeV2). A packet lands when the app's relayer 0x902f0971 (msg.sender) proves it against a block hash its oracle posted. Relayer 0x902f0971 is a proxy to RelayerV2; validateTransactionProofV2 is onlyApproved, and its owner 0x9f403140 has no code: one key suffices. Trusted chains with a 40-byte peer: 102, 106, 109, 110, 111, 112, 181, 184, 214 use the Bridge's own config, oracle DVN 0xa59ba433 (quorum 1; quorumChangeAdmin needs no admin key). Fewest keys 2: one oracle signer and the relayer owner. Chain 101 (Ethereum itself) takes the defaults set by the UltraLightNodeV2 owner, a 5-signature multisig 0xbe010a7e: oracle 0xd56e4eab (quorum 2, ECDSA) and the same relayer: 3 keys. Chain ids 1 to 12 keep 20-byte entries that no 40-byte path matches. Nothing blocks the chain 110 path, and it delivered 34 messages after the pool's last payout: live. The Bridge owner 0xbe634b03, also the Router's, is a OneSig (not a Safe) needing 5 of its 7 signers, which it checks by ECDSA and which have no code; it can move the Bridge to another library or oracle (setConfig, setReceiveVersion): an owner route of 5 keys, more than 2. The pool cannot be upgraded. The fix needs post-quantum verifiers that other operators must ship first: several parties, MEDIUM; the owner route changes the attack, not the fix.

### Checks

- eth_getCode at block 26,590,000: 17,626 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL, no upgrade selector; owner() and admin(): no answer
- Sourcify/Blockscout/Routescan: verified, name Pool
- value at block 26,590,000: 0.00 ETH + 244,397.73 USDC = $244,371; totalLiquidity 244,297.83, protocolFeeBalance 3.52, mintFeeBalance 0
- Chains from the pool's 26 chainPaths, bridgeLookup and getAppConfig and appConfig read for each; hasStoredPayload false for every trusted chain
- Code hashes of the pool, Bridge, Router, UltraLightNodeV2, relayer proxy and implementation and both oracles match Etherscan's
- SwapRemote logs in 10,000-block windows: the last before the block is in block 26,286,880

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: checked by a second reader for #2427: all ten trusted chains read, relayer owner read, cheapest path is 2 keys; MEDIUM kept (step 2: the fix waits for post-quantum verifiers from other operators).
- 2026-12-14: owner route added for #2427: the Bridge owner is a OneSig, 5 of 7 signers with no code; fewest keys stay 2 (owner route 5); MEDIUM kept (step 2: same fix).
