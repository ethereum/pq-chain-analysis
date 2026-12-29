---
id: contract-fe5b2c60-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its three signers' accounts have real code"
status: candidate
severity: CRITICAL
justification: Payouts and new signers both need two of three signers; nobody else can pay, replace them or upgrade.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  code: bytecode
  code_url: https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#code
  copies: 7
  family: "0xe34c7fa8e2da349c6ec66fef155784b38e96fd3d138bf1b317c6087b621dd3d3"
  upgradeable: 'no'
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers-call
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: signerList()(address[])
  is:
  - "0x2D9AdbE827b8501DFb71e1b740f443cf38337b83"
  - "0x5B1eA69c8d8e909d6BeD3E2363cAe89614C1f78f"
  - "0x8972724215d38e6b8bd3b82b4737221F9945aF34"
  says: three signers are stored at the block
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: threshold
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: threshold()(uint256)
  is: 2
  says: the threshold is two signatures
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer0-code
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: signer1-code
  code: "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  is: empty
  says: the second stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: signer2-code
  code: "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  is: empty
  says: the third stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: ecrecover
  bytecode: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery call gives the ecrecover precompile all remaining gas
  for:
  - what
  - evidence-2
  - notes
- id: signer-match
  bytecode: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  has: 9190915250612b1a92505050565b6001600160a01b0316145b
  says: each signature is recovered by the ECDSA helper and must equal the stored signer
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  bytecode: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - what
  - notes
- id: pay-two
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x07a1d61d00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b27c73f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: "0x"
  says: with a test key in the signer list, a payout with two signatures passes when a stranger sends it
  for:
  - notes
- id: pay-one
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x07a1d61d00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b27c73f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x66cadbb4"
  says: with the same test key, one signature reverts with the invalid-signature error
  for:
  - notes
- id: update-two
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: "0x"
  says: with a test key in the signer list, two signatures store a new signer list
  for:
  - notes
- id: update-one
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x66cadbb4"
  says: the same update with one signature reverts with the invalid-signature error
  for:
  - notes
- id: update-writes
  bytecode: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  has: 60016124698382613b3d565b505f805460ff9092166101000261ff0019909216919091179055
  says: the update writes the new signer list to slot 1 and the new threshold to slot 0
  for:
  - evidence-3
  - notes
- id: pay-unsigned
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: the payout is refused without signatures
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pay-anyone
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the threshold set to zero, the same stranger's payout (of 0 USDC) goes through: signatures are its only gate"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: new-signers-unsigned
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: a new signer list is refused without signatures
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: new-signers-anyone
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the stored threshold set to zero the same new list is accepted: the same signatures are its only gate"
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: pay-guardian
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian is refused a payout without signatures
  for:
  - justification
  - notes
- id: new-signers-guardian
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian cannot store a new signer list
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: guardian
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian
  for:
  - admin
  - evidence-3
  - notes
- id: guardian-pause
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the guardian can pause the vault
  for:
  - admin
  - notes
- id: no-owner
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0x8da5cb5b"
  reverts: true
  says: owner() does not answer at the block
  for:
  - notes
- id: no-admin
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  data: "0xf851a440"
  reverts: true
  says: admin() does not answer at the block
  for:
  - notes
- id: paused
  call: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: no-upgrade
  selector: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
  - evidence-3
  - justification
  - notes
  - upgradeable
- id: no-impl
  storage: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: no-proxy-admin
  storage: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: no-beacon
  storage: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: deposit
  selector: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  fn: deposit(bytes32,address,uint256)
  says: the vault is paid in with deposit
  for:
  - what
  - notes
- id: paid-tx
  tx: "0x3a665ccb68254b06d841a76ae1e43785968e204a812f1c685e26d570e75bd8cb"
  to: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  ok: true
  says: a real transaction called the vault and succeeded
  for:
  - evidence-2
  - notes
- id: paid-logs
  logs: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  topic: "0x37db9851b6c9a32f8ddcf4734e6526de7c85268ef735f7883ea70dc8a39c9c85"
  from: 26443496
  to: 26445495
  count: 3
  has: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the contract emitted three Paid events in its first 2,000 blocks, one in USDT
  for:
  - notes
- id: deposited-logs
  logs: "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  topic: "0x87d4c0b5e30d6808bc8a94ba1c4d839b29d664151551a31753387ee9ef48429b"
  from: 26443496
  to: 26445495
  count: 7
  says: the contract emitted seven Deposited events in its first 2,000 blocks
  for:
  - notes
- id: eth-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: usdt-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6"
  is: 0
  says: the vault holds no USDT at the block
  for:
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/a3b4489b9751e261c44ef580ae08269b050a303d/self-replacing-signers/README.md
  says: every function of the vault, whether it needs signatures, and whether it calls out
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault takes deposits and pays out only on ECDSA signatures of two of its three signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#readContract), all accounts without code, and needs two of them.
- [Its code](https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#code) refuses a [payout](https://etherscan.io/tx/0x3a665ccb68254b06d841a76ae1e43785968e204a812f1c685e26d570e75bd8cb) without signatures and checks nothing about who sends it.
- A new signer list needs the same signatures, the [guardian](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can't store one, and the code has no upgrade.

## Reviewer notes

### Mechanism

At block 26,671,451 the address is a 15,442-byte contract with no proxy or delegation. Selector 0x07a1d61d decodes (uint256 id, address asset, address recipient, uint256 amount, uint64 deadline, uint256 bitmap, bytes[] signatures). It rejects a used id, expired deadline, disabled asset and over-limit amount, builds an EIP-712 digest (typehash 0x26f8ac19... over id, asset, recipient, amount and deadline), then loops over the signers in slot 1: for each set bit of the bitmap it calls ECDSA.recover(digest, signatures[i]) and requires the result to equal signerList[i]; the matched count must reach threshold 2 from slot 0 bits 8-15. It marks the id used, adds the amount to spent, emits Paid(bytes32,address,address,uint256), and sends the asset (ERC20 transfer) or ETH to the recipient. The ecrecover call at 0x3001 forwards all GAS. The signer list changes only in 0xcab80044, on the same check. An abstract run of every branch (check `search`) finds that the functions that skip ecrecover only bring money in (deposit and sweep) or pause.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave one, below two. Its code could vouch only in a transaction that runs it first, and whoever waits for a payout can't make it. No gate limits the payout to the signers, so the amended text doesn't cover it.

### Checks

- Header facts: this address alone, at block 26,671,451. Seven addresses run this code, which differs only in the factory's address and, for some, the compiler's metadata; each in use is its own finding.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. That it holds nothing at the block doesn't lower it.
- It is in use: seven deposits and three payouts in its first 2,000 blocks (`deposited-logs`, `paid-logs`).
- Runs with real signatures: `pay-two` and `update-two` put a test key in the signer list; two signatures pass from a stranger, one doesn't (`pay-one`, `update-one`).
- The guardian can pause, but can't pay out or name a signer.

### Questions

- Which team runs this vault, and whose deposits does it take?

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: INFORMATIONAL to CRITICAL, liveness to funds-locked (the census on #6053, 02:17 and 03:48): only its own signers replace a signer, and nobody can upgrade it. Back to triage/ to be confirmed; the old confirmations are removed.
