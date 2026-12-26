---
id: contract-01e157e2-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  code: bytecode
  code_url: https://etherscan.io/address/0x01e157e2871f8fc49811c061441bae8e8d213b42#code
  proxy_of: '0xde0adab5be2d01a85120734e38c13a4618007465'
  copies: 64
  family: 7277e2c3bddc8f73d68e602466af0b0c
  upgradeable: 'yes'
  admin: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the account directly, or hand ownership to a new key with transferOwnership, before the owner's account
  takes real code.
evidence_level: bytecode
checks:
- id: validate
  selector: '0xde0adab5be2d01a85120734e38c13a4618007465'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation has validateUserOp
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xde0adab5be2d01a85120734e38c13a4618007465'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation carries OpenZeppelin's ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: ep
  call: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  fn: entryPoint()(address)
  args: []
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account trusts the ERC-4337 entry point v0.6
  for:
  - what
- id: owner
  call: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  fn: owner()(address)
  args: []
  is: '0x0b07421b023c66AE59E6e76BaF72676FE43EF7b0'
  says: the owner is this address
  for:
  - what
- id: exec-owner
  call: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  data: '0xb61d27f60000000000000000000000000b07421b023c66ae59e6e76baf72676fe43ef7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-other
  call: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  data: '0xb61d27f60000000000000000000000000b07421b023c66ae59e6e76baf72676fe43ef7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - what
- id: rotate
  call: '0x01e157e2871f8fc49811c061441bae8e8d213b42'
  fn: transferOwnership(address)()
  args:
  - '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  from: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  is: ''
  says: the owner can hand the account to a new owner
  for:
  - action
- id: validate-sel
  bytecode: '0xde0adab5be2d01a85120734e38c13a4618007465'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-01e157e2-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The proxy runs an unverified implementation shaped like a SimpleAccount. validateUserOp (0x3a871cdd)
    requires the caller to be the entry point 0x5ff1...2789 and recovers the owner''s ECDSA signature over the operation
    hash (OpenZeppelin ECDSA revert strings in the code). execute (0xb61d27f6) accepts the owner or the entry point:
    a call from the owner succeeds, a call from another address reverts with ''account: not Owner or EntryPoint''.
    transferOwnership (0xf2fde38b) is callable by the owner and hands the account to a new owner. INFORMATIONAL
    PQ-19 under signed-shortcut-lost (was LOW); a candidate on bytecode evidence, as the author found and the refuter
    agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block show an entry-point ECDSA path and a direct execute (and transferOwnership) for the owner, so PQ-19 migration-notice at INFORMATIONAL fits; the ERC-1271 question is open, so the card stays a candidate."
  claims: "c578eb99d77597047d39b50a48368c1ccec049ce70a305ad97ca78355883264e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "8ac7d6f0b71c61def043157b5c0e78165fe3e93a8ab95e329baa42f5e5c455f9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "88f4ad0bc61bbb164999a3468e284748606986d2c30b0576eb2a914695fd3f6f"
related: []
---

## What happens

This smart account runs operations sent through the ERC-4337 entry point with its owner's ECDSA signature; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0xde0adab5be2d01a85120734e38c13a4618007465#code) checks user operations from the entry point with ECDSA and lets its owner call execute directly.

## Reviewer notes

### Mechanism

The proxy runs an unverified implementation shaped like a SimpleAccount. validateUserOp (0x3a871cdd) requires the caller to be the entry point 0x5ff1...2789 and recovers the owner's ECDSA signature over the operation hash (OpenZeppelin ECDSA revert strings in the code). execute (0xb61d27f6) accepts the owner or the entry point: a call from the owner succeeds, a call from another address reverts with 'account: not Owner or EntryPoint'. transferOwnership (0xf2fde38b) is callable by the owner and hands the account to a new owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 64 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: not established from the bytecode; judged from the decompiled reading, the recovery goes through the OpenZeppelin ECDSA library.
- Ruled out: a stored signer separate from the owner: the decompiled code reads only the owner slot.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Does isValidSignature (0x1626ba7e) let other contracts rely on the owner's ECDSA signature, and does anything rely on it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
