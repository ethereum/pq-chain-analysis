---
id: contract-544ee990-rotate-signer-before-migrating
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
  address: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/81fb9eb29d6f721ac3ddd701b0e6cecd85d717d6e4ae99c724b6ac357eaa94d6.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x38d086ae268a3a92e77865646bcbd5d29a62fb91"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Transfer ownership to a new owner before the current owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  slot: "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927"
  is: "0x00000000000000000000000038d086ae268a3a92e77865646bcbd5d29a62fb91"
  says: "the owner stored in the namespaced slot is 0x38d086ae268a3a92e77865646bcbd5d29a62fb91 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000038d086ae268a3a92e77865646bcbd5d29a62fb91"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x38d086ae268a3a92e77865646bcbd5d29a62fb91"
  is: delegation
  says: "the signer account is an EIP-7702 delegated account at the block"
  for: [evidence-3, justification]
- id: setter-owner
  call: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  data: "0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x38d086ae268a3a92e77865646bcbd5d29a62fb91"
  is: "0x"
  says: "the owner's direct transferOwnership call succeeds"
  for: [what, evidence-2, justification, notes]
- id: setter-stranger
  call: "0x544ee990af4d8d9724a0d03717cc79a328c4e6e7"
  data: "0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "transferOwnership refuses a caller other than the owner"
  for: [what, justification, notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a290bd-68f2-707a-8053-21221faa0d4a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner calls transferOwnership directly (owner-only) and replaces the owner key validation uses; no vouch is needed."
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting until the owner replaces the key.

## Evidence

- [validateUserOp](code/81fb9eb29d6f721ac3ddd701b0e6cecd85d717d6e4ae99c724b6ac357eaa94d6.sol) recovers the signature with ecrecover and compares it with the stored owner key.
- owner() returns [0x38d0…fb91](https://etherscan.io/address/0x38d086ae268a3a92e77865646bcbd5d29a62fb91) at the block; the owner can replace it with transferOwnership.
- [The owner account](https://etherscan.io/address/0x38d086ae268a3a92e77865646bcbd5d29a62fb91) is an EIP-7702 delegated account at the block.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at the namespaced owner slot; owner() returns 0x38d086ae268a3a92e77865646bcbd5d29a62fb91. The transferOwnership function lets the current owner replace that key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails until the owner rotates the key. The owner can call transferOwnership directly to replace the key validation uses, so the key is not lost for good; a vouch is not needed.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.
- The owner's direct transferOwnership call and a stranger's refusal were checked at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: moved to fixed/; the owner replaces the key with transferOwnership directly.
