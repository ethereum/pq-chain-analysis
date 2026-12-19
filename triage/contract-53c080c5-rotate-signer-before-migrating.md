---
id: contract-53c080c5-rotate-signer-before-migrating
format: 2
title: "Account accepts only a signer key fixed in its code"
status: candidate
severity: INFORMATIONAL
justification: "A signer key fixed in code validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/b6c9c5bfb4374d896658bb82488e03b26fb4518634eec831255a62aa28b86f55.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Deploy a replacement with a new owner key before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  has: "eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "the runtime code carries the signer address eb4c1fe541e5361340f10b5c712d82aa6e441319"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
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

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key fixed in its code. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/b6c9c5bfb4374d896658bb82488e03b26fb4518634eec831255a62aa28b86f55.sol) recovers the signature with ecrecover and compares it with the owner key fixed in the runtime code.
- owner() returns the fixed key [0xeb4c1fe541e5361340f10b5c712d82aa6e441319](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) at the block.
- [The owner account](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 embedded in the runtime code; owner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and owner() returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
