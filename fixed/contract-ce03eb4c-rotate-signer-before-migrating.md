---
id: contract-ce03eb4c-rotate-signer-before-migrating
format: 2
title: Account accepts only its stored owner's signature
status: candidate
severity: INFORMATIONAL
justification: A stored owner key validates operations; the owner also calls execute directly, so a migrated owner
  keeps control.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol
  proxy_of: null
  copies: 7
  family: '0x16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8'
  upgradeable: 'no'
  admin: '0x02b42a2f6cadd19ec47345964f2e95241449039f'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Move what the account holds by calling execute directly from the owner, before or after its account takes
  real code.
evidence_level: bytecode
checks:
- id: validate
  selector: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  says: the code has validateUserOp
  for:
  - what
  - evidence-1
- id: key-slot
  storage: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f'
  says: the owner stored at slot 0 is 0x02b42a2f6cadd19ec47345964f2e95241449039f at the block
  for:
  - what
  - evidence-2
  - justification
- id: key-getter
  call: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  data: '0x8da5cb5b'
  is: '0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f'
  says: owner() returns the owner key at the block
  for:
  - what
  - evidence-2
- id: owner-code
  code: '0x02b42a2f6cadd19ec47345964f2e95241449039f'
  is: empty
  says: the owner account has no code at the block, so an ECDSA key controls it
  for:
  - evidence-3
  - justification
- id: owner-exec
  call: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  from: '0x02b42a2f6cadd19ec47345964f2e95241449039f'
  data: '0xb61d27f600000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner calling execute(owner, 0, empty) directly succeeds at the block
  for:
  - what
  - evidence-2
  - action
  - justification
- id: other-exec
  call: '0xce03eb4cc4e1df2d88a396c8c8db9558ca0e6f58'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xb61d27f600000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x7f5117bb'
  says: the same call from another address reverts at the block
  for:
  - what
  - evidence-2
sources:
- who: skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-2982e4b5-rotate-signer-before-migrating
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting, but the owner can still call execute directly.

## Evidence

- [validateUserOp](code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x02b4…039f](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) at the block; called directly by the owner, execute succeeds.
- [The owner account](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The same code family as 0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953 (the same code), whose reviewed card (contract-2982e4b5-rotate-signer-before-migrating) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (key-slot) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-23: Written by script from the reviewed card of the same code (contract-2982e4b5-rotate-signer-before-migrating), by tools/copies.py; no reader has read this address.
