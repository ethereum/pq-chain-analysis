---
id: contract-7e6f81de-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: 'The owner''s wallet cannot vouch: EntryPoint v0.9 refuses an operation sent by an account with code.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/5a729726e4c2a03e4caff2eb01f969e7412557651af2fe1b23bc0c456acb8a27.sol
  proxy_of:
  copies: 3
  family: 659168298ba5cb38d7f3f84064b42e80
  upgradeable: "no"
  admin: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: "Rotate the owner with rotateOwner before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000079dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  says: "the owner stored at slot 0 is 0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000079dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  has: "6319822f7c146100d357"
  says: "the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0xd3"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  has: "6020816044817f000000000000000000000000433709009b8330fda32311df1c2afa402ed8d0096001600160a01b03165afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0x53d"
  for: [notes]
- id: owner-direct
  call: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  data: "0xb61d27f600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  reverts: true
  says: "the owner calling the account's execute function directly is refused"
  for: [notes]
- id: rotate-self-only
  call: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  data: "0x3c037ee30000000000000000000000000000000000000000000000000000000000000000"
  from: "0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d"
  reverts: true
  says: "rotateOwner called directly from the owner reverts: it runs only from the account or the EntryPoint"
  for: [notes, action]
- id: account-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  is: "1446194625299628"
  says: "the account holds its owner's ETH, which only operations the owner's key validates can move"
  for: [whose, notes]
- id: "entrypoint"
  call: "0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa"
  fn: "entryPoint()(address)"
  is: "0x433709009b8330fda32311df1c2afa402ed8d009"
  says: "the account trusts EntryPoint v0.9"
  for:
  - what
  - justification
- id: "handleops-refused"
  call: "0x433709009b8330fda32311df1c2afa402ed8d009"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  reverts_with: "0xab143c06"
  says: "EntryPoint v0.9 refuses handleOps from a caller with code"
  for:
  - what
  - justification
- id: "handleops-plain"
  call: "0x433709009b8330fda32311df1c2afa402ed8d009"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  is: "0x"
  says: "the same call from an account without code passes"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: 0x19822f7c dispatches to 0xd3; recovery STATICCALL to address 1 at 0x53d; key stored; rotateOwner runs only from self/EntryPoint (corrected); owner's execute reverts"
  claims: "45fa8813d3271d10483644d985a77af43d48afdcc81b1364adac37375a715fd7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The account trusts EntryPoint v0.9, whose handleOps refuses a caller with code (handleops-refused), so the owner's wallet cannot bundle and vouch: no-vouch stays."
  claims: "0894c8d0e3f856f776cf6327d7123be421ba6439938a87b73273dcf179064e1d"
related: []
---

## What happens

An ERC-4337 account whose validateUserOp accepts only its stored owner's ECDSA signature. If that owner's account takes real code, its signatures stop counting. EntryPoint v0.9 refuses operations sent by an account with code, so the owner's wallet cannot send its own and vouch first.

## Evidence

- [validateUserOp](code/5a729726e4c2a03e4caff2eb01f969e7412557651af2fe1b23bc0c456acb8a27.sol) recovers the signature with ecrecover and compares it with the stored owner key.
- owner() returns [0x79de…680d](https://etherscan.io/address/0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d) at the block; the owner can replace it with rotateOwner.
- [The owner account](https://etherscan.io/address/0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x79dea55ced75dfabfb95d3fe9c0aecd2d539680d. rotateOwner replaces that key, but it runs only from the account itself or the EntryPoint, so it needs an operation the current key signs. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the key can no longer be rotated: the owner must rotate before migrating. EntryPoint v0.9 refuses handleOps from a caller with code (handleops-refused), so the owner's wallet cannot send its own operation and vouch first: `unfixed: no-vouch`. In the bytecode, the dispatcher sends 0x19822f7c to offset 0xd3, and the recovery is the STATICCALL to address 1 at offset 0x53d (a second one at 0xbe1). Called directly from the owner, the account's execute function (0xb61d27f6) reverts, so the owner has no path that skips validation.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 2.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that the owner cannot call execute directly; corrected the notes: rotateOwner needs a validated operation, so the owner must rotate before migrating.
- 2026-12-19: set whose to users, backed by the account's ETH balance (#3777).
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23: EntryPoint v0.9 refuses a caller with code, so it stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

