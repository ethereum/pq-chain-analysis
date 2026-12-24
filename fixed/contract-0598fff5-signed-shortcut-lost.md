---
id: contract-0598fff5-signed-shortcut-lost
format: 2
title: Smart account owner that moves to real code loses signed user operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  code: bytecode
  code_url: https://etherscan.io/address/0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80#code
  proxy_of: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use direct calls, or upgrade the account to code that asks an owner with code through ERC-1271, before the
  owner moves to real code.
evidence_level: bytecode
checks:
- id: validate
  selector: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the account code has the EntryPoint v0.7 validateUserOp function
  for:
  - what
- id: recover
  bytecode: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  has: 5f54610187906001600160a01b03165b6001600160a01b031690565b6001600160a01b03909116036101cf57
  says: validateUserOp compares the recovered address with the owner stored in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account has no ERC-1271 function
  for:
  - action
  - evidence-1
  - what
- id: slot0
  storage: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  slot: '0x0'
  is: '0x000000000000000000000000ccecba2f35bd75ff4b81eef98550106d4ef40e68'
  says: slot 0 holds the owner
  for:
  - what
- id: owner
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  fn: owner()(address)
  is: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  says: the account's owner, whose own wallet it is
  for:
  - evidence-2
  - whose
- id: entrypoint
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account trusts the EntryPoint v0.7
  for:
  - what
- id: owner-code
  code: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - what
- id: exec-owner
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  from: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  data: '0xb61d27f6000000000000000000000000ccecba2f35bd75ff4b81eef98550106d4ef40e68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000ccecba2f35bd75ff4b81eef98550106d4ef40e68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not authorized
  says: execute refuses a caller that is neither the owner nor the EntryPoint
  for:
  - evidence-2
  - justification
  - what
- id: batch-owner
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  from: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  fn: executeBatch(address[],uint256[],bytes[])()
  args:
  - - '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  - - 0
  - - 0x
  is: 0x
  says: the owner can call executeBatch directly
  for:
  - what
- id: upg-owner
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  from: '0xccecba2f35bd75ff4b81eef98550106d4ef40e68'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  - 0x
  is: 0x
  says: the owner can upgrade the account
  for:
  - action
  - evidence-2
- id: upg-other
  call: '0x0598fff55aa87ecca9b72e0e7a6ded33fdc76f80'
  from: '0x000000000000000000000000000000000000dead'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  - 0x
  reverts_with: not owner
  says: only the owner can upgrade
  for:
  - action
  - evidence-2
- id: validate-sel
  bytecode: '0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4'
  has: '19822f7c'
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
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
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
- who: r-0598fff5, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified ERC-4337 smart account behind an EIP-1967 proxy: user operations count only when the
    signature recovers, by ECDSA, to the owner in slot 0, with no ERC-1271 path; the owner (an active account that
    holds an EIP-7702 delegation now) can also call execute, executeBatch and the upgrade directly. Moved from signer-upgrade-only
    (LOW) to signed-shortcut-lost, INFORMATIONAL, PQ-19: nothing forces an upgrade, only the signed shortcut is
    lost if the owner moves to real code. A candidate on bytecode. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at the block: ECDSA-only validateUserOp compares with the slot-0 owner (a 7702-delegated EOA), no 1271; the owner can call execute and upgrade directly"
  claims: "7ad17a68f08db9f48247c31d93b655053251e65d7f9e9b9f7e9973cbf8ecffd0"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "92db29e3abb2926a42a93258993d0710796394cec32ea28e2f6fd1c35f3449fc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "b9e212e5f01ec373f22da247527fa6ab439ba3ed942f932403d60a07fb58c145"
related: []
---

## What happens

This smart account's validation recovers each operation's signature with ecrecover and reverts when nothing is recovered; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- The [account code](https://etherscan.io/address/0x8e0ff846f64b678db8ca74e5eafd4b11f1e2b2b4#code) recovers the signature with ECDSA and compares it with the stored owner; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xccecba2f35bd75ff4b81eef98550106d4ef40e68) can call execute and upgrade the account directly; other callers are refused.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy, read from its bytecode. validateUserOp (0x19822f7c) hashes the user-operation hash with the Ethereum signed-message prefix, recovers it with the precompile (all remaining gas, OpenZeppelin ECDSA, which reverts on a zero result) and compares the result with the owner in slot 0. execute (0xb61d27f6) and executeBatch (0x47e1da2a) accept the EntryPoint v0.7 or the owner as caller ('not authorized' otherwise). upgradeToAndCall (UUPS) requires the owner ('not owner'). Slot 0 is written only by initialize, which the proxy has already run (Initializable slot = 1); no function replaces the owner, an upgrade can. If the owner's account takes real code, recovery returns nothing, validation reverts and the owner's user operations stop; the owner keeps execute, executeBatch and upgradeToAndCall by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (60015afa).
- Ruled out: an unused implementation: this is the proxy, initialized with owner 0xccecba2f35bd75ff4b81eef98550106d4ef40e68.
- Ruled out: a key that already has real code: the owner holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and has sent 297 transactions.
- Ruled out: the stored-key-by-upgrade reading of the old row: the owner keeps the same acts by direct call, so this is a lost signed shortcut, not a key that only an upgrade can replace.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
