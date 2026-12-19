---
id: contract-2982e4b5-rotate-signer-before-migrating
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
  address: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x02b42a2f6cadd19ec47345964f2e95241449039f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Transfer ownership with transferOwnership before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  fn: "validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f"
  says: "the owner stored at slot 0 is 0x02b42a2f6cadd19ec47345964f2e95241449039f at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x02b42a2f6cadd19ec47345964f2e95241449039f"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: rotate
  selector: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  fn: "transferOwnership(address)"
  says: "the code has transferOwnership, which the owner uses to replace the owner key"
  for: [action, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting until the owner replaces the key.

## Evidence

- [validateUserOp](code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x02b4…039f](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) at the block; the owner can replace it with transferOwnership.
- [The owner account](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x3a871cdd reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x02b42a2f6cadd19ec47345964f2e95241449039f. The transferOwnership function is restricted to the owner and lets the owner replace that key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails until the owner rotates the key. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
