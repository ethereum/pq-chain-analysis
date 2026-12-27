---
id: tokenmessaging-6d6620ef-dvn-escrow
format: 2
title: 'Stargate token messaging releases pool tokens on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the pools'' tokens; the owner can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d6620efa72948c5f68a3c8646d58c00d3f4a980"
  name: "TokenMessaging"
  project: stargate
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x6d6620efa72948c5f68a3c8646d58c00d3f4a980
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbe634b030feaab661300667eaf82510a3a025413"
value:
  usd: 49532752
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: stargate-usdc
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [1]
  is: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  says: the messaging contract routes asset 1 to the USDC pool
  for:
  - what
  - evidence-2
- id: stargate-usdt
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [2]
  is: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  says: asset 2 is the USDT pool
  for:
  - evidence-2
  - notes
- id: stargate-native
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [13]
  is: '0x77b2043768d28e9c9ab44e1abfc95944bce57931'
  says: asset 13 is the native ETH pool
  for:
  - evidence-2
  - notes
- id: stargate-meth
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [22]
  is: '0x268ca24daeff1fac2ed883c598200ccbb79e931d'
  says: asset 22 is the mETH pool
  for:
  - evidence-2
  - notes
- id: stargate-eurc
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [23]
  is: '0x783129e4d7ba0af0c896c239e57c06df379aae8c'
  says: asset 23 is the EURC pool
  for:
  - evidence-2
  - notes
- id: max-asset
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: maxAssetId()(uint16)
  is: 23
  says: 23 is the highest wired asset id, so these five pools are all of them
  for:
  - evidence-2
  - notes
- id: receive-path
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/TokenMessaging.sol
  line: 266
  has: 'ITokenMessagingHandler(stargate).receiveTokenBus(_origin, _guid, seatNumber, receiver, passenger.amountSD);'
  says: a delivered message hands each passenger to the pool its asset id maps to
  for:
  - what
  - evidence-2
  - notes
- id: pool-guard
  source: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  file: src/StargateBase.sol
  line: 327
  has: onlyCaller(tokenMessaging)
  says: the pool pays out only to calls from the messaging contract
  for:
  - what
  - notes
- id: wired-usdc
  call: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is: ['0x52B35406CB2FB5e0038EdEcFc129A152a1f74087', '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5', '0x1041D127b2d4BC700F0F563883bC689502606918', '0x6d6620eFa72948C5f68A3C8646d58C00d3f4A980', '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173', '0x0000000000000000000000000000000000000000']
  says: the USDC pool's tokenMessaging is this contract
  for:
  - what
  - evidence-2
  - notes
- id: wired-usdt
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is: ['0xe171AFcd1E0394b3312e68ca823D5BC87F3Db311', '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5', '0x1041D127b2d4BC700F0F563883bC689502606918', '0x6d6620eFa72948C5f68A3C8646d58C00d3f4A980', '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173', '0x0000000000000000000000000000000000000000']
  says: the USDT pool's tokenMessaging is this contract
  for:
  - notes
- id: wired-eth
  call: '0x77b2043768d28e9c9ab44e1abfc95944bce57931'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is: ['0x3E368B6C95c6fEfB7A16dCc0D756389F3c658a06', '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5', '0x1041D127b2d4BC700F0F563883bC689502606918', '0x6d6620eFa72948C5f68A3C8646d58C00d3f4A980', '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173', '0x0000000000000000000000000000000000000000']
  says: the native pool's tokenMessaging is this contract
  for:
  - notes
- id: wired-meth
  call: '0x268ca24daeff1fac2ed883c598200ccbb79e931d'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is: ['0x6D5521F46b2cba9443feFC09cBaC3B15AE0F73eB', '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5', '0x1041D127b2d4BC700F0F563883bC689502606918', '0x6d6620eFa72948C5f68A3C8646d58C00d3f4A980', '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173', '0x0000000000000000000000000000000000000000']
  says: the mETH pool's tokenMessaging is this contract
  for:
  - notes
- id: wired-eurc
  call: '0x783129e4d7ba0af0c896c239e57c06df379aae8c'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is: ['0x0F3273eA5d8B182CD87C8630Dc436a6133b9bE39', '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5', '0x1041D127b2d4BC700F0F563883bC689502606918', '0x6d6620eFa72948C5f68A3C8646d58C00d3f4A980', '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173', '0x0000000000000000000000000000000000000000']
  says: the EURC pool's tokenMessaging is this contract
  for:
  - notes
- id: poolbal-usdc
  call: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  fn: poolBalance()(uint256)
  is: 37866915416095
  says: the USDC pool tracks a balance of 37,866,915.4 USDC, which caps what it can pay out
  for:
  - what
  - evidence-2
  - notes
- id: poolbal-usdt
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: poolBalance()(uint256)
  is: 2039875901599
  says: the USDT pool tracks a balance of 2,039,875.9 USDT, which caps what it can pay out
  for:
  - what
  - evidence-2
  - notes
