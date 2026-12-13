---
id: pool-38ea4522-oracle-relayer-release
format: 2
title: Stargate USDT pool pays out on forgeable LayerZero v1 messages
status: candidate
severity: MEDIUM
justification: A forged oracle hash lets a relayer deliver a payout; the owner can switch verifiers once post-quantum ones exist.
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
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Stargate pool holds 302,663 USDT and pays the amount a swap message from chain 110 names, via the Bridge and Router. Delivery needs its oracle's block hash, checked by ECDSA signer keys a quantum computer could forge, and its relayer's proof.

## Evidence

- The [pool](https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#readContract) holds 302,663 USDT, and only Stargate's Router can call it.
- [Bridge.lzReceive](https://etherscan.io/address/0x296f55f8fb28e498b858d0bcda06d955b2cb3f97#code) passes a swap message to the Router, which has the pool pay the amount the message names.

## Reviewer notes

### Mechanism

Bridge 0x296f55f8.lzReceive (only the endpoint, peer 110) decodes a swap and calls Router 0x8731d54e.swapRemote (only the Bridge), which calls Pool.swapRemote (only the Router); the pool lowers lkb by the message's lkbRemove and pays amount + eqReward from its balance. A message is delivered when UltraLightNodeV2 0x4d73adb7 accepts it, once the app's relayer 0x902f0971 (checked as msg.sender) proves the packet against a block hash posted by the app's oracle 0xa59ba433 with at least 20 confirmations. The Bridge owner 0xbe634b03 can move the Bridge to another library or oracle (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM. A message's credits, lkbRemove and amount are all its own fields, so the pool pays what the message names up to its balance; stopSwap guards only local swaps.

### Checks

- eth_getCode at block 26,590,000: 17,626 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout/Routescan for 0x38ea452219524bb87e18de1c24d3bb59510bd783: verified, name Pool
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $302,479
- Config read for chain 110 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.

### Questions

- What signs for relayer 0x902f0971, and who can call it: it has no card, so this entry does not claim a forged relayer.
