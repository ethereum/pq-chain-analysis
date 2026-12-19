---
id: contract-0e8d0720-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless owners migrate unprepared; a signed delegatecall can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e8d0720716a7e43508c22cdd48642cd7882b387#code
  copies: 1
value:
  usd: 5578
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before an owner takes real code, replace it by a signed delegatecall that rewrites the owner list, or move
  the funds out.
evidence_level: bytecode
checks:
- id: code
  code: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  is: contract
  bytes: 3359
  says: the wallet is a 3,359-byte contract
  for:
  - notes
- id: ecdsa
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 0152606082015282805260015afa15610947575f51600160
  says: the signature check calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: owners-map
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 5b6001600160a01b0382165f8181526004602052604090205490919060ff161561088c
  says: the recovered address is looked up in the owner mapping at slot 4 and rejected when not set
  for:
  - evidence-1
  - justification
  - what
- id: threshold-cmp
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 60025480881061089f57505f96
  says: the number of signatures is compared with the threshold in slot 2
  for:
  - evidence-1
- id: delegatecall
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 6040519283928337810184815203915af461037c6106
  says: the signed 0x15ff3569 path delegatecalls the signed target and data, forwarding all gas
  for:
  - action
  - justification
  - what
- id: sel-deleg
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 6315ff3569
  says: the signed delegatecall entry point is in the dispatcher
  for:
  - action
  - evidence-2
  - what
- id: sel-exec
  bytecode: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  has: 63714ea735
  says: the signed call entry point is in the dispatcher
  for:
  - what
- id: threshold
  call: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  fn: threshold()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - evidence-1
  - justification
  - what
- id: total
  call: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  data: '0x243669ad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the wallet counts three owners
  for:
  - what
  - whose
- id: owners-slot-1
  storage: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  slot: '0x04087ae3c44074d804e168870edff6c0ecf4718959e8395d44121d03a92af01e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x902278bf is an ordinary storage entry of the slot-4 mapping
  for:
  - action
  - what
- id: owners-slot-2
  storage: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  slot: '0xb2c14f5fe0786654cdf6fefa79b6cb01e839471512ac700e1972b3da501f7234'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x1a7bc54e is an ordinary storage entry of the slot-4 mapping
  for:
  - what
- id: own-a
  call: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  fn: isOwner(address)(bool)
  args:
  - '0x902278bf2d87b55289c694889f2b24bff8ff595f'
  is: 'true'
  says: 0x902278bf is an owner
  for:
  - evidence-2
- id: own-b
  call: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  fn: isOwner(address)(bool)
  args:
  - '0x1a7bc54e0f613f01103be443ee98995ce2754c75'
  is: 'true'
  says: 0x1a7bc54e is an owner
  for:
  - evidence-2
- id: code-a
  code: '0x902278bf2d87b55289c694889f2b24bff8ff595f'
  is: empty
  says: owner 0x902278bf has no code
  for:
  - notes
- id: code-b
  code: '0x1a7bc54e0f613f01103be443ee98995ce2754c75'
  is: empty
  says: owner 0x1a7bc54e has no code
  for:
  - notes
- id: nonce-a
  nonce: '0x902278bf2d87b55289c694889f2b24bff8ff595f'
  is: 0
  says: owner 0x902278bf has never sent a transaction; presumed live
  for:
  - notes
- id: tx
  tx: '0x8f911081bbc8d404833e221cb3fbf9c005d81eb2cc60fbd0550069d30ee900fc'
  to: '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  ok: true
  says: a signed delegatecall through the wallet succeeded at block 22,303,435
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  is: '2260262837798826889'
  says: the wallet holds 2.26 ETH
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e8d0720716a7e43508c22cdd48642cd7882b387'
  is: '1499723949'
  says: the wallet holds 1,499.72 USDC
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e8d0720, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The unverified 2-of-3 multisig
    checks owner signatures with ecrecover only, with no ERC-1271 path; the owner list changes only through a signed
    delegatecall, so owners can replace one another first. It holds 2.26 ETH and 1,499 USDC. Open: the third owner
    and whether it has code (two named owners have none, and two signatures suffice). The refuter agreed, with no
    objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover against the slot-4 owner mapping with threshold 2; tx 0x8f91 calls 0x15ff3569 (delegatecall) with two signatures and succeeded."
  claims: "da393ffb975ca217e61cf5da22685b394b4b758141c2a9a2bde6951566fa4d09"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This unverified multisig with three owners runs a call or delegatecall when two owners sign it with ECDSA; it holds 2.26 ETH and 1,499 USDC. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. A signed delegatecall can rewrite the owners.

## Evidence

- [Its code](https://etherscan.io/address/0x0e8d0720716a7e43508c22cdd48642cd7882b387#code) recovers each signature with ecrecover and requires the signer to be a stored owner, two signatures at least.
- [A transaction](https://etherscan.io/tx/0x8f911081bbc8d404833e221cb3fbf9c005d81eb2cc60fbd0550069d30ee900fc) of two owners' signatures ran a delegatecall through the wallet in April 2025.

## Reviewer notes

### Mechanism

Unverified runtime (3,359 bytes, EIP-712 name 'RenanMultsig'). 0x714ea735 (to, value, data, deadline, v[], r[], s[]) and 0x15ff3569 (target, data, deadline, v[], r[], s[]) check the deadline, increment the nonce (slot 5), build an EIP-712 hash and run the signature check at 0x07b9: the arrays must have equal length, at least threshold (slot 2, 2 at the block) signatures, each recovered with the ecrecover precompile (STATICCALL forwarding all gas, OpenZeppelin tryRecover errors), the recovered address must be set in the owner mapping (slot 4; else error 0xef41fc97) and strictly above the previous one. Then 0x714ea735 CALLs (to, value, data) and 0x15ff3569 DELEGATECALLs (target, data), both with all gas. The only SSTORE in the runtime writes the nonce: no function sets owners or threshold, so they change only through a signed delegatecall to code that writes slot 4's mapping (and slots 2 and 3). totalOwners() reads 3; isOwner is true for 0x902278bf (no code, nonce 0) and 0x1a7bc54e (no code, nonce 14).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for owners with code: the check compares the recovered address with the owner mapping only (disassembly at 0x07b9-0x0950).
- Ruled out: a direct path for an owner: the runtime (code ends at 0x0cc9; the bytes after are a constant and metadata) has no CALLER opcode, so every act needs the signatures.
- Ruled out: a break with nobody migrating: the recovery STATICCALL forwards all gas (PUSH1 1 GAS STATICCALL); the dossier lists no replay, and the one known transaction used 193,149 of its 241,827 gas limit.
- Ruled out: a fixed signer set: the signed delegatecall runs owner-chosen code in the wallet's storage, which can rewrite the owner mapping.

### Questions

- Who is the third owner, and does its account have real code at the block? Only the wallet's creation input or its logs show it; if it already has real code, one more owner migrating would leave one signer below the threshold of two.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