- id: poolbal-eth
  call: '0x77b2043768d28e9c9ab44e1abfc95944bce57931'
  fn: poolBalance()(uint256)
  is: 3139772452000000000000
  says: the native pool tracks a balance of 3,139.77 ETH, which caps what it can pay out
  for:
  - what
  - evidence-2
  - notes
- id: pool-outflow
  source: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  file: src/StargatePool.sol
  line: 270
  has: 'success = Transfer.transferToken(token, _to, _amountLD);'
  says: the pool's payout is a plain token transfer to the receiver
  for:
  - what
  - evidence-2
  - notes
- id: pool-cap
  source: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  file: src/StargatePool.sol
  line: 252
  has: poolBalanceSD -= _amountSD;
  says: each payout lowers the pool's tracked balance, which reverts when the payout exceeds it
  for:
  - what
  - evidence-2
  - notes
- id: usdc-token
  call: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the asset-1 pool holds USDC
  for:
  - what
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xc026395860db2d07ee33e05fe50ed7bd583189c7']
  is: 38185533537150
  says: the USDC pool holds 38,185,533.5 USDC
  for:
  - evidence-2
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x933597a323eb81cae705c5bc29985172fd5a3973']
  is: 2370761094297
  says: the USDT pool holds 2,370,761.09 USDT
  for:
  - evidence-2
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x77b2043768d28e9c9ab44e1abfc95944bce57931']
  is: 3215554505000000000000
  says: the native pool holds 3,215.55 ETH
  for:
  - evidence-2
  - whose
- id: meth-balance
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: balanceOf(address)(uint256)
  args: ['0x268ca24daeff1fac2ed883c598200ccbb79e931d']
  is: 3403757000000000000
  says: the mETH pool holds 3.40376 mETH
  for:
  - evidence-2
  - whose
- id: eurc-balance
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args: ['0x783129e4d7ba0af0c896c239e57c06df379aae8c']
  is: 4086389178657
  says: the EURC pool holds 4,086,389.18 EURC, which the value counts
  for:
  - evidence-2
  - notes
- id: config-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a9800000000000000000000000000000000000000000000000000000000000007596'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the app's raw eid 30102 config requires 3 DVNs, 0x589dedbd, 0xa59ba433 and 0xf9d2c091
  for:
  - what
  - evidence-1
  - justification
- id: config-30110
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the eid 30110 pathway requires the same 3 DVNs
  for:
  - what
  - evidence-1
- id: config-30111
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the eid 30111 pathway requires the same 3 DVNs
  for:
  - what
  - evidence-1
- id: config-30184
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a98000000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the eid 30184 pathway requires the same 3 DVNs
  for:
  - what
  - evidence-1
- id: config-30362
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000769a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000040000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000e2e558c85e00b4d7529433c1cc78ab678cf62538000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c'
  says: the eid 30362 pathway requires 0x589dedbd and 2 of 4 optional DVNs, among them 0xa59ba433 and 0xf9d2c091
  for:
  - notes
- id: default-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f93800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the layer default for the eid 30102 pathway requires 4 DVNs, so the 3-of-3 set is the app's choice
  for:
  - justification
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x6d6620efa72948c5f68a3c8646d58c00d3f4a980', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for the eid 30102 pathway
  for:
  - evidence-1
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the first configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the second configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-f9d2c091
  source: '0xf9d2c0915cac4c75b7ae359089333c8ac258e12c'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the third configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x6d6620efa72948c5f68a3c8646d58c00d3f4a980']
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the endpoint delegate that can change the config
  for:
  - justification
  - action
  - evidence-3
- id: onesig-recover
  source: '0xbe634b030feaab661300667eaf82510a3a025413'
  file: contracts/MultiSig.sol
  line: 180
  has: 'address currentSigner = ECDSA.recover(_digest, signature);'
  says: the owner multisig recovers its signers with ECDSA
  for:
  - justification
  - notes
  - evidence-3
- id: onesig-threshold
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the owner multisig needs 5 signers to act
  for:
  - justification
  - notes
- id: pause-usdc
  call: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  fn: status()(uint8)
  is: 1
  says: the USDC pool is not paused
  for:
  - what
  - notes
- id: pause-usdt
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: status()(uint8)
  is: 1
  says: the USDT pool is not paused
  for:
  - notes
- id: pause-eth
  call: '0x77b2043768d28e9c9ab44e1abfc95944bce57931'
  fn: status()(uint8)
  is: 1
  says: the native pool is not paused
  for:
  - notes
- id: pause-meth
  call: '0x268ca24daeff1fac2ed883c598200ccbb79e931d'
  fn: status()(uint8)
  is: 1
  says: the mETH pool is not paused
  for:
  - notes
- id: pause-eurc
  call: '0x783129e4d7ba0af0c896c239e57c06df379aae8c'
  fn: status()(uint8)
  is: 1
  says: the EURC pool is not paused
  for:
  - notes
