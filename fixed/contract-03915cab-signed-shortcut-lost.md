---
id: contract-03915cab-signed-shortcut-lost
format: 2
title: Owner moving to real code loses this account's signed operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  code: bytecode
  code_url: https://etherscan.io/address/0x03915cab1e7a833342039c72af03a2df2d71d7a6#code
  proxy_of: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  copies: 6
  family: 38344ceaf5c037b68fa5defbf4235623
  upgradeable: 'yes'
  admin: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
value:
  usd: 136
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Direct calls from the owner keep working after it migrates; to keep user operations, first upgrade the account
  with upgradeTo.
evidence_level: bytecode
checks:
- id: owner
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  fn: owner()(address)
  is: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
  says: the account's owner is 0x8e204e94
  for:
  - what
  - whose
- id: slot0
  storage: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  slot: 0
  is: '0x000000000000000000008e204e94b1ec815000d3e55facdbba7558e01a140001'
  says: storage slot 0 holds the owner next to the initialized flag
  for:
  - evidence-1
  - what
- id: ownercode
  code: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
  is: empty
  says: the owner is an account without code
  for:
  - what
  - whose
- id: ownernonce
  nonce: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - what
- id: getnonce
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  fn: getNonce()(uint256)
  is: 3
  says: the entry point counts three user operations of this account (nonce key 0)
  for:
  - what
- id: entry
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account trusts EntryPoint 0x5ff137d4 for user operations
  for:
  - what
- id: b-userop
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  has: 6111ec9050565b60005462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461156c57600191505061056556
  says: validateUserOp compares the recovered address with the owner in slot 0 and returns 1 (signature failure)
    when they differ
  for:
  - evidence-1
  - justification
  - what
- id: b-isvalid
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  has: 6111ec565b60005462010000900473ffffffffffffffffffffffffffffffffffffffff9081169116146105f557507fffffffff000000000000000000000000000000000000000000000000000000009050610565565b507f1626ba7e
  says: isValidSignature returns 0x1626ba7e only when the recovered address equals the owner in slot 0, else 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: b-ecrec
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: b-exec
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161480611642575060005462010000900473ffffffffffffffffffffffffffffffffffffffff1633145b6114bb
  says: the execute guard accepts msg.sender equal to the entry point or to the owner in slot 0
  for:
  - action
  - evidence-2
  - what
- id: b-upg
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
  has: 5b60005462010000900473ffffffffffffffffffffffffffffffffffffffff1633148061175057503330145b6114bb
  says: the upgrade guard accepts the owner or the account itself
  for:
  - action
- id: exec-owner
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  from: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
  data: '0xb61d27f60000000000000000000000008e204e94b1ec815000d3e55facdbba7558e01a14000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute(owner, 0, empty) called by the owner itself succeeds without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f60000000000000000000000008e204e94b1ec815000d3e55facdbba7558e01a14000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: the same call from another address reverts
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0x03915cab1e7a833342039c72af03a2df2d71d7a6'
  from: '0x8e204e94b1ec815000d3e55facdbba7558e01a14'
  data: '0x3659cfe6000000000000000000000000153a2c464916d604e5fa1c6eca72de4f98cd581e'
  is: 0x
  says: the owner can replace the account's code with upgradeTo
  for:
  - action
- id: validate-sel
  bytecode: '0x153a2c464916d604e5fa1c6eca72de4f98cd581e'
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
reviews:
- who: r-03915cab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it tells the owner to make a direct call before migrating, which nothing requires; it
    should say the owner keeps execute after migrating, and must first upgrade the account (upgradeTo, owner-only)
    if it wants user operations or ERC-1271 signatures to keep working (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: this ERC-4337 account compares the recovered address with the owner
    in slot 0 (no ERC-1271 call), so an owner with real code loses user operations and ERC-1271 approvals but keeps
    direct execute; the earlier removal read another template. Refuter objected to the action; the reader rewrote
    it to say direct calls keep working and that keeping user operations needs an upgradeTo first. INFORMATIONAL
    PQ-19; candidate because judged from bytecode.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: b-userop/b-isvalid show ECDSA vs slot-0 owner with no ERC-1271; b-exec and exec-owner/exec-other show the owner's direct execute stays open, as PQ-19 says; no other finding"
  claims: "204140b82143d21e11c7d4587e354a8b94ebff61dfbafd5210cb28f4919af0ee"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "51a2aea3017e4db1a35537e1f9db2274cd51f210ebf0dfb28826eacd4d2a0e60"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "89a572e06cc4bce677b047ce251b05a8532d57a408ed866a58f0310c15efb5ca"
related: []
---

## What happens

This account runs user operations only if ECDSA recovers its stored owner key; the owner can also call it directly. It is idle: no transaction in 90 days. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [validateUserOp and isValidSignature](https://etherscan.io/address/0x153a2c464916d604e5fa1c6eca72de4f98cd581e#code) recover the signer with ECDSA and compare it with the owner kept in storage.
- [execute](https://etherscan.io/address/0x03915cab1e7a833342039c72af03a2df2d71d7a6#code) takes calls from the owner or the entry point: a call from the owner succeeds, one from another address reverts.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode of the implementation behind this EIP-1967 proxy. It is an ERC-4337 account for EntryPoint 0x5ff137d4 with an owner packed in storage slot 0 (after the initializer flags). validateUserOp (only from the entry point) hashes the user operation hash with the eth_sign prefix, recovers the signer through a library routine that calls the recovery precompile with all remaining gas, and returns 1 (signature failure) unless the recovered address equals the owner. isValidSignature does the same and returns 0x1626ba7e on a match, else 0xffffffff. Neither asks the owner through ERC-1271. execute and executeBatch accept msg.sender equal to the entry point or to the owner, so the owner can act without a signature by calling the account. upgradeTo and upgradeToAndCall accept the owner or the account itself; there is no function that replaces the owner, which only new code could change. Under EIP-8151 a recovery of an owner whose account has real code returns nothing, so user operations and ERC-1271 approvals stop, while direct calls from the owner keep working. At the block the owner is an account without code that has sent no transaction, and the entry point nonce of the account (key 0) is 3.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the code makes three static calls, to the entry point (balanceOf for getDeposit), to a new implementation (proxiableUUID) and to the recovery precompile; none goes to the owner.
- Ruled out: the earlier removal, which read another template (an account that checks its owner with SignatureChecker): this code compares the recovered address with the stored owner directly.
- Ruled out: the row's root issue (a stored key to rotate): there is no setter for the owner, and the owner keeps every act of the account by calling execute or executeBatch directly, so the loss is the signed shortcut only.
- Ruled out: a gas amount fixed in the code: the call to the recovery precompile forwards all gas (GAS before STATICCALL).
- Ruled out: an implementation not in use: this is the proxy itself, initialized with its owner, with entry point nonce 3.
- Ruled out: a sender gas limit failing under the change: the dossier lists no replays and no transaction in the last 90 days.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
