---
id: contract-746b2c86-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x746b2c8655630f4689f13de66e09cc567f2c013e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/89ae658cd6a09ee530454be1c14195370fa97c2f5b43c3bfe0bd07197fbaad33.sol
  proxy_of:
  copies: 2
  family: 8513d06d0555c4e38a6a07c6cb04ecee
  upgradeable: "no"
  admin: "0x7fcae927b571c134be7c673b825a85514cd49705"
value:
  usd: 39
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: "Move any funds out before the owner's account takes real code; the code has no owner rotation."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x746b2c8655630f4689f13de66e09cc567f2c013e"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x746b2c8655630f4689f13de66e09cc567f2c013e"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007fcae927b571c134be7c673b825a85514cd49705"
  says: "the owner stored at slot 0 is 0x7fcae927b571c134be7c673b825a85514cd49705 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x746b2c8655630f4689f13de66e09cc567f2c013e"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000007fcae927b571c134be7c673b825a85514cd49705"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x7fcae927b571c134be7c673b825a85514cd49705"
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

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/89ae658cd6a09ee530454be1c14195370fa97c2f5b43c3bfe0bd07197fbaad33.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x7fca…9705](https://etherscan.io/address/0x7fcae927b571c134be7c673b825a85514cd49705) at the block, and the code has no function that replaces it.
- [The owner account](https://etherscan.io/address/0x7fcae927b571c134be7c673b825a85514cd49705) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x7fcae927b571c134be7c673b825a85514cd49705. The code has no function that replaces the owner key (it offers no transferOwnership). Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 39.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
