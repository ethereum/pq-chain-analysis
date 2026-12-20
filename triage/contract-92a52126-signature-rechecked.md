---
id: contract-92a52126-signature-rechecked
format: 2
title: Signed multisig call fails if an owner takes real code
status: candidate
severity: CRITICAL
justification: No update path; a recipient holding a signed call loses it if one signing owner takes real code.
category: voided-by-migration
pattern: PQ-15
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol
  proxy_of: null
  copies: 242
  family: '0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c'
  upgradeable: 'no'
  admin: null
value:
  usd: 89
  whose: null
  basis: held
activity:
  txs_90d: 0
  last: 2020-06-05
impact: funds-loss
action: Deploy a replacement multisig that checks ERC-1271 or post-quantum signatures, and move controlled funds before owners
  migrate.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
primitive: ecrecover
checks:
- id: code
  says: the address runs 2,530 bytes of contract code
  for:
  - what
  - notes
  code: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  bytes: 2530
  is: contract
- id: ecrecover
  says: the code contains the built-in ecrecover helper sequence
  for:
  - what
  - evidence-1
  - justification
  - notes
  bytecode: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  has: 6020604051602081039080840390855afa
- id: execute
  says: the dispatcher carries the signed transfer selector
  for:
  - what
  - evidence-1
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
- id: state-42cde4e8
  says: the multisig requires two owner signatures
  for:
  - what
  - justification
  - notes
  call: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
- id: state-affed0e0
  says: the multisig's nonce is 1
  for:
  - notes
  call: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
- id: owner-count
  says: the multisig stores three owners
  for:
  - what
  - notes
  storage: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  slot: '3'
  is: '3'
- id: owner-1
  says: owner 0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5 is recorded in the owner list
  for:
  - what
  - notes
  call: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000219657cd8bc7afab3e4306a21fb4768c0d9e54b5'
- id: owner-2
  says: owner 0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4 is recorded in the owner list
  for:
  - what
  - notes
  call: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4'
- id: owner-3
  says: owner 0x8a229863f89f0e2813c71bd78d7b588823957481 is recorded in the owner list
  for:
  - what
  - notes
  call: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000008a229863f89f0e2813c71bd78d7b588823957481'
- id: eth-balance
  says: the address holds 0.0594 ETH at the block
  for:
  - evidence-3
  - notes
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  is: '59400000000000000'
- id: no-upgrade
  says: the code has no upgradeTo function
  for:
  - justification
  - action
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: upgradeTo(address)
  absent: true
- id: no-upgrade2
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - action
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: upgradeToAndCall(address,bytes)
  absent: true
- id: no-transfer-owner
  says: the code has no transferOwnership function
  for:
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: transferOwnership(address)
  absent: true
- id: no-add-owner
  says: the code has no addOwner function
  for:
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: addOwner(address)
  absent: true
- id: no-remove-owner
  says: the code has no removeOwner function
  for:
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: removeOwner(address)
  absent: true
- id: no-change-threshold
  says: the code has no changeThreshold function
  for:
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: changeThreshold(uint256)
  absent: true
- id: no-1271
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - notes
  selector: '0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59'
  fn: isValidSignature(bytes32,bytes)
  absent: true
---

## What happens

This multisig calls a target with ETH after recovering two of three owner signatures over the request. A recipient relies on the signed call; if one signing owner moves its account to real code first, recovery returns no address and the call reverts.

## Evidence

- The [decompiled code](code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol) recovers two owner signatures with ecrecover before calling the target with ETH.
- The [multisig](https://etherscan.io/address/0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59#code) requires two of three owner signatures and records nonce 1 at the block.
- The [multisig](https://etherscan.io/address/0x92a52126d3f2d3e0ab604cfc559d70fbd9b3ea59#code) holds 0.0594 ETH at block 26,660,000.

## Reviewer notes

### Mechanism

The runtime code is 2,530 bytes and not a proxy. Function execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) (0xa0ab9653) requires the caller to equal the executor argument, checks the signature arrays against the threshold (getter 0x42cde4e8, 2), recovers two signers with ecrecover over a domain-separated digest of the target, value, data, executor and nonce, checks each against the owner mapping (owner count slot 3 is 3), advances the nonce (getter 0xaffed0e0, 1), then calls the target with the signed value and data. No function adds or removes an owner, changes the threshold, or upgrades the code. A recipient holding a signed call loses it if one of the two signing owners takes real code before execution: recovery returns no address and the call reverts.

### Checks

- Header facts at block 26,660,000: 2,530 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. Value $89 (0.0594 ETH).
- State at block: threshold 2, nonce 1, three owners; the dispatcher has execute and no upgrade or owner setter; no ERC-1271 selector.
- Ruled out: an upgrade, owner setter or ERC-1271 path; the code family has 84 addresses running this runtime code at the block.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: read the decompiled code and filed as candidate from task #3905.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Whose funds does the multisig control?
