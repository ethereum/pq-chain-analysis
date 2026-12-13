---
id: contract-6338afee-signed-shortcut-lost
format: 2
title: An owner whose account takes real code loses signed batches here
status: confirmed
severity: INFORMATIONAL
justification: Signed batches stop for an owner that moves to real code; it can still run them by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14537
impact: liveness
action: Before a signing owner's account moves to real code, have it send its batches by direct call, or sign with
  another owner key.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 63e994e355146100f957
  says: selector 0xe994e355 is dispatched to the signed-action handler
  for:
  - what
- id: ecrecover
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 82805260015afa1561064657
  says: the code calls the ECDSA recovery precompile (address 1) with all remaining gas
  for:
  - what
- id: recover-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 5b61360392916135fa916155ce565b90939193615626565b60018060a01b0382165f525f602052600160ff60405f2054161515036101e957
  says: the signature is recovered, a failed recovery reverts, and the recovered address must be set in the owner
    mapping (slot 0), else NOT_OWNER
  for:
  - justification
  - what
- id: nonce
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 6001600160a01b0382165f9081526001602052604090205481111561365d576001600160a01b0382165f9081526001602052604090205590565b60405162461bcd60e51b81526020600482015260146024820152734e4f4e43455f4e4f545f494e4352454153494e47
  says: the signer's nonce (slot-1 mapping) must rise, else NONCE_NOT_INCREASING
  for:
  - what
- id: add-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 5b335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916600117905500
  says: addOwner requires the caller to be an owner and sets the argument in the owner mapping
  for:
  - action
- id: remove-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916905500
  says: removeOwner requires the caller to be an owner and clears the argument in the owner mapping
  for:
  - notes
- id: signer-owner
  call: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  fn: checkOwner(address)(bool)
  args:
  - '0x33e5fbea8382a277a17e0320724c382ccf9c3f53'
  is: 'true'
  says: the recovered signing key is an owner at the block
  for:
  - action
  - evidence-1
  - what
- id: sender-owner
  call: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  fn: checkOwner(address)(bool)
  args:
  - '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: 'true'
  says: the sender of the cited transaction is an owner, which can call addOwner and removeOwner
  for:
  - notes
- id: signer-empty
  code: '0x33e5fbea8382a277a17e0320724c382ccf9c3f53'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - notes
- id: replay-today
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: today
  ok: true
  says: the real transaction succeeds as today
  for:
  - evidence-1
- id: replay-8151
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151
  ok: true
  says: it succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 when the signer has real code
  for:
  - evidence-1
  - justification
  - what
- id: replay-delegated
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: direct-batch
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 335f525f602052600160ff60405f2054161515036101e9576105285f6103aa926106a3610bdd565b6106bf6106b86106b1610b61565b93806112d6565b369161130b565b611e0f56
  says: 0xbc73ddf0 requires the caller to be an owner and runs the batch routine 0x1e0f with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-steps
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 335f525f602052600160ff60405f2054161515036101e9575f6104ff6103aa9361052893610d45565b610507610bdd565b610522610512610b61565b926020808251830101910161126a565b51611e0f56
  says: 0x8caeda0f requires the caller to be an owner and runs 0x0d45 then the batch routine 0x1e0f with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-batch
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 5b6103aa6105285f6104ff610acf6109fe366109a1565b50610d4556
  says: 0xf4724de3 passes the same signature check (0x09fe to 0x35ec) and then runs 0x0d45, returning to 0x04ff,
    the same continuation as 0x8caeda0f
  for:
  - evidence-2
  - what
- id: signed-e994
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 6105289835910161130b565b815251611e0f56
  says: after the signature check, 0xe994e355 runs the batch routine 0x1e0f
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract runs batches signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce. If a signing owner's account moves to real code, its signed batches revert; an EIP-7702 delegation keeps working. Owners still run the same batches by direct call.

## Evidence

- In [this transaction](https://etherscan.io/tx/0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af) an owner-signed step recovers 0x33e5…9f53; with real code at that address the transaction reverts.
- The [contract's code](https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code) is unverified; owners also run the same batches by direct call, checked against the caller, not a signature.

## Reviewer notes

### Mechanism

Two signed entry points share one recovery block: 0xe994e355 (0x09f2) and 0xf4724de3 (0x0ab9) both decode via 0x09a1, hash the payload with chainid and address(this) at 0x09fe and jump to 0x35ec, which calls tryRecover (0x55ce; precompile at 0x56e8, gas forwarded) and throwError (0x5626), then requires owners[signer] (slot-0 mapping, NOT_OWNER) and a rising nonce in the slot-1 mapping. After it, 0xe994e355 runs the batch routine 0x1e0f directly (0x0ab5), and 0xf4724de3 runs 0x0d45 and then 0x1e0f via 0x04ff. The direct twins: 0xbc73ddf0 (0x064b) requires owners[CALLER] and runs 0x1e0f (0x06c0); 0x8caeda0f (0x04cc) requires owners[CALLER] and runs 0x0d45 then 0x1e0f (0x04fb, 0x0524). So every signed act stays open to an owner calling directly. In the cited transaction the owner 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad calls 0xbc73ddf0, whose steps include a self-call to 0xe994e355 signed by 0x33e5fbea8382a277a17e0320724c382ccf9c3f53, itself an owner. addOwner (0x7065cb48) and removeOwner (0x173825d9) are owner-gated.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key-rotation notice: an owner keeps the direct path (0xbc73ddf0, 0x8caeda0f), gated on CALLER in the same owner mapping, so the signed path is a shortcut beside it.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a break under EIP-8151 alone: the replay of 0x5332…97af succeeds under the change with nobody migrating, and with an EIP-7702 delegation at the signer.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x56e7).
- Ruled out: a signed path without a direct twin: the recovery block is reached only from 0xe994e355 and 0xf4724de3, and each has an owner-gated twin running the same routine.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
