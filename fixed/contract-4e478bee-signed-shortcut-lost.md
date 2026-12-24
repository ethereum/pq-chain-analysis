---
id: contract-4e478bee-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e478bee241959cd09fa559961d01c41260ff0e6#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3871d07d42e0d3cfd9b4f966e736c7ad8149e8e2'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 61178d9050565b60005462010000900473ffffffffffffffffffffffffffffffffffffffff9081169116146113755760019150
  says: after recovering the signer, validation compares it with the owner in slot 0 and returns 1 (failed) when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the operation hash is signed as an Ethereum signed message, the ECDSA scheme
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 6020604051602081039080840390855afa
  says: the recovery's staticcall forwards all remaining gas
  for:
  - notes
- id: direct
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278916148061144b575060005462010000900473ffffffffffffffffffffffffffffffffffffffff163314
  says: execute's guard accepts the caller when it is the entry point or the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-msg
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74
  says: 'the guard''s revert reason is ''account: not Owner or EntryPoint'''
  for:
  - notes
- id: no1271
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 1626ba7e
  absent: true
  says: the code never asks isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no1271legacy
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: impl
  storage: '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs the implementation 0xf0bfad0c
  for:
  - notes
- id: owner
  call: '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  fn: owner()(address)
  is: '0x3871d07d42e0d3cfd9b4f966e736c7ad8149e8e2'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - whose
- id: ownercode
  code: '0x3871d07d42e0d3cfd9b4f966e736c7ad8149e8e2'
  is: empty
  says: the owner has no code at the block
  for:
  - whose
- id: ownernonce
  nonce: '0x3871d07d42e0d3cfd9b4f966e736c7ad8149e8e2'
  is: 0
  says: the owner key has never sent a transaction itself
  for:
  - notes
- id: ep
  call: '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  - 0
  is: 2
  says: the account has run two operations through the entry point
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  is: 14160243074191071
  says: the account has about 0.0142 ETH deposited at the entry point
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e478bee241959cd09fa559961d01c41260ff0e6'
  is: 794218580639300
  says: the account holds about 0.00079 ETH
  for:
  - notes
- id: validate-sel
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4e478bee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count
    only for the owner''s ECDSA key (a valid signature from another key returns 1; no ERC-1271; no owner setter,
    initialize locked), but the owner can still call execute and upgradeTo directly (owner calls succeed, others
    revert), so it is signed-shortcut-lost (PQ-19), not signer-upgrade-only: moved, as on the filed card simpleaccount-a1a94785.
    Recovery forwards all gas. Candidate. INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count only for the owner's ECDSA key (a valid signature from another key returns 1; no ERC-1271; no ow..."
  claims: "8591114d9dd68e098c5183a6daf4b96facf1b6ba4b4b65f032a7643eea2f4ab9"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "43f244bc927e9aa905ba85fa148cb280684efc17db803e0626cfb8c6ffcb3ac3"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [Its code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) recovers an operation's signer with ECDSA and accepts it only if it is the stored owner.
- [execute](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) also accepts a direct call from the owner, beside the entry point.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0xf0bfad0c whose bytecode matches eth-infinitism SimpleAccount for EntryPoint v0.6 (selectors validateUserOp 0x3a871cdd, execute, executeBatch with values, upgradeTo, upgradeToAndCall, initialize; owner in slot 0 shifted by 16 bits). Signature validation hashes with the Ethereum signed message prefix, recovers with a staticcall to the precompile that forwards all gas, compares the result with the stored owner and returns 1 (SIG_VALIDATION_FAILED) otherwise; the bytecode holds no isValidSignature selector, so an owner with code is never asked. execute and executeBatch pass a guard that accepts msg.sender equal to the entry point or the owner ('account: not Owner or EntryPoint'), so the owner can act by a direct call. Upgrades and withdrawDepositTo accept the owner or the account itself ('only owner'). No function other than an upgrade replaces the owner. At the block the owner is an EOA with no code, the entry point nonce of key 0 is 2, the account holds about 0.00079 ETH and has about 0.0142 ETH deposited at the entry point.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner keeps control without a signature, since execute accepts the owner as caller (bytecode guard checked as 'direct').
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the bytecode (checks 'no1271', 'no1271legacy').
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards gas() (check 'allgas').
- Ruled out: a closed or dormant path: validateUserOp has no pause or flag; the account ran two operations through the entry point (check 'epnonce').
- Ruled out: the owner already has real code: no code at the block, and its own nonce is 0, so it has only signed operations, never sent a transaction (checks 'ownercode', 'ownernonce').
- Ruled out: a family card: eight other proxies of the same implementation are separate rows of this lane (0x416639cd, 0x68100aa3, 0x9b89b4d4, 0x99621697, 0x5099a020, 0x2c5ebb3c, 0xc20cd700, 0x6c9d69ef); each wallet is its own card.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
