---
id: contract-801c743e-rotate-signer-before-migrating
format: 2
title: "Account's signed path stops when its owner's account takes code"
status: confirmed
severity: INFORMATIONAL
justification: "The owner can still act by a direct call; only the signed ERC-4337 path stops if the owner's account takes real code."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x801c743eb10b19073d466b65df6ad45baacac258"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/04f3f4175cec3c71b590449690e29f653dff5a434c37d69e88b39afa66da0820.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Use the direct execute call, or move to an account whose owner can be rotated, before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x801c743eb10b19073d466b65df6ad45baacac258"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x801c743eb10b19073d466b65df6ad45baacac258"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000ee80ed54f952a4ab91112f6a874758535211dae"
  says: "the owner stored at slot 0 is 0x0ee80ed54f952a4ab91112f6a874758535211dae at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x801c743eb10b19073d466b65df6ad45baacac258"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000000ee80ed54f952a4ab91112f6a874758535211dae"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: direct-owner
  call: "0x801c743eb10b19073d466b65df6ad45baacac258"
  data: "0xfa81d95a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
  is: "0x"
  says: "the owner's direct execute-like call succeeds at the block"
  for: [what, evidence-2, justification, action]
- id: direct-stranger
  call: "0x801c743eb10b19073d466b65df6ad45baacac258"
  data: "0xfa81d95a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "unauthorized"
  says: "the same execute-like call from a stranger reverts with unauthorized"
  for: [what, justification]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses only the signed ERC-4337 path if it migrates, and keeps acting itself: the batch execute 0xfa81d95a admits a direct call from the owner (check direct-owner succeeds at the block, direct-stranger is refused), so a migrated owner's code moves what the account holds, like the PQ-19 cards with an owner's direct execute (#3781; #3851 ruling)."
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts only its stored owner's. The owner can call its execute-like functions directly, so funds stay reachable; if the owner's account takes real code, only the signed path stops.

## Evidence

- [validateUserOp](code/04f3f4175cec3c71b590449690e29f653dff5a434c37d69e88b39afa66da0820.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x0ee8…1dae](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) at the block; the owner can call its execute-like functions directly.
- [The owner account](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x0ee80ed54f952a4ab91112f6a874758535211dae. The owner can call the account's batch execute at selector 0xfa81d95a directly; a call from the owner succeeds and the same call from a stranger reverts with unauthorized. Under EIP-8151 the recovery returns no address once the owner's account has real code, so the signed ERC-4337 path stops; the direct execute path stays open, so nothing locks. The owner, migrated or not, makes that direct call itself.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key and getter were read at the block.
- The owner's direct call and a stranger's refusal were checked at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: re-read under "Choosing between patterns" step 3; the owner can act by a direct call, so the card is PQ-19.
- 2026-12-20: #3851: covered by the amended EIP-8151, moved to fixed/.
