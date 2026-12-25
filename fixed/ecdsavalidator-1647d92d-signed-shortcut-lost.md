---
id: ecdsavalidator-1647d92d-signed-shortcut-lost
format: 2
title: Kernel owner with real code loses signing but still acts by direct call
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can send its own operation after vouching, or call directly.'
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0x1647d92d3c2d2305f3511a732c8183f3ec15a295#code
  copies: 3
  family: af33ec96c5b49f11ad5d7294beb2f5a9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: 'Kernel owners moving to real code: act by direct calls, or have the account set a new owner with enable
  first.'
evidence_level: source
checks:
- id: store
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  file: src/validator/ECDSAValidator.sol
  line: 36
  has: address owner = ecdsaValidatorStorage[_userOp.sender].owner;
  says: validateUserOp reads the owner stored for the operation's account
  for:
  - evidence-1
  - what
  - whose
- id: rec-op
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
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
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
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
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 23
  - 28
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: each account sets its own owner by calling enable
  for:
  - action
  - whose
- id: disable
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 19
  - 21
  has: delete ecdsaValidatorStorage[msg.sender];
  says: each account clears its own stored owner by calling disable
  for:
  - notes
- id: validcaller
  source: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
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
  call: '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  fn: getDefaultValidator()(address)
  is: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  says: a Kernel account has this module as its default validator
  for:
  - evidence-2
- id: owner
  call: '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  is: '0x8bb635933aab6871e76c5991578708d18d6ee4cf'
  says: the owner stored for that account
  for:
  - evidence-2
- id: owner-code
  code: '0x8bb635933aab6871e76c5991578708d18d6ee4cf'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: version
  call: '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  fn: version()(string)
  is: '0.2.1'
  says: the account reports Kernel version 0.2.1 at the block
  for:
  - notes
- id: entrypoint-used
  call: '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: account 0xe20d3d63... trusts EntryPoint v0.6
  for:
  - what
  - justification
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3)
  for:
  - what
  - justification
- id: direct-owner
  call: '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  data: '0x51945447000000000000000000000000e20d3d63c035b8bb066f6694f1d11013ab5cb7dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8bb635933aab6871e76c5991578708d18d6ee4cf'
  is: 0x
  says: the account runs execute when its stored owner calls it directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  data: '0x51945447000000000000000000000000e20d3d63c035b8bb066f6694f1d11013ab5cb7dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x7046c88d'
  says: the same direct call from another sender reverts NotAuthorizedCaller
  for:
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1647d92d3c2d2305f3511a732c8183f3ec15a295'
  is: '0'
  says: the module holds no ETH at the block
  for:
  - notes
- id: bal-account
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc'
  is: '0'
  says: the Kernel account holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - what
  - justification
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-63a6-7260-8aa1-96d139fb2dfa, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and validateSignature recover the stored owner; the account's owner can send its own handleOps to EntryPoint v0.6 and call execute directly, so the card is covered."
  claims: "03d0b60d4d0e299949ca1f5c0f2f30e56afbc3ccf6d61729c3f03a6e9282ba96"
related:
- ecdsavalidator-d9ab5096-signed-shortcut-lost
---

## What happens

This module approves a Kernel account's user operations and signed messages only when ECDSA recovers the owner stored for that account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet vouches first; it can also call its account directly.

## Evidence

- [validateUserOp and validateSignature](https://etherscan.io/address/0x1647d92d3c2d2305f3511a732c8183f3ec15a295#code) accept only when ECDSA recovers the account's stored owner.
- [validCaller](https://etherscan.io/address/0x1647d92d3c2d2305f3511a732c8183f3ec15a295#code) accepts a call from the stored owner; a Kernel account using it runs its owner's direct call and refuses others.

## Reviewer notes

### Mechanism

Each Kernel account calls enable (lines 23-28) to store its owner in ecdsaValidatorStorage[account]; the account can call enable again or disable (lines 19-21) to rotate or remove the signer. validateUserOp (lines 30-44) reads the owner of userOp.sender and accepts when ECDSA.recover of the eth-signed or raw userOpHash equals it; validateSignature (lines 46-57), behind the account's ERC-1271 answer, does the same for msg.sender. validCaller (lines 59-61) returns true when the caller is the account's stored owner; Kernel 0.2.1 account 0xe20d3d63c035b8bb066f6694f1d11013ab5cb7dc, whose default validator is this module and whose owner is the EOA 0x8bb635933aab6871e76c5991578708d18d6ee4cf (no code at the block), runs execute when that owner calls it directly and reverts NotAuthorizedCaller (0x7046c88d) for another sender. Its entryPoint() is EntryPoint v0.6, which takes handleOps from a caller with code (Multicall3). The signed path is live: the module has no pause or window, and the stored owner has no code at the block. So an owner whose account takes real code can send its own operation, its wallet vouches first, and it keeps the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code on the signed path: validateUserOp and validateSignature (lines 30-57) only compare ECDSA recoveries.
- Ruled out: a lock: the owner's direct call to execute succeeds at the block (eth_call from the owner) and needs no signature.
- Ruled out: funds held by the module: it holds no ETH at the block; the Kernel account holds no ETH either.
- Ruled out: a bundler gate: EntryPoint v0.6 takes an empty handleOps from Multicall3, a caller with code; the module's source reads no tx.origin.
- Ruled out: a stored rotate-only signer: the key is each account's own owner, and the owner keeps a direct path, so this is a signed shortcut, not a key the service depends on.
- Ruled out: copies: the row stands for 3 addresses with this code; this card covers this address alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes handleOps from a caller with code, and the module's code never reads the transaction's origin.

### History

- 2026-12-23: scaffolded by tools/copies.py from ecdsavalidator-d9ab5096-signed-shortcut-lost, then rewritten by hand: that card's checks use an account of the parent's module, so this one names an account of its own.
- 2026-12-24: confirmed and corrected for the amended EIP-8151: the copy's own account trusts EntryPoint v0.6, which takes a caller with code, so the owner can send its own operation and vouch; moved to fixed/.
