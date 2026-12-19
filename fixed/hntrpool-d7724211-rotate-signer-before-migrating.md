---
id: hntrpool-d7724211-rotate-signer-before-migrating
format: 2
title: 'HNTRPool: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signature path is dormant: every pool is closed. The owner can open a new one; it can replace the signer first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  name: HNTRPool
  code: verified
  code_url: https://etherscan.io/address/0xd7724211be65d8d3155c4e212a778203b1c20162#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47217198cee6847eb30f53e1a65d9c2b58e6d8cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 92
impact: liveness
action: Before a signer's account moves to real code, use authorizeSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  file: src/HNTRPool.sol
  line: 557
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: _verifyDepositAuth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  file: src/HNTRPool.sol
  line: 558
  has: require(isAuthorizedSigner[signer], "Invalid signature");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  file: src/HNTRPool.sol
  line: 420
  has: function authorizeSigner
  says: authorizeSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logs-01
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26391945
  to: 26393944
  count: 1
  says: PoolCreated count in blocks 26391945-26393944 (1 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-02
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26393945
  to: 26395944
  count: 0
  says: PoolCreated count in blocks 26393945-26395944 (2 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-03
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26395945
  to: 26397944
  count: 0
  says: PoolCreated count in blocks 26395945-26397944 (3 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-04
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26397945
  to: 26399944
  count: 0
  says: PoolCreated count in blocks 26397945-26399944 (4 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-05
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26399945
  to: 26401944
  count: 23
  says: PoolCreated count in blocks 26399945-26401944 (5 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-06
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26401945
  to: 26403944
  count: 0
  says: PoolCreated count in blocks 26401945-26403944 (6 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-07
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26403945
  to: 26405944
  count: 0
  says: PoolCreated count in blocks 26403945-26405944 (7 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-08
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26405945
  to: 26407944
  count: 1
  says: PoolCreated count in blocks 26405945-26407944 (8 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-09
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26407945
  to: 26409944
  count: 0
  says: PoolCreated count in blocks 26407945-26409944 (9 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-10
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26409945
  to: 26411944
  count: 0
  says: PoolCreated count in blocks 26409945-26411944 (10 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-11
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26411945
  to: 26413944
  count: 0
  says: PoolCreated count in blocks 26411945-26413944 (11 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-12
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26413945
  to: 26415944
  count: 0
  says: PoolCreated count in blocks 26413945-26415944 (12 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-13
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26415945
  to: 26417944
  count: 0
  says: PoolCreated count in blocks 26415945-26417944 (13 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-14
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26417945
  to: 26419944
  count: 0
  says: PoolCreated count in blocks 26417945-26419944 (14 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-15
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26419945
  to: 26421944
  count: 0
  says: PoolCreated count in blocks 26419945-26421944 (15 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-16
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26421945
  to: 26423944
  count: 0
  says: PoolCreated count in blocks 26421945-26423944 (16 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-17
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26423945
  to: 26425944
  count: 0
  says: PoolCreated count in blocks 26423945-26425944 (17 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-18
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26425945
  to: 26427944
  count: 0
  says: PoolCreated count in blocks 26425945-26427944 (18 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-19
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26427945
  to: 26429944
  count: 0
  says: PoolCreated count in blocks 26427945-26429944 (19 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-20
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26429945
  to: 26431944
  count: 0
  says: PoolCreated count in blocks 26429945-26431944 (20 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-21
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26431945
  to: 26433944
  count: 0
  says: PoolCreated count in blocks 26431945-26433944 (21 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-22
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26433945
  to: 26435944
  count: 0
  says: PoolCreated count in blocks 26433945-26435944 (22 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-23
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26435945
  to: 26437944
  count: 0
  says: PoolCreated count in blocks 26435945-26437944 (23 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: logs-24
  logs: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  topic: '0x78f8ca23f0d18c2dbd3a2074b66aaab038376021441f27eaf921a9d04d7198d6'
  from: 26437945
  to: 26438999
  count: 0
  says: PoolCreated count in blocks 26437945-26438999 (24 of 24 windows covering the contract's whole life)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-01-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x51b95a0f6f9ab11eaa534a1d7dcfb387c505ce160c01417342d79203fc3f0cd9'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794422279
  - 1794422483
  - 1794422531
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 18226
  - 789999000000000000
  says: pool 1 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-02-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x0adc169e4f6484f7012f6f311c0bae623610955e32d6b12ac332c929ded695ed'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794504779
  - 1794504911
  - 1794504959
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 17516
  - 814869000000000000
  says: pool 2 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-03-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xdd154029591c41eaa157ec343bbb9abaeba9e2dc4722ac9d7a24eac4e804fa6a'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794504803
  - 1794504911
  - 1794504971
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 12224
  - 814879000000000000
  says: pool 3 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-04-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x7e820b5c96c4ff3b8e63459ea3f1f104d2d5547ddc11fca20879ce40109c11c4'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794504815
  - 1794504911
  - 1794504983
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 8936
  - 814879000000000000
  says: pool 4 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-05-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x82e15092b59a9a0789e7bf9c91dd73ddab6b2d3627c4bd96c4a3ba6554a7bc83'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794505427
  - 1794505643
  - 1794505691
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 11960
  - 820000000000000000
  says: pool 5 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-06-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x9b375153902ddc95a810e19ac818062a1045cfa7e2102bccae32735082ab3aa8'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794505439
  - 1794505763
  - 1794505823
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 2566
  - 828900000000000000
  says: pool 6 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-07-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xc250d72209330e6cdb36136361b05d8be1147c1eda14f4e2ef0ab458da5b89a8'
  is:
  - 1
  - 5
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794505451
  - 1794505955
  - 0
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 5048
  - 829900000000000000
  says: pool 7 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-08-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x86ae23d388b8e474fb9df75b74a60052fe651d5e2fb74ffc7bc3edf604087939'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794505463
  - 1794506579
  - 1794506639
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 4020
  - 835000000000000000
  says: pool 8 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-09-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x4b279e136a1173e1f719ba340fa3540cb3e457c8d8e35db9f5b9c0dda3bc4106'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794506783
  - 1794506831
  - 1794506879
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 20358
  - 840000000000000000
  says: pool 9 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-10-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xc6945c0825528b7239cb69782edb32bba9f2677b55fd0265e1a638028a28460d'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794506963
  - 1794507611
  - 1794507671
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 17306
  - 849800000000000000
  says: pool 10 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-11-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xd23876c2cb634ee819ebd6673e43bdf691efcf9f26e76f75f4e175584fd4f62d'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794507431
  - 1794507455
  - 1794507503
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 22990
  - 829900000000000000
  says: pool 11 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-12-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x399dbc5f97fc3706476b802bcdc79502f52ce48e412b46031344196256b2eb01'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794507779
  - 1794507827
  - 1794507887
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 14524
  - 837000000000000000
  says: pool 12 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-13-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xd817db58a8c13c8756a95230285af0aae5f68a74e12fbd1917c8b0673a6ff170'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794507803
  - 1794507827
  - 1794507911
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 1597
  - 839000000000000000
  says: pool 13 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-14-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xb81ac7a0a6885a9f56bb4b60823e7d85626e04e0a018a237c2e5494ff4afd1b8'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794508043
  - 1794508079
  - 1794508163
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 9759
  - 850000000000000000
  says: pool 14 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-15-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xa665b078167c2e3a204e3154c89c3c946e27998f3212b99309716a10c51e18f5'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794508055
  - 1794508079
  - 1794508175
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 13410
  - 853000000000000000
  says: pool 15 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-16-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x9c4d75bb93d6a717d12100eabbd0e7aa0c04584e4811c8dabe0660e1f88969cf'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794508331
  - 1794508367
  - 1794508415
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 12828
  - 860000000000000000
  says: pool 16 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-17-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x6f89e28eeb5f59de227769a3964d80be0709bd05fd6c1b9ab4a15fd7fedd25b2'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794508343
  - 1794508367
  - 1794508427
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 18226
  - 869000000000000000
  says: pool 17 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-18-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xc348e21ae68bd8b97bef80f4a7023e4e9b6b4652dc6f1df45023cae8ddd7ace4'
  is:
  - 1
  - 5
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794509111
  - 1794509183
  - 0
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 5136
  - 870000000000000000
  says: pool 18 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-19-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x7a3d66ba02d215efe0592d1477cde1e726baf617fc4bec45d2f1c0509fe64021'
  is:
  - 1
  - 4
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794509147
  - 1794509183
  - 1794509243
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 4684
  - 878700000000000000
  says: pool 19 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-20-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x46c64e209da39d9231d5c2238071a63ffe28b1c4e388c7d3be3fcce7e14e741c'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794509159
  - 1794509183
  - 1794509255
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 3712
  - 880000000000000000
  says: pool 20 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-21-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x8f19dd5ec313b0d63a3e3cafa1bc16e0dcf3049cfadd5a49669d65d2d7da9cc9'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794509627
  - 1794509675
  - 1794509723
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 25260
  - 888800000000000000
  says: pool 21 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-22-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0x0cf74deb4f1bb3fc147bd8d4c2238d7c918ea6966b3af6693106d9325c63a9f6'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794509939
  - 1794509975
  - 1794510035
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 5048
  - 896300000000000000
  says: pool 22 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-23-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xcb982d62b0ac898c7fb8976f880ce2de056d95686f6f93678059108ee389f95a'
  is:
  - 1
  - 5
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 0
  - 1794510887
  - 0
  - 0
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 8936
  - 896400000000000000
  says: pool 23 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-24-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xb46fe3b737304c5bd021be6b1e7fa1af1ffb9a461e39c494fda2c0c4b6352717'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794511079
  - 1794511103
  - 1794511151
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 8936
  - 896400000000000000
  says: pool 24 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pool-25-status
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: getPool(bytes32)(uint8,uint8,bytes32,uint32,uint64,uint64,uint64,address,uint256,uint256)
  args:
  - '0xb48e8d2d99dabc92ff5bed35bb9b2cecafe9a6f9de76766c587384b645421fc8'
  is:
  - 1
  - 3
  - '0x66c99565db272cdbb3dba9569e931632d0986d54bb4483a7a62573eaaabe383d'
  - 1
  - 1794593579
  - 1794655451
  - 1794655511
  - '0x60E4d786628Fea6478F785A6d7e704777c86a7c6'
  - 12886
  - 897000000000000000
  says: pool 25 of 25 is not OPEN or FUNDED
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: operator
  call: '0xd7724211be65d8d3155c4e212a778203b1c20162'
  fn: owner()(address)
  is: '0x47217198cee6847eb30f53e1a65d9c2b58e6d8cb'
  says: The owner may call createPool to reopen the strategy
  for:
  - what
  - action
  - evidence-3
  - notes
- id: operator-code
  code: '0x47217198cee6847eb30f53e1a65d9c2b58e6d8cb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner is an EOA with an EIP-7702 delegation; it still signs its own transactions
  for:
  - evidence-3
  - notes
- id: operator-nonce
  nonce: '0x47217198cee6847eb30f53e1a65d9c2b58e6d8cb'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 25 pools by PoolCreated logs have status 3/4/5 (PoolStatus enum, not OPEN); deposit needs OPEN (HNTRPool.sol:170); owner createPool/authorizeSigner"
  claims: "5d51d2f26e8f8708dc62928e7a37a672952db65d990bda8d96321ace34e46a53"
related: []
---

## What happens

HNTRPool's signed deposit is dormant: none of the 25 pools created is OPEN or FUNDED, so deposit's status check fails. The owner can open a pool with createPool; deposits then need a listed signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [deposit](https://etherscan.io/address/0xd7724211be65d8d3155c4e212a778203b1c20162#code) needs an existing pool whose status is OPEN, then checks an ECDSA signature against the signer list.
- [createPool and authorizeSigner](https://etherscan.io/address/0xd7724211be65d8d3155c4e212a778203b1c20162#code) open a new pool and change who may sign; the owner can call both.
- All 25 pools ever created (the complete set, by its logs) are CLOSED, CANCELLED or PURCHASED; the owner is [0x4721…d8cb](https://etherscan.io/address/0x47217198cee6847eb30f53e1a65d9c2b58e6d8cb), a transacting EOA.

## Reviewer notes

### Mechanism

_verifyDepositAuth (src/HNTRPool.sol, line 544) recovers a signer on line 557 and tests it on line 558 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. authorizeSigner (src/HNTRPool.sol, line 420) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: all 25 pools the contract ever created (confirmed complete by its PoolCreated logs) hold status CLOSED(4), CANCELLED(5) or PURCHASED(3), never OPEN(1) or FUNDED(2), so deposit's "Pool not open" check fails for every one. The owner, a transacting EOA (nonce recorded, with an EIP-7702 delegation that does not stop it sending its own transactions), can call createPool to open a new pool for the same strategy, since activeNormalPool no longer names an active one; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states all 25 pools are closed and the owner's createPool that reopens the strategy; migration notice and rating stand.
