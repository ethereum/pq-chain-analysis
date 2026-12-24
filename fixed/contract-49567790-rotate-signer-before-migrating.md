---
id: contract-49567790-rotate-signer-before-migrating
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
  address: "0x495677903ab406a65d177f995bdca10a3beee92d"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/111f7707be147fbd38b4da25da82368231d04327fc5bab45815a75a4e65e9513.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Rotate the owner with transferOwnership before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x495677903ab406a65d177f995bdca10a3beee92d"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x495677903ab406a65d177f995bdca10a3beee92d"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000005"
  is: "0x0000000000000000000000006a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  says: "the owner stored at slot 5 is 0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x495677903ab406a65d177f995bdca10a3beee92d"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000006a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: rotate
  selector: "0x495677903ab406a65d177f995bdca10a3beee92d"
  fn: "transferOwnership(address)"
  says: "the code has transferOwnership, which the owner uses to replace the owner key"
  for: [action, justification]
- id: owner-direct
  call: "0x495677903ab406a65d177f995bdca10a3beee92d"
  from: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  data: "0x3ccfd60b"
  reverts_with: "not owner"
  says: "the owner calling withdraw() directly is refused with not owner at the block"
  for: [what, evidence-2]
- id: rotate-direct
  call: "0x495677903ab406a65d177f995bdca10a3beee92d"
  from: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  reverts_with: "not owner"
  says: "the owner calling transferOwnership directly is refused with not owner at the block, so it runs only through the EntryPoint"
  for: [action, justification]
- id: "entrypoint"
  bytecode: "0x495677903ab406a65d177f995bdca10a3beee92d"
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
  note: "tools/verify_card.py, another model, from --prepare: owner slot and getter pass, owner has no code; the owner's direct withdraw() and transferOwnership are refused, so rotation runs only through the EntryPoint: no-vouch holds"
  claims: "b7981be48e3543fc946256162849c1cab3d1771bfe1077353343737c8ae25e93"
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
  claims: "ff4b5dc1b3f770fdb480f5cd6b57ae1e24109ffa0aa4a90a222a9cebc5ab9435"
related: []
---

## What happens

An ERC-4337 account whose validateUserOp accepts only its stored owner's ECDSA signature. If that owner's account takes real code, its signatures stop counting; the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](code/111f7707be147fbd38b4da25da82368231d04327fc5bab45815a75a4e65e9513.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 5.
- owner() returns [0x6a6d…f3d5](https://etherscan.io/address/0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5) at the block; the owner can replace it with transferOwnership; called directly by the owner, withdraw() is refused.
- [The owner account](https://etherscan.io/address/0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 5; owner() returns 0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5. The transferOwnership function lets the owner replace that key through the EntryPoint. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails; the owner's own direct calls to withdraw() and transferOwnership are refused with "not owner", so it rotates by an operation it signs. The owner can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block; the owner's direct calls to withdraw() and transferOwnership were simulated at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches.
