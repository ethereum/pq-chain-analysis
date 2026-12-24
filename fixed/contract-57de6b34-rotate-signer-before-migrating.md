---
id: contract-57de6b34-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/2aedf10c4b8690292663c0d13ea5b6d9ab867a11d44f5320afb8e439e360c3ac.sol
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
action: "Move any funds out before the owner's account takes real code; the code has no owner rotation."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000ee80ed54f952a4ab91112f6a874758535211dae"
  says: "the owner stored at slot 0 is 0x0ee80ed54f952a4ab91112f6a874758535211dae at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000000ee80ed54f952a4ab91112f6a874758535211dae"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  has: "6319822f7c1461084557"
  says: "the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0x845"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  has: "830152606082015282805260015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0xb9d"
  for: [notes]
- id: owner-direct
  call: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  data: "0x55c52f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
  reverts: true
  says: "the owner calling the account's execute function directly is refused"
  for: [notes, action]

- id: entrypoint-v07
  bytecode: "0x57de6b34a49ae3f77bd390afdf101fd76c65284c"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: the account's runtime code embeds EntryPoint v0.7 0x71727de22e5e9d8baf0edac6f37da032, which validates its operations
  for:
  - what
  - justification
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.7 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: 0x19822f7c dispatches to 0x845; recovery STATICCALL to address 1 at 0xb9d; key stored with no setter; owner's direct execute reverts; owner key recovered, no-vouch pending #3673"
  claims: "d83eff3c7258fb6e16f9e79a0700d4a1334a2769eb17cc7923338a425800b616"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own account runs first and its wallet vouches for the signature; the owner is its sender."
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp accepts only its stored owner by ECDSA and no function replaces it; the owner direct execute is refused (owner-direct), but it can send EntryPoint v0.7 handleOps from an account with code (entrypoint-v07, handleops-open) after vouching; every check re-ran ok"
  claims: "d131035f62c3f19a0f3e1acea9c5fe232e5cadae80ce7a272c85efa11e9d6443"

related: []
---

## What happens

An ERC-4337 account whose validateUserOp accepts only its stored owner's ECDSA signature. If that owner's account takes real code, its signatures stop counting; the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](code/2aedf10c4b8690292663c0d13ea5b6d9ab867a11d44f5320afb8e439e360c3ac.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x0ee8…1dae](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) at the block, and the code has no function that replaces it.
- [The owner account](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x0ee80ed54f952a4ab91112f6a874758535211dae. The code has no function that replaces the owner key (it offers no transferOwnership). Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. Under the amended EIP-8151 the signer's account can vouch when its own code runs first in the transaction; the owner can send EntryPoint v0.7 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended text. In the bytecode, the dispatcher sends 0x19822f7c to offset 0x845, and the recovery is the STATICCALL to address 1 at offset 0xb9d. Called directly from the owner, the account's execute function (0x55c52f60) reverts, so the owner has no path that skips validation.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.
- EntryPoint v0.7 is embedded in the runtime code and its handleOps takes a call from Multicall3, a caller with code (checks entrypoint-v07, handleops-open).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that the owner cannot call execute directly.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the owner can bundle its own ERC-4337 operation on EntryPoint v0.7, so its wallet vouches; covered by the amended text, moves to fixed/.
