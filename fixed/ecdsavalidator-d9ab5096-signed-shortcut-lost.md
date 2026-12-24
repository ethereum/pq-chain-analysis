---
id: ecdsavalidator-d9ab5096-signed-shortcut-lost
format: 2
title: Kernel owner with real code loses signing but still acts by direct call
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code
  copies: 3
  family: af33ec96c5b49f11ad5d7294beb2f5a9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12702
impact: liveness
action: 'Kernel owners moving to real code: act by direct calls, or have the account set a new owner with enable
  first.'
evidence_level: source
checks:
- id: store
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  line: 36
  has: address owner = ecdsaValidatorStorage[_userOp.sender].owner;
  says: validateUserOp reads the owner stored for the operation's account
  for:
  - evidence-1
  - what
  - whose
- id: rec-op
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 38
  - 42
  has: if (owner == ECDSA.recover(hash, _userOp.signature)) {
  says: validateUserOp accepts only when ECDSA recovers that owner
  for:
  - evidence-1
  - what
- id: rec-sig
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 47
  - 54
  has: if (owner == ECDSA.recover(hash, signature)) {
  says: validateSignature accepts only when ECDSA recovers the calling account's owner
  for:
  - evidence-1
  - what
- id: enable
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 23
  - 28
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: each account sets its own owner by calling enable
  for:
  - action
  - whose
- id: validcaller
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  line: 60
  has: return ecdsaValidatorStorage[msg.sender].owner == _caller;
  says: validCaller approves a direct caller that is the account's stored owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: default
  call: '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  fn: getDefaultValidator()(address)
  is: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  says: a Kernel account in use has this module as its default validator
  for:
  - evidence-2
- id: owner
  call: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  is: '0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1'
  says: the owner stored for that account
  for:
  - evidence-2
- id: owner-at-replay
  call: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  at: 26436297
  is: '0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1'
  says: the account's owner just before the replayed transaction is not the replay's signer
  for:
  - notes
- id: direct-owner
  call: '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  data: '0x5194544700000000000000000000000099f1065f0a9b0900e0d27b100b49418028fc420e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1'
  is: 0x
  says: the account runs execute when its stored owner calls it directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  data: '0x5194544700000000000000000000000099f1065f0a9b0900e0d27b100b49418028fc420e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x7046c88d'
  says: the same direct call from another sender reverts NotAuthorizedCaller
  for:
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "account 0x99f1065f..., whose operations this module validates, trusts EntryPoint v0.6"
  for: [what]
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
reviews:
- who: r-d9ab5096, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZeroDev Kernel ECDSAValidator (verified): it accepts a user operation or signature only when ECDSA
    recovers the account''s stored owner, with no ERC-1271 path, while validCaller lets the stored owner call its
    account directly (a live Kernel 0.2.3 account ran its owner''s execute, and another sender was refused). Moved
    from PQ-17 to INFORMATIONAL PQ-19: an owner whose account takes real code loses signing and keeps direct calls.
    This address''s signed-shortcut-lost row is covered by this card. Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed paths compare only ECDSA recoveries (ECDSAValidator.sol:36-57); validCaller (line 60) and the owner's direct execute call (ok, other sender reverts 0x7046c88d) keep the direct path"
  claims: "747173bae47f9fe17cfcfcc244d0636ee067c1ec7517ee14da985e0e8d1da85a"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "137871a56ec0d225d8bfca96fe661d90cf0ee66675c722c0460a45dec3f033a1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d2c440378b1786d99d66f96ed081f15dfc6d8656b9c05dd3409cff9a7da78c81"
related: []
---

## What happens

This module approves a Kernel account's user operations and signed messages only when ECDSA recovers the owner stored for that account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet vouches first; it can also call its account directly.

## Evidence

- [validateUserOp and validateSignature](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accept only when ECDSA recovers the account's stored owner.
- [validCaller](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accepts a call from the stored owner; a Kernel account using it runs its owner's direct call and refuses others.

## Reviewer notes

### Mechanism

Each Kernel account calls enable (lines 23-28) to store its owner in ecdsaValidatorStorage[account]. validateUserOp (lines 30-44) reads the owner of userOp.sender and accepts when ECDSA.recover of the eth-signed or raw userOpHash equals it; validateSignature (lines 46-57), behind the account's ERC-1271 answer, does the same for msg.sender. validCaller (lines 59-61) returns true when the caller is the account's stored owner; Kernel 0.2.3 account 0x99f1065f0a9b0900e0d27b100b49418028fc420e, whose default validator is this module and whose owner is the EOA 0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1, runs execute when that owner calls it directly and reverts NotAuthorizedCaller (0x7046c88d) for another sender. So an owner whose account takes real code loses the signed user operations and ERC-1271 signatures, and keeps the direct call, through which it can also have the account call enable or disable.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code on the signed path: validateUserOp and validateSignature (lines 30-57) only compare ECDSA recoveries.
- Ruled out: a lock: the owner's direct call to execute succeeds at the block (eth_call from the owner) and needs no signature.
- Ruled out: funds held by the module: it holds nothing; the Kernel accounts hold the funds.
- Ruled out: the study's replay 0xa2847d65…: its signer 0x9ef1c5bd… is not the stored owner of that operation's account (0xe7f1e3ff… one block before), so the reverting check is another one in the bundle; not cited.
- Ruled out: a stored rotate-only signer: the key is each account's own owner, and the owner keeps a direct path, so this is a signed shortcut, not a key the service depends on.
- Ruled out: copies: the row stands for 3 addresses with this code; this card covers this address alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
