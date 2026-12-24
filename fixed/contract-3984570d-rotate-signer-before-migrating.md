---
id: contract-3984570d-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; the owner can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/2bd988c9c8d8fa6c0fdbd6497d8c8ab736ff36a34ccbf594d2502ecf4443124f.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x842ed979508b840d59c433dc0d8bfa19695ec06a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move any funds out before the owner's account takes real code; the code has no transferOwnership."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000842ed979508b840d59c433dc0d8bfa19695ec06a"
  says: "the owner stored at slot 0 is 0x842ed979508b840d59c433dc0d8bfa19695ec06a at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000842ed979508b840d59c433dc0d8bfa19695ec06a"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x842ed979508b840d59c433dc0d8bfa19695ec06a"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: no-rotate
  selector: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  fn: "transferOwnership(address)"
  absent: true
  says: "the code has no transferOwnership function"
  for: [action, evidence-2]
- id: owner-direct
  call: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  from: "0x842ed979508b840d59c433dc0d8bfa19695ec06a"
  data: "0x163810900000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "not owner"
  says: "the owner calling the batch function 0x16381090 directly, with empty lists, is refused with not owner at the block"
  for: [what, evidence-2, justification]
- id: "entrypoint"
  bytecode: "0x3984570d1e967328568ccc4882deb708c1b1caa2"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: "the account's code names EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares ecrecover with the stored owner (slot and getter pass), the owner has no code, and the owner's direct batch call is refused with not owner, so only the EntryPoint path moves funds: no-vouch holds"
  claims: "2d0043cfa4582b95d14200cef057bd0d4e3a0eb54c1134a7b76ff09954ff2716"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The stored owner is the only signer and can send handleOps itself on EntryPoint v0.7, which takes a caller with code, so its wallet vouches first: covered."
  claims: "0e7f7b5027a51eb3087f8c5bb14f4602b913e33859f9d230d667ef37c327b22b"
related: []
---

## What happens

An ERC-4337 account whose validateUserOp accepts only its stored owner's ECDSA signature. If that owner's account takes real code, its signatures stop counting; the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](code/2bd988c9c8d8fa6c0fdbd6497d8c8ab736ff36a34ccbf594d2502ecf4443124f.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x842e…c06a](https://etherscan.io/address/0x842ed979508b840d59c433dc0d8bfa19695ec06a) at the block, and the code has no transferOwnership function; called directly by the owner, the batch function 0x16381090 is refused.
- [The owner account](https://etherscan.io/address/0x842ed979508b840d59c433dc0d8bfa19695ec06a) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x842ed979508b840d59c433dc0d8bfa19695ec06a. The code has no transferOwnership function, and the owner's own direct call to the batch function at selector 0x16381090 is refused with "not owner". Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails unless the owner's wallet vouched first. The owner can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block; the owner's direct call to the batch function was simulated at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches.
