---
id: contract-2b598b67-rotate-signer-before-migrating
format: 2
title: Fixed-owner wallet stops counting owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing is relied on before it runs; owners whose accounts take real code stop counting, and no function replaces them.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0xda878aa1e6a67a36c38ebdaffd8bf0e2c2967bf831b3fdf55ea849810ab174b4.sol
  proxy_of: null
  copies: 2
  family: '0xda878aa1e6a67a36c38ebdaffd8bf0e2c2967bf831b3fdf55ea849810ab174b4'
  upgradeable: 'no'
  admin: null
value:
  usd: 75
  whose: null
  basis: held
activity:
  txs_90d: 0
  last: 2020-09-04
impact: funds-locked
action: Before an owner moves its account to real code, give it wallet code that vouches, or move the funds to a wallet with
  replaceable owners.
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
  says: the address runs 1,479 bytes of contract code
  for:
  - what
  - notes
  code: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  bytes: 1479
  is: contract
- id: ecrecover
  says: the code contains the built-in ecrecover helper sequence
  for:
  - what
  - evidence-1
  - justification
  - notes
  bytecode: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  has: 6020604051602081039080840390855afa
- id: execute
  says: the dispatcher carries the signed transfer selector
  for:
  - what
  - evidence-1
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes)
- id: state-42cde4e8
  says: the executor requires one owner signature
  for:
  - what
  - justification
  - notes
  call: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
- id: state-affed0e0
  says: the executor's nonce is 0
  for:
  - notes
  call: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
- id: owner-count
  says: the executor stores two owners
  for:
  - what
  - notes
  storage: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  slot: '3'
  is: '2'
- id: owner-1
  says: owner 0x0ae5c01e5ef595906416038089471066667fde2b is recorded in the owner list
  for:
  - what
  - notes
  call: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  data: '0x025e7c270000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000ae5c01e5ef595906416038089471066667fde2b'
- id: owner-2
  says: owner 0x4e94ea3e321a1191bcb3da144bfed9469a1fb852 is recorded in the owner list
  for:
  - what
  - notes
  call: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  data: '0x025e7c270000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000004e94ea3e321a1191bcb3da144bfed9469a1fb852'
- id: slot-4
  says: the executor names a fixed executor
  for:
  - what
  - notes
  storage: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  slot: '4'
  is: '0x000000000000000000000000e70df3d93410c662014bda80706f48fe714b76b4'
- id: eth-balance
  says: the address holds 0.05 ETH at the block
  for:
  - evidence-3
  - notes
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b598b671a2090028c646b33724c0b6af8921e39'
  is: '50000000000000000'
- id: no-upgrade
  says: the code has no upgradeTo function
  for:
  - justification
  - action
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: upgradeTo(address)
  absent: true
- id: no-upgrade2
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - action
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: upgradeToAndCall(address,bytes)
  absent: true
- id: no-transfer-owner
  says: the code has no transferOwnership function
  for:
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: transferOwnership(address)
  absent: true
- id: no-add-owner
  says: the code has no addOwner function
  for:
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: addOwner(address)
  absent: true
- id: no-remove-owner
  says: the code has no removeOwner function
  for:
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: removeOwner(address)
  absent: true
- id: no-change-threshold
  says: the code has no changeThreshold function
  for:
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: changeThreshold(uint256)
  absent: true
- id: no-1271
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - notes
  selector: '0x2b598b671a2090028c646b33724c0b6af8921e39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
---

## What happens

This unverified wallet sends ETH when one of its two fixed owners signs with ECDSA and a fixed executor submits. An owner whose account takes real code stops counting, and no function replaces owners. A signed request is the owners' own until it runs: they can void it by using its nonce for another.

## Evidence

- The [decompiled code](code/0xda878aa1e6a67a36c38ebdaffd8bf0e2c2967bf831b3fdf55ea849810ab174b4.sol) recovers an owner signature with ecrecover and sends ETH to the recipient named in the call.
- The [executor](https://etherscan.io/address/0x2b598b671a2090028c646b33724c0b6af8921e39#code) requires one of two owner signatures and records nonce 0 at the block.
- The [executor](https://etherscan.io/address/0x2b598b671a2090028c646b33724c0b6af8921e39#code) holds 0.05 ETH at block 26,660,000.

## Reviewer notes

### Mechanism

The runtime code is 1,479 bytes and not a proxy. Function execute(uint8[],bytes32[],bytes32[],address,uint256,bytes) (0xf12d394f) requires msg.sender to equal the executor stored in slot 4, checks the signature array against the threshold (getter 0x42cde4e8, 1), recovers one signer with ecrecover over the request digest, requires the recovered address to be an owner (owner count slot 3 is 2), advances the nonce (getter 0xaffed0e0, 0), then sends ETH to the recipient. No function adds or removes an owner, changes the threshold, or upgrades the code. No counterparty acts on a signed request before it runs: it is the owners' own spend, which they can replace or leave unsubmitted, so this is a wallet's owner set (PQ-17), not a signature others relied on (PQ-15). An owner whose account takes real code recovers to nothing and stops counting; under the amended EIP-8151 its wallet vouches when the sender calls it first.

### Checks

- Header facts at block 26,660,000: 1,479 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. Value $75 (0.05 ETH).
- State at block: threshold 1, nonce 0, two owners, fixed executor 0xe70df3d93410c662014bda80706f48fe714b76b4; the dispatcher has execute and no upgrade or owner setter; no ERC-1271 selector.
- Ruled out: an upgrade, owner setter or ERC-1271 path; the code family has 2 addresses running this runtime code at the block.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: read the decompiled code and filed as candidate from task #3905.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Whose funds does the executor hold?
- 2026-12-20: #3946 (another family than the finder's): re-read the decompiled paths; a wallet's own owner set,
  not a signature others relied on, so re-patterned from PQ-15 (CRITICAL) to the PQ-17 notice.
