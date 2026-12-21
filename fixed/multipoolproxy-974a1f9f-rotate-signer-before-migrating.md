---
id: multipoolproxy-974a1f9f-rotate-signer-before-migrating
format: 2
title: CEDEX pool deposits and withdrawals stop if the server signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works today; if the server key's account takes real code, deposits and withdrawals revert until the
  admin replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  name: MultiPoolProxy
  project: cedex
  code: verified
  code_url: https://etherscan.io/address/0xfab141e07227fccf631888a38935a46725617ec7#code
  proxy_of: '0xfab141e07227fccf631888a38935a46725617ec7'
  copies: 2
  family: 34e5e0d9e7bdc2f51d9a35f667a5c712
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Replace the server signer with setSigner before moving that account to real code.
evidence_level: executed
checks:
- id: sig-check
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 180
  - 190
  has: require(_recoverSigner(structHash, signature) == $.signer, InvalidSignature());
  says: the recovered address must equal the stored signer, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/utils/EIP712Upgradeable.sol
  lines:
  - 145
  - 147
  has: return ECDSA.recoverCalldata(MessageHashUtils.toTypedDataHash(_domainSeparatorV4(), structHash), signature);
  says: the signature is recovered from the EIP-712 digest with ECDSA
  for:
  - evidence-1
- id: ecrecover
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile; a zero result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xfab141e07227fccf631888a38935a46725617ec7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so a key with real code is not asked another way
  for:
  - notes
- id: deposit-sig
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 448
  - 456
  has: withValidSignature(address(_getStorage().pools[poolId].token), poolId, 0, msg.sender, DepositActionType.Deposit,
    amount, signature, deadline)
  says: deposit checks the stored key's signature before taking funds
  for:
  - what
- id: request-sig
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 459
  - 467
  has: withValidSignature(address(_getStorage().pools[poolId].token), poolId, depositId, msg.sender, DepositActionType.WithdrawRequest,
    amount, signature, deadline)
  says: a withdrawal request also checks the stored key's signature
  for:
  - notes
- id: withdraw-sig
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 491
  - 498
  has: withValidSignature(address(_getStorage().pools[poolId].token), poolId, depositId, depositor, DepositActionType.Withdraw,
    0, signature, deadline)
  says: withdrawing a deposit checks the stored key's signature before paying the depositor
  for:
  - what
  - whose
- id: set-signer
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  line: 208
  has: function setSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the admin role can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-role
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa03c921397b71c7e34957a988a944487936954ca'
  is: true
  says: 0xa03c9213 holds the admin role at the block, so setSigner is callable
  for:
  - action
  - evidence-1
  - justification
- id: signer-key
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: signer()(address)
  is: '0x9a1731ddcaf432ba9da7e9d7ce804cfdda5d18aa'
  says: the stored key at the block is 0x9a1731dd
  for:
  - what
- id: paused
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: paused()(bool)
  is: false
  says: the contract-wide pause is off at the block
  for:
  - what
- id: key-eoa
  code: '0x9a1731ddcaf432ba9da7e9d7ce804cfdda5d18aa'
  is: empty
  bytes: 0
  says: the key's account has no code at the block
  for:
  - notes
- id: tx-deposit
  tx: '0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c'
  to: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  ok: true
  says: a real deposit through this contract succeeded on 2026-11-13
  for:
  - evidence-2
  - what
  - whose
- id: replay-code
  replay: '0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c'
  run: eip8151_signer_code
  ok: false
  says: replayed with real code at the key, the same deposit reverts
  for:
  - evidence-3
  - what
- id: replay-deleg
  replay: '0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c'
  run: eip8151_signer_delegated
  ok: true
  says: replayed with an EIP-7702 delegation at the key, the deposit succeeds
  for:
  - evidence-3
- id: replay-eip8151
  replay: '0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the deposit still succeeds
  for:
  - notes
