---
id: contract-35ce08d7-signature-rechecked
format: 2
title: Signed multisig payout fails if an owner takes real code
status: candidate
severity: CRITICAL
justification: No update path; a recipient holding a three-owner signed payout loses it if one signer takes real code.
category: voided-by-migration
pattern: PQ-15
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol
  proxy_of: null
  copies: 6
  family: '0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c'
  upgradeable: 'no'
  admin: null
value:
  usd: 54
  whose: null
  basis: held
activity:
  txs_90d: 0
  last: 2020-12-16
impact: funds-loss
action: Deploy a replacement multisig that checks ERC-1271 or post-quantum signatures, and move funds before owners migrate.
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
  says: the address runs 6,180 bytes of contract code
  for:
  - what
  - notes
  code: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  bytes: 6180
  is: contract
- id: ecrecover
  says: the code contains the built-in ecrecover helper sequence
  for:
  - what
  - evidence-1
  - justification
  - notes
  bytecode: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  has: 6020604051602081039080840390855afa
- id: execute
  says: the dispatcher carries the signed transfer selector
  for:
  - what
  - evidence-1
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
- id: get-owners
  says: the code exposes the owner list
  for:
  - what
  - evidence-2
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: getOwners()(address[])
- id: state-42cde4e8
  says: the multisig requires three owner signatures
  for:
  - what
  - justification
  - notes
  call: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
- id: state-affed0e0
  says: the multisig's nonce is 0
  for:
  - notes
  call: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
- id: owner-count
  says: the multisig stores seven owners
  for:
  - what
  - notes
  storage: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  slot: '3'
  is: '7'
- id: eth-balance
  says: the address holds 0.03588780496934 ETH at the block
  for:
  - evidence-3
  - notes
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  is: '35887804969340000'
- id: no-upgrade
  says: the code has no upgradeTo function
  for:
  - justification
  - action
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: upgradeTo(address)
  absent: true
- id: no-upgrade2
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - action
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: upgradeToAndCall(address,bytes)
  absent: true
- id: no-transfer-owner
  says: the code has no transferOwnership function
  for:
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: transferOwnership(address)
  absent: true
- id: no-add-owner
  says: the code has no addOwner function
  for:
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: addOwner(address)
  absent: true
- id: no-remove-owner
  says: the code has no removeOwner function
  for:
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: removeOwner(address)
  absent: true
- id: no-change-threshold
  says: the code has no changeThreshold function
  for:
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: changeThreshold(uint256)
  absent: true
- id: no-1271
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - notes
  selector: '0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
---

## What happens

This multisig sends ETH to a recipient named in a request signed by three of seven owners. A recipient relies on that signed request; if one signing owner moves its account to real code first, recovery returns no address and the payout reverts.

## Evidence

- The [decompiled code](code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol) recovers owner signatures with ecrecover and sends ETH to the recipient named in the call.
- The [multisig](https://etherscan.io/address/0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4#code) requires three of seven owner signatures and records nonce 0 at the block.
- The [multisig](https://etherscan.io/address/0x35ce08d7d82250dcec7a0a388efeb155ef5b31d4#code) holds 0.03588780496934 ETH at block 26,660,000.

## Reviewer notes

### Mechanism

The runtime code is 6,180 bytes and not a proxy. Function execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) (0xa0ab9653) requires the caller to equal the executor argument, checks the signature arrays against the threshold (getter 0x42cde4e8, 3), recovers three signers with ecrecover over a domain-separated digest of the request, requires each recovered address to be an owner (owner count slot 3 is 7), advances the nonce (getter 0xaffed0e0, 0), then sends ETH to the recipient. No function adds or removes an owner, changes the threshold, or upgrades the code. A recipient holding a signed payout loses it if one of the three signing owners takes real code before execution: recovery returns no address and the call reverts.

### Checks

- Header facts at block 26,660,000: 6,180 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. Value $54 (0.03588780496934 ETH).
- State at block: threshold 3, nonce 0, seven owners; getOwners is present; the dispatcher has execute and no upgrade or owner setter; no ERC-1271 selector.
- Ruled out: an upgrade, owner setter or ERC-1271 path; the code family has 6 addresses running this runtime code at the block.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: read the decompiled code and filed as candidate from task #3905.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Whose funds does the multisig hold?
