---
id: contract-73b7190f-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/1807e897c176455aaaa051c41e21f5b3dc298c03677b2ed19e35670ce9549b96.sol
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
unfixed: no-vouch
action: "Move any funds out before the owner's account takes real code; the code has no owner rotation."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000ee80ed54f952a4ab91112f6a874758535211dae"
  says: "the owner stored at slot 0 is 0x0ee80ed54f952a4ab91112f6a874758535211dae at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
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
  bytecode: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  has: "6319822f7c1461088157"
  says: "the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0x881"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  has: "830152606082015282805260015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0xbb2"
  for: [notes]
- id: owner-direct
  call: "0x73b7190fa0ed5d56901a6119088837a13cec3024"
  data: "0x55c52f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0ee80ed54f952a4ab91112f6a874758535211dae"
  reverts: true
  says: "the owner calling the account's execute function directly is refused"
  for: [notes, action]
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
  note: "tools/verify_card.py, another model, from --prepare: 0x19822f7c dispatches to 0x881; recovery STATICCALL to address 1 at 0xbb2; key stored with no setter; owner's direct execute reverts; owner key recovered, no-vouch pending #3673"
  claims: "f9654e2bc4685b1dc5f0f03d6105bb38ec88af23e4b858aced3c22aca8d4f19e"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/1807e897c176455aaaa051c41e21f5b3dc298c03677b2ed19e35670ce9549b96.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x0ee8…1dae](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) at the block, and the code has no function that replaces it.
- [The owner account](https://etherscan.io/address/0x0ee80ed54f952a4ab91112f6a874758535211dae) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x0ee80ed54f952a4ab91112f6a874758535211dae. The code has no function that replaces the owner key (it offers no transferOwnership). Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check. In the bytecode, the dispatcher sends 0x19822f7c to offset 0x881, and the recovery is the STATICCALL to address 1 at offset 0xbb2. Called directly from the owner, the account's execute function (0x55c52f60) reverts, so the owner has no path that skips validation.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that the owner cannot call execute directly.