- id: name-src
  source: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  file: project/contracts/MultiPoolProxy.sol
  line: 9
  has: contract MultiPoolProxy is ERC1967Proxy {
  says: the proxy's verified source names it MultiPoolProxy
  for:
  - name
- id: server-signer
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  line: 133
  has: Server signer for the EIP-712
  says: the source calls the stored key the server signer
  for:
  - action
  - what
- id: project-src
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  line: 50
  has: /// @title CEDEX Earn Multi Pool
  says: the verified source names the project CEDEX
  for:
  - project
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token moved in the cited deposit is USDC
  for:
  - evidence-2
- id: poolcount
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: poolCount()(uint32)
  is: 41
  says: 41 pools exist at the block
  for:
  - notes
- id: p0
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 0
  is: 38
  says: 'pool 0 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p1
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 1
  is: 2
  says: 'pool 1 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p2
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 2
  is: 2
  says: 'pool 2 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p3
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 3
  is: 2
  says: 'pool 3 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p4
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 4
  is: 38
  says: 'pool 4 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p5
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 5
  is: 0
  says: 'pool 5 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p6
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 6
  is: 0
  says: 'pool 6 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p7
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 7
  is: 0
  says: 'pool 7 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p8
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 8
  is: 0
  says: 'pool 8 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p9
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 9
  is: 36
  says: 'pool 9 has status 36: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p10
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 10
  is: 13
  says: 'pool 10 has status 13: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p11
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 11
  is: 38
  says: 'pool 11 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p12
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 12
  is: 2
  says: 'pool 12 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p13
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 13
  is: 2
  says: 'pool 13 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p14
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 14
  is: 2
  says: 'pool 14 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p15
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 15
  is: 38
  says: 'pool 15 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p16
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 16
  is: 0
  says: 'pool 16 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p17
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 17
  is: 0
  says: 'pool 17 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p18
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 18
  is: 0
  says: 'pool 18 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p19
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 19
  is: 0
  says: 'pool 19 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p20
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 20
  is: 36
  says: 'pool 20 has status 36: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p21
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 21
  is: 13
  says: 'pool 21 has status 13: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p22
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 22
  is: 38
  says: 'pool 22 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p23
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 23
  is: 2
  says: 'pool 23 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p24
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 24
  is: 2
  says: 'pool 24 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p25
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 25
  is: 2
  says: 'pool 25 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p26
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 26
  is: 38
  says: 'pool 26 has status 38: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p27
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 27
  is: 0
  says: 'pool 27 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p28
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 28
  is: 0
  says: 'pool 28 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p29
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 29
  is: 0
  says: 'pool 29 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p30
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 30
  is: 0
  says: 'pool 30 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p31
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 31
  is: 36
  says: 'pool 31 has status 36: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p32
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 32
  is: 13
  says: 'pool 32 has status 13: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p33
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 33
  is: 70
  says: 'pool 33, the pool of the cited deposit, has status 70: deposits open and no skip-signature bit'
  for:
  - what
- id: p34
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 34
  is: 2
  says: 'pool 34 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p35
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 35
  is: 0
  says: 'pool 35 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p36
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 36
  is: 2
  says: 'pool 36 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p37
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 37
  is: 0
  says: 'pool 37 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p38
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 38
  is: 2
  says: 'pool 38 has status 2: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p39
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 39
  is: 0
  says: 'pool 39 has status 0: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: p40
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolRawFlags(uint32)(uint256)
  args:
  - 40
  is: 70
  says: 'pool 40 has status 70: neither the skip-signature bit 128 nor the withdraw-paused bit 16'
  for:
  - notes
- id: no-init
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 123
  - 125
  has: _disableInitializers();
  says: the implementation disables its own initializer, so it is not used alone
  for:
  - notes
- id: credit-usdc
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getCreditInfo(address,address)((address,uint16,uint128,uint128,bool,(uint128,uint256,bool,(uint32,uint256,(uint128,uint128,uint128))[]),uint16))
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0000000000000000000000000000000000000000'
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1210
  - 2000000000000
  - 1999900018582
  - false
  - - 0
    - 0
    - false
    - []
  - 1210
  says: the USDC pools hold 2,000,000 deposited, all of it pool 33's
  for:
  - what
- id: credit-usdt
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getCreditInfo(address,address)((address,uint16,uint128,uint128,bool,(uint128,uint256,bool,(uint32,uint256,(uint128,uint128,uint128))[]),uint16))
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x0000000000000000000000000000000000000000'
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1210
  - 0
  - 0
  - false
  - - 0
    - 0
    - false
    - []
  - 0
  says: no USDT is deposited in any pool
  for:
  - what
- id: credit-other
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getCreditInfo(address,address)((address,uint16,uint128,uint128,bool,(uint128,uint256,bool,(uint32,uint256,(uint128,uint128,uint128))[]),uint16))
  args:
  - '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  - '0x0000000000000000000000000000000000000000'
  is:
  - '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  - 1210
  - 0
  - 0
  - false
  - - 0
    - 0
    - false
    - []
  - 0
  says: no 0x1aBa… token is deposited in any pool
  for:
  - what
- id: pool-lock
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getPoolInfo(uint32,address)((uint32,address,uint16,uint128,uint128,uint128,uint128,uint32,uint32,uint256[],uint256,uint32,uint256))
  args:
  - 33
  - '0x0000000000000000000000000000000000000000'
  is:
  - 33
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1200
  - 2000000000000
  - 0
  - 500000000000
  - 10000000000000
  - 31536000
  - 259200
  - []
  - 1200
  - 0
  - 70
  says: pool 33 holds 2,000,000 USDC with a 31,536,000-second lock and a 0 withdrawal interval
  for:
  - what
- id: deposit-1
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: userDepositInfo(uint32,address,uint32)((uint128,uint128,uint128,uint32,uint32,uint32,uint32))
  args:
  - 33
  - '0x3f3c646d2ff7f18c3912ff9a975e9b37ca245568'
  - 1
  is:
  - 500000000000
  - 164383561
  - 0
  - 1794582011
  - 0
  - 1794668411
  - 1
  says: deposit 1 of 500,000 USDC started at 1794582011, 2026-11-13
  for:
  - what
- id: deposit-2
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: userDepositInfo(uint32,address,uint32)((uint128,uint128,uint128,uint32,uint32,uint32,uint32))
  args:
  - 33
  - '0x3f3c646d2ff7f18c3912ff9a975e9b37ca245568'
  - 2
  is:
  - 500000000000
  - 167283105
  - 0
  - 1794583535
  - 0
  - 1794669935
  - 1
  says: deposit 2 of 500,000 USDC started at 1794583535, 2026-11-13
  for:
  - what
- id: deposit-3
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: userDepositInfo(uint32,address,uint32)((uint128,uint128,uint128,uint32,uint32,uint32,uint32))
  args:
  - 33
  - '0x3f3c646d2ff7f18c3912ff9a975e9b37ca245568'
  - 3
  is:
  - 500000000000
  - 171552511
  - 0
  - 1794585779
  - 0
  - 1794672179
  - 1
  says: deposit 3 of 500,000 USDC started at 1794585779, 2026-11-13
  for:
  - what
- id: deposit-4
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: userDepositInfo(uint32,address,uint32)((uint128,uint128,uint128,uint32,uint32,uint32,uint32))
  args:
  - 33
  - '0x3f3c646d2ff7f18c3912ff9a975e9b37ca245568'
  - 4
  is:
  - 500000000000
  - 174200913
  - 0
  - 1794587171
  - 0
  - 1794673571
  - 1
  says: deposit 4 of 500,000 USDC started at 1794587171, 2026-11-13
  for:
  - what
- id: lock-guard
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/modules/DepositModule.sol
  lines:
  - 185
  - 191
  has: require(!isLock || uint32(block.timestamp) > endWithdrawalInterval, IMultiPoolEvents.WithdrawalIntervalNotElapsed(endWithdrawalInterval));
  says: withdrawRequest reverts while the deposit is locked and the withdrawal interval has not passed
  for:
  - what
- id: withdraw-delay
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/modules/DepositModule.sol
  line: 297
  has: require(block.timestamp >= request.createdAt + pool.withdrawDelay, IMultiPoolEvents.WithdrawDelayNotElapsed(request.createdAt
    + pool.withdrawDelay));
  says: withdraw pays only an existing secured request, after the withdraw delay
  for:
  - what
- id: pending
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: getTokenPendingWithdrawalPrincipal(address)(uint96)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: no withdrawal principal is pending for USDC in any pool at the block
  for:
  - what
- id: set-interval
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  line: 391
  has: function setWithdrawalInterval(uint32 poolId, uint32 withdrawalInterval) external poolExists(poolId) onlyRole(POOL_MANAGER_ROLE)
    {
  says: the pool manager can shorten pool 33's withdrawal interval
  for:
  - what
- id: pm-role
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - '0xa03c921397b71c7e34957a988a944487936954ca'
  is: true
  says: 0xa03c9213 holds the pool manager role at the block
  for:
  - what
- id: owner-profit
  source: '0xfab141e07227fccf631888a38935a46725617ec7'
  file: project/contracts/MultiPool.sol
  lines:
  - 603
  - 615
  has: function withdrawOwnerProfit(address token, uint256 amount, address receiver, bytes calldata signature, uint256
    deadline)
  says: the owner-profit withdrawal is admin-only and needs the stored key's signature
  for:
  - what
- id: creditvault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa75a28189a4e8250a98c347adf1e40ff36207268'
  is: 100000000
  says: the credit vault holds 100 USDC at the block
  for:
  - what
- id: creditvault-allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xa75a28189a4e8250a98c347adf1e40ff36207268'
  - '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  is: 115792089237316195423570985008687907853269984665640564039457584005913129639935
  says: the credit vault approves the pool for its USDC
  for:
  - what
- id: interest
  call: '0x974a1f9fa9c59874ea77221c9e52bb5a5ed03429'
  fn: pendingAggregateDepositInterest(uint32,address)(uint256)
  args:
  - 33
  - '0x3f3c646d2ff7f18c3912ff9a975e9b37ca245568'
  is: 2271347030
  says: the depositor's accrued interest in pool 33 is 2,271,347,030 raw at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-974a1f9f-3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiPoolProxy 0x974a1f9f runs implementation 0xfab141e07227fccf631888a38935a46725617ec7 (EIP-1967
    slot read at the block; the implementation is verified, the dossier''s unverified flag was stale). Deposits
    and withdrawals need one stored server key''s EIP-712 signature, and setSigner (admin role, held by 0xa03c9213)
    replaces it, so a key whose account takes real code can be rotated first. State at the block: deposits are live
    in pool 33 (the only deposits, 2,000,000 USDC), nine pools are deposit-paused, user withdrawals are dormant
    until 2027-11-13 (the one-year lock; setWithdrawalInterval, POOL_MANAGER_ROLE, can shorten the interval and
    free the accrued interest early, and the card names it), and withdrawOwnerProfit is live (admin role plus the
    key''s signature). PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. Two correction rounds:
    the first refuter showed the withdrawal lock and the per-pool pause bits were missing, the second that the reopening
    setter and the live owner-profit withdrawal were missing; the card now states all of them, and a third refuter
    read it cold and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposits and withdrawals need the stored server key's ECDSA signature and setSigner can replace it; the card states which pools and which withdrawal paths are live or dormant and names the reopening setter."
  claims: "ca9f27e5f78ddee67f2d71b4001c6a32cfe8e9570c7ab84bb9a494d52d77e0a4"
related: []
---

## What happens

A stored key signs deposits and withdrawals. With real code at that key, both revert until replaced. Deposits are live in pool 33; user withdrawals dormant until 2027-11-13; the owner-profit withdrawal is live; the pool manager can call setWithdrawalInterval to make the interest requestable early.

## Evidence

- [Verified source](https://etherscan.io/address/0xfab141e07227fccf631888a38935a46725617ec7#code): ecrecover recovers the signature, the stored key must match, and only the admin role can replace it; 0xa03c921397b71c7e34957a988a944487936954ca holds the admin and pool-manager roles.
- A user's 500,000 USDC deposit through this contract succeeded on 2026-11-13: [transaction](https://etherscan.io/tx/0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c)
- Replayed with real code at that key the same [deposit](https://etherscan.io/tx/0x234f38224125537a8a5bce01b182f5addd9cccd9bb6dc4076f2eac3a3d222f9c) reverts; an EIP-7702 delegation keeps it working.

## Reviewer notes

### Mechanism

deposit (MultiPool.sol 448-456), withdrawRequest (459-467), withdraw (491-498) and withdrawOwnerProfit (603-612) carry the withValidSignature modifier, which calls _verifySignatureAndBumpNonce (180-190): it bumps the caller's per-pool nonce, rejects a past deadline, hashes PoolAction(token, poolId, depositId, user, action, value, nonce, deadline) under the EIP-712 domain and recovers the signer with ECDSA.recoverCalldata, the ecrecover precompile (ECDSA.sol 190). The recovered address must equal the stored signer, else InvalidSignature. setSigner (208, DEFAULT_ADMIN_ROLE only) replaces it. No ERC-1271 path exists. At the block the key is 0x9a1731dd…18aa (no code, nonce 0); 0xa03c9213…54ca holds the admin role; not paused; a 500,000 USDC deposit succeeded on 2026-11-13. EIP-8151 makes ecrecover return nothing for an account with real code, so each of those calls reverts until setSigner runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the runtime code has no isValidSignature selector (check no-1271), so a key with real code is not asked another way.
- Ruled out: Direct path: cancelWithdrawRequest pays nothing; deposit, withdrawRequest and withdraw all need the key's signature.
- Ruled out: A closed path: no. paused() is false, signer() is set, and a deposit succeeded on 2026-11-13.
- Ruled out: Key state: the signer has no code and nonce 0, so the key is presumed live.
- Ruled out: Deposit pause: pools 0, 4, 9, 11, 15, 20, 22, 26 and 31 have bit 32 set; the other 32 pools are open, including pool 33.
- Ruled out: Skip flag: all 41 pools' flags were read (p0-p40); none has bit 128, so no pool bypasses the signature check.
- Ruled out: Break by itself: under EIP-8151 alone the deposit succeeds (run eip8151); this is a notice.
- Ruled out: Unused implementation: 0xfab141… is this proxy's implementation and disables its own initializer.
- Ruled out: Verified source: the dossier's verified=false is stale; Sourcify and Blockscout verify 0xfab141… as MultiPool.
- Ruled out: No duplicate: no card or triage entry exists for this address.
- Ruled out: User withdrawal: withdraw (MultiPool.sol 491-498) is dormant until 2027-11-13, when the contract's only deposits, 2,000,000 USDC in pool 33, unlock; withdrawOwnerProfit (603-615, admin role plus the stored key's signature) is live: the admin role is held, the key is set, creditVault 0xa75a… holds 100 USDC approved to the pool.
- Ruled out: Reopening: withdrawalInterval 0 falls back to the 31,536,000-second lock; setWithdrawalInterval (POOL_MANAGER_ROLE, 0xa03c…) below ~4.4 days (block time 1,794,969,479 minus the latest deposit's start 1,794,587,171) makes a still-locked deposit's interest (2,271,347,030 raw) requestable before 2027-11-13; lockPeriod has no setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
