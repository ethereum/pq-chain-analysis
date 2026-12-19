---
id: contract-7e6f81de-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop until the key is rotated."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/5a729726e4c2a03e4caff2eb01f969e7412557651af2fe1b23bc0c456acb8a27.sol
  proxy_of:
  copies: 3
  family: 659168298ba5cb38d7f3f84064b42e80
  upgradeable: "no"
  admin: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
value:
  usd: 2
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: "Rotate the owner with rotateOwner before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000079dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  says: "the owner stored at slot 0 is 0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000079dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting until the owner replaces the key.

## Evidence

- [validateUserOp](code/5a729726e4c2a03e4caff2eb01f969e7412557651af2fe1b23bc0c456acb8a27.sol) recovers the signature with ecrecover and compares it with the stored owner key.
- owner() returns [0x79de…680d](https://etherscan.io/address/0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d) at the block; the owner can replace it with rotateOwner.
- [The owner account](https://etherscan.io/address/0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d. The rotateOwner function lets the current owner replace that key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails until the owner rotates the key. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 2.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
