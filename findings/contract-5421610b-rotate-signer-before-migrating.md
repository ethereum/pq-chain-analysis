---
id: contract-5421610b-rotate-signer-before-migrating
format: 2
title: "Account accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/9587e502f3f81834cabfd12be7563632e07364ee81360dff683b9ac08cda8809.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xff29f374e438be508c46aa36cecaff478e8afb6f"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: "Deploy a replacement with a new owner key before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  has: "ff29f374e438be508c46aa36cecaff478e8afb6f"
  says: "the runtime code carries the signer address ff29f374e438be508c46aa36cecaff478e8afb6f"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000ff29f374e438be508c46aa36cecaff478e8afb6f"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xff29f374e438be508c46aa36cecaff478e8afb6f"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  has: "6319822f7c1461023657"
  says: "the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0x236"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  has: "520135606082015282805260015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0x3f0"
  for: [notes]
- id: no-execute
  selector: "0x5421610b32a1e9ca934f12ccaac8bec9c711ed77"
  fn: "execute(address,uint256,bytes)"
  absent: true
  says: "the account has no execute function, so its owner has no direct way to act for it"
  for: [notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x19822f7c dispatches to 0x236; recovery STATICCALL to address 1 at 0x3f0; key fixed in code, owner has no execute; owner key recovered, no-vouch pending #3673"
  claims: "206f6c66f48b3a44b1880044552e609a8eab3e1233443e5967609dc6fdb3de43"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key fixed in its code. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/9587e502f3f81834cabfd12be7563632e07364ee81360dff683b9ac08cda8809.sol) recovers the signature with ecrecover and compares it with the owner key fixed in the runtime code.
- owner() returns the fixed key [0xff29f374e438be508c46aa36cecaff478e8afb6f](https://etherscan.io/address/0xff29f374e438be508c46aa36cecaff478e8afb6f) at the block.
- [The owner account](https://etherscan.io/address/0xff29f374e438be508c46aa36cecaff478e8afb6f) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0xff29f374e438be508c46aa36cecaff478e8afb6f embedded in the runtime code; owner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check. In the bytecode, the dispatcher sends 0x19822f7c to offset 0x236, and the recovery is the STATICCALL to address 1 at offset 0x3f0. The account has no execute function; the other functions it answers do nothing but return, so its owner has no direct call that acts for it.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 1.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and owner() returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that the account has no direct path for its owner.
