---
id: contract-999408fd-rotate-signer-before-migrating
format: 2
title: Single-owner relay account must rotate its key before migrating
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner migrates unprepared; a signed forward can first rotate the owner
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  code: decompiled
  code_url: code/0x93799dc0a4c2bb65a643ef6f2d1d392e5c9caf40df2afe4e83b533f83a0124ba.sol
  proxy_of: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  copies: 13
  family: 300bc334c5be350f3f028dc1868d4c7c
  admin: '0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05'
value:
  usd: 984
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before taking real code, rotate the owner with a signed callType-1 forward to code that overwrites slot
  1, or move the ETH out.
evidence_level: bytecode
checks:
- id: clone
  code: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  is: contract
  bytes: 45
  says: the account is a 45-byte minimal clone
  for:
  - evidence-1
  - what
- id: clonetarget
  bytecode: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  has: 55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d
  says: the clone delegates to 0x55b6be9e
  for:
  - notes
- id: signed
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 4f776e657220646964206e6f74207369676e2074686973206d6574612d747261
  says: the code reverts with 'Owner did not sign this meta-transaction' when the recovered address is not the owner
  for:
  - evidence-2
  - justification
  - what
- id: calltype-gate
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 5369676e657220646964206e6f74207069636b20612076616c69642063616c6c
  says: the code reverts with 'Signer did not pick a valid call...' when the callType is not 0 or 1
  for:
  - evidence-3
  - what
- id: call-path
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 6040518083038185875af1
  says: one branch executes CALL(target, value, data), forwarding all gas
  for:
  - evidence-3
- id: delegatecall-path
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 600060405180830381855af4
  says: the other branch executes DELEGATECALL(target, data), forwarding all gas, in the account's own storage context
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sel-fwd
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 63412ae033
  says: the single meta-transaction entry point's selector 0x412ae033 is in the dispatcher
  for:
  - what
- id: sel-batch
  bytecode: '0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d'
  has: 63617f32e3
  says: the batch entry point's selector 0x617f32e3 is in the dispatcher
  for:
  - what
- id: owner
  call: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  fn: owner()(address)
  is: '0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05'
  says: the account's owner
  for:
  - action
  - what
  - whose
- id: slot1
  storage: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  slot: '0x1'
  is: '0x000000000000000000000000c522acdcdd763b6ba5e75f1d5fe93e564da74c05'
  says: the owner is stored in slot 1, an ordinary storage slot
  for:
  - action
  - what
- id: init-closed
  call: '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  data: '0x19ab453c0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Owner is already set
  says: init itself cannot set a new owner once one is stored
  for:
  - notes
- id: ocode
  code: '0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05'
  is: empty
  says: the owner holds no code
  for:
  - whose
- id: onon
  nonce: '0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x999408fd1139f8d6423d34bf728d4f82a48031a6'
  is: '545283030006855760'
  says: the account holds 0.5453 ETH
  for:
  - evidence-1
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-999408fd-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified single-owner 1167 clone (0.545 ETH): a signed forward with callType 1 DELEGATECALLs owner-chosen
    code in the account''s own storage, which can rewrite slot 1 (the owner), so the owner can rotate its key before
    migrating; only an unprepared migration locks the ETH. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL.
    The first refuter found the rotation path; the author rewrote the card and the refuter agreed with it.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses if it migrates unprepared; forward (0x412ae033, code/0x93799dc0a4c2bb65a643ef6f2d1d392e5c9caf40df2afe4e83b533f83a0124ba.sol:42-53) and batch (69-88) carry no caller check (no msg.sender anywhere in the file), so the owner sends the transaction itself and its wallet vouches first for the signature the code recovers and compares with slot 1 (card check signed); the payout is a CALL forwarding all gas (card check call-path), not a 2,300-gas transfer."
related: []
---

## What happens

This account runs a call only with its one owner's ECDSA signature; anyone may relay it. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. A signed forward can delegatecall code that overwrites the owner; only an unprepared migration locks the 0.545 ETH.

## Evidence

- [The account](https://etherscan.io/address/0x999408fd1139f8d6423d34bf728d4f82a48031a6) is a minimal clone of unverified code and holds 0.5453 ETH.
- [Its code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) reverts "Owner did not sign this meta-transaction" unless the recovered address is the owner.
- [The same code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) delegatecalls an owner-named target and data once the owner signs callType 1, instead of calling it.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone that delegates every call to 0x55b6be9e (unverified). Its runtime exposes init(address) (0x19ab453c, slot 1, reverts "Owner is already set" once set), owner() (0x8da5cb5b, slot 1), and two signed entry points, forward (0x412ae033) and batch (0x617f32e3), each taking a signature and a payload encoding a target address, a value, dynamic data and a callType byte. Both recover the signer with ecrecover (STATICCALL, all remaining gas), compare it with slot 1 and revert "Owner did not sign this meta-transaction" on mismatch; both then require callType < 2, reverting "Signer did not pick a valid call..." otherwise, and run CALL(target, value, data) for callType 0 or DELEGATECALL(target, data) for callType 1 with the owner-named target and data — both forward all gas. A DELEGATECALL executes in this account's own storage: code the owner names as target can contain a plain SSTORE that overwrites slot 1, so the owner can replace its own key with a signed forward before migrating. The runtime has no CALLER opcode, so nobody acts by calling directly; only a valid signature reaches either call kind. At the block slot 1 holds 0xc522acdc (no code, nonce 0) and the account holds 0.5453 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: a direct path for the owner: the runtime of 0x55b6be9e has no CALLER opcode (disassembly); forward and batch both require the owner's recovered signature, including for the DELEGATECALL path.
- Ruled out: an ERC-1271 path: the recovered address is compared with slot 1 only.
- Ruled out: that this is a fixed signer with no rotation path: callType 1 delegatecalls owner-chosen code in this account's own storage, which can overwrite slot 1 directly — this is rotate-signer-before-migrating, not a fixed signer.
- Ruled out: breaks under the change alone: the recovery and both call kinds forward all remaining gas.
- Ruled out: that this card speaks for every copy: the other clones of 0x55b6be9e have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