- id: project
  ref: 'https://github.com/stargate-protocol/stargate-v2/blob/e435c0113893430051af4bda39dfee8be4f03b3a/packages/stg-evm-v2/src/messaging/TokenMessaging.sol'
  says: the contract is Stargate's TokenMessaging
  for:
  - project
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pools' getAddressConfig() 4th field (tokenMessaging, StargateBase.sol:113) equals 0x6d6620ef in all five wired-* checks; 3 ECDSA DVNs required, pools unpaused (pause-usdc..pause-eurc, status 1)."
  claims: "92d84978d93675e72c39d3b7738e5162d5350e53e167c262ebb81682730bfea7"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pools' tokenMessaging is this contract (wired-*), unpaused (pause-*), capped by poolBalance; 3 ECDSA DVNs required on 30102 (config-30102), default 4; delegate multisig ECDSA, threshold 5."
  claims: "dfeddf73b31a1aead5344ab976ee7e7df645333333cba54684b16b466fe4e6a0"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenMessaging routes five pools whose payouts need its verified messages; eid 30102 needs 3 ECDSA DVNs; value $49,532,752 and EURC pool $4,435,824 recomputed at block 26590000; 37.9M tracked USDC matches poolbal-usdc."
  claims: "e5075dbfc47fe1c11f3de6cfc12629405457cf8a20d61f10ec3e5ce7914ea6dd"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This LayerZero messaging contract routes verified messages to the open Stargate pools, which pay tokens to the receiver the message names, up to the balance each pool tracks. Its pathways require three DVNs of its own choosing, all keyed to ECDSA; forged keys release the pools' tokens.

## Evidence

- Its [eid 30102 pathway](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs of its own; the layer default for the same pathway requires 4.
- A message it verifies makes the [USDC pool](https://etherscan.io/address/0xc026395860db2d07ee33e05fe50ed7bd583189c7#readContract) transfer tokens, up to the 37.9 million USDC the pool tracks.
- Its owner and endpoint [delegate](https://sourcify.dev/#/lookup/0xbe634b030feaab661300667eaf82510a3a025413) is a multisig whose signers recover with ECDSA.

## Reviewer notes

### Mechanism

TokenMessaging is Stargate V2's LayerZero messaging OApp on Ethereum: it delivers the pools' inbound messages. The endpoint calls `_lzReceive` once the receive library commits a packet; `_lzReceiveBus` and `_lzReceiveTaxi` decode each passenger and call `stargateImpls[assetId].receiveTokenBus/receiveTokenTaxi` (receive-path). The pool pays only its own `tokenMessaging` (pool-guard), which each pool's `getAddressConfig` gives as this contract (wired-usdc to wired-eurc), and transfers the token (pool-outflow); each payout lowers `poolBalanceSD` and reverts past it (pool-cap), so a forged message releases at most the tracked balance (poolbal-usdc, poolbal-usdt, poolbal-eth), below the tokens held (usdc-balance, usdt-balance, eth-balance). Five pools are wired, asset ids 1, 2, 13, 22 and 23 (stargate-usdc to stargate-eurc, max-asset). `value.usd` is the tool's sum of the pools' holdings; what a forged message releases is lower, by the tracked-balance gap. The money is LP liquidity and in-flight user funds. All five pools read not-paused at the block (pause-usdc, pause-usdt, pause-eth, pause-meth, pause-eurc).

For eid 30102 the app's raw config requires 3 DVNs, 0x589dedbd, 0xa59ba433 and 0xf9d2c091 (config-30102), while the default requires 4 (default-30102): the choice is the app's. The same set is required for eids 30110, 30111 and 30184 (config-30110, config-30111, config-30184), and eid 30362 requires 0x589dedbd plus 2 of 4 optional DVNs (config-30362). Forging the DVNs' signer keys (their own cards cover the DVNs) verifies packets the endpoint commits, and the pools pay them out.

The owner and the endpoint delegate (delegate) is the OneSig multisig 0xbe634b03, whose signers recover with ECDSA (onesig-recover) at threshold 5 (onesig-threshold). The fix, moving the receive config to DVNs that verify post-quantum signatures, needs the DVN operators to ship them and the multisig to switch: several parties, MEDIUM.

### Checks

- config-30102, config-30110, config-30111, config-30184, config-30362 and default-30102 are raw `getAppUlnConfig` reads at the block.
- stargate-* and max-asset bound the pool enumeration; poolbal-*, wired-* and pause-* are read directly at the block.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judgment written for issue #1891; proposed MEDIUM.
- 2026-12-11: code_url points at Sourcify; the scaffold's Etherscan link was not confirmed to show source.
- 2026-12-12: #1973: speaks by eid only (no chain-name check); payout cap is poolBalanceSD, not token balance; activity emptied (no study); unchecked counts/claims dropped; added config checks for 30184/30362. Reviewer rejections: removed remaining chain names; added pause-* (all open) and wired-* (each pool's tokenMessaging is this contract) checks.
- 2026-12-12: #1973: confirmed after an independent reviewer pass (second reader; not the finder).
- 2026-12-26: value adds the EURC pool, $4,435,824 (#5500).
