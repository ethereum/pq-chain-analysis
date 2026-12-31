---
id: contract-8aeb534f-wallet-owner-keys
format: 2
title: Smart wallet obeys one fixed ECDSA key a quantum computer could forge
status: candidate
severity: MEDIUM
justification: One forged key runs the wallet; the key is fixed, so its holder can only move the funds to a new
  wallet.
category: quantum-exposure
pattern: PQ-12
study: ecrecover-caller-census
as_of: 2026-12-26
block: 26716000
contract:
  address: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf#code
  proxy_of: '0x2b893320cbcbebc660baa1ffc9c4d1b491d93302'
  copies: 2
  family: '0x92ea5ac5bb31111904df8c7b8655aa6f6aea843a4264d538b88292f3b5838bd7'
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move everything the wallet holds to a wallet that accepts a post-quantum key; this one's key cannot be changed.
evidence_level: executed
checks:
- id: owner-slot
  storage: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  slot: '0x0'
  is: '0x000000000000000000000000e970380dc3b3da6c1c7d3eb0c26b87f7bcbc753d'
  says: slot 0 holds the controller, the wallet's only signer
  for:
  - what
  - evidence-1
- id: controller
  call: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  fn: controller()(address)
  is: '0xe970380dc3b3da6c1c7d3eb0c26b87f7bcbc753d'
  says: the wallet's controller is 0xe970380d
  for:
  - whose
  - what
  - evidence-1
- id: test-owner
  call: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000008aeb534f7b5a26d94e2d6443806c3d91038e1acf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041895b0c7edce75d36f8935fa32ca78e298deebd9c10e281a14a3e3eedfc4966794bb4ecbeebb784ec067c70f20975bca4b9d8fd54439337d9ef09a75f079e01b71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with a test key as controller, that key's ECDSA signature is accepted (0 is valid)
  for:
  - what
  - evidence-2
  - justification
- id: wrong-key
  call: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000008aeb534f7b5a26d94e2d6443806c3d91038e1acf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041895b0c7edce75d36f8935fa32ca78e298deebd9c10e281a14a3e3eedfc4966794bb4ecbeebb784ec067c70f20975bca4b9d8fd54439337d9ef09a75f079e01b71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature is refused while the real controller is set
  for:
  - evidence-2
- id: init-once
  call: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  data: '0xc4d66de80000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  from: '0x0f2b4b9044b7584e5f60c74f529ca994cce73d28'
  reverts_with: 'SweepAccount: initialized'
  says: even its factory cannot set another controller
  for:
  - action
  - justification
  - evidence-3
- id: sweep-guard
  call: '0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf'
  data: '0xf5a31e6d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1563915e194d8cfba1943570603f7606a3115508'
  reverts: true
  says: nobody but the EntryPoint can make it pay
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-fca9a2dc-wallet-owner-keys
---

## What happens

This ERC-4337 smart wallet runs any operation signed by its controller, one ECDSA key. A quantum attacker who derives that key from its past signatures can move whatever the wallet holds. The key is set once and no function replaces it, so the controller can only move the funds away.

## Evidence

- The [wallet](https://etherscan.io/address/0x8aeb534f7b5a26d94e2d6443806c3d91038e1acf#code) stores one address in its first slot, its controller, and checks every operation against it.
- In a simulation on [its code](https://etherscan.io/address/0x2b893320cbcbebc660baa1ffc9c4d1b491d93302#code), a test key put in its place signs an operation and the wallet accepts it; with the real controller set, it refuses.
- [initialize](https://etherscan.io/address/0x2b893320cbcbebc660baa1ffc9c4d1b491d93302#code) refuses to set another controller, even for the factory that made the wallet, and the code has no other setter.

## Reviewer notes

### Mechanism

The same code family as 0xfca9a2dc88dac5179cac61e08b207a68a07e907e (the same code), whose reviewed card (contract-fca9a2dc-wallet-owner-keys) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,716,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner-slot, controller) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check deposit and what rests on it (whose, notes), because it gives FAIL: 349657810855820.
- Left out with those parts: check nonce.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (contract-fca9a2dc-wallet-owner-keys), by tools/copies.py; no reader has read this address.
- 2026-12-30: whose is filled in as on the card it was copied from: only the controller moves what the wallet holds; the controller named beside its check is corrected (#209).
