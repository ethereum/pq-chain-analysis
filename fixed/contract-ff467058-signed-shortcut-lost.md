---
id: contract-ff467058-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xff46705814968945960cac6943be3b1085801401"
  name:
  project:
  label:
  code: decompiled
  code_url: code/45326b00e19cd60581b67fcb2c6d23e27a1bea07ed98ea430967d0a5ba7f9be4.sol
  proxy_of: "0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a"
  copies: 14
  family: "0x45326b00e19cd60581b67fcb2c6d23e27a1bea07ed98ea430967d0a5ba7f9be4"
  upgradeable: "yes"
  admin: "0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1"
value:
  usd: 39
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call execute directly, or upgrade to logic with another owner, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: "0xff46705814968945960cac6943be3b1085801401"
  fn: owner()(address)
  is: "0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1"
  says: the account's owner
  for:
  - admin
  - justification
  - what
  - whose
- id: owner-code
  code: "0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1"
  is: empty
  says: the owner has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1"
  is: 3451
  says: 'the owner has sent 3,451 transactions: a live account'
  for:
  - notes
- id: entrypoint
  call: "0xff46705814968945960cac6943be3b1085801401"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: the account trusts EntryPoint v0.6
  for:
  - what
- id: no-1271
  bytecode: "0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a"
  has: "1626ba7e"
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: execute-str
  bytecode: "0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a"
  has: "6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74"
  says: the runtime code holds the revert text of execute's caller check
  for:
  - evidence-2
  - what
- id: exec-owner
  call: "0xff46705814968945960cac6943be3b1085801401"
  data: "0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1"
  is: 0x
  says: the owner can call execute directly and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: "0xff46705814968945960cac6943be3b1085801401"
  data: "0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "account: not Owner or EntryPoint"
  says: another address cannot call execute
  for:
  - evidence-2
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xff46705814968945960cac6943be3b1085801401"
  is: "27741492281430083"
  says: the account holds 0.0277 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; direct calls are unaffected
  for:
  - action
  - justification
  - what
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
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount clone: validateUserOp recovers the owner by ECDSA with no ERC-1271 selector; execute passes for the owner and reverts for others on chain."
  claims: "e8403223396918bc47089b57194f1d844532f15cb18f863cb9706d1dc01156b4"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the signature and compares it with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "441213374be2e3724f89c6033c09634b0b424316f4e239c0ae6d9e2e6cbeee42"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "75920d366e81b4d384b00c8db150dc0094247a6ad7df41f8bad1ef8c059cdd6b"
related: []
---

## What happens

This account runs user operations signed by its owner with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- No ERC-1271 selector exists anywhere in the [implementation](code/45326b00e19cd60581b67fcb2c6d23e27a1bea07ed98ea430967d0a5ba7f9be4.sol), so a signer with code is never asked to answer for itself.
- [execute](code/45326b00e19cd60581b67fcb2c6d23e27a1bea07ed98ea430967d0a5ba7f9be4.sol) accepts a direct call from the owner, confirmed on chain; another address cannot call it.
- The [account](https://etherscan.io/address/0xff46705814968945960cac6943be3b1085801401) holds 0.0277 ETH.

## Reviewer notes

### Mechanism

The address is a 170-byte ERC-1967 proxy of an unverified implementation (0x8df6...915a), decompiled with a disassembler, whose embedded strings match the eth-infinitism SimpleAccount library exactly ("account: not Owner or EntryPoint", "account: not from EntryPoint", ECDSA and UUPS error strings). validateUserOp accepts only the EntryPoint (0x5ff1...2789) as caller and rejects a user operation unless ECDSA recovers the stored owner; no ERC-1271 call exists on that path. execute and executeBatch each revert with "account: not Owner or EntryPoint" for any other caller, which on chain passes for the owner itself and reverts for an unrelated address: the owner can move the account's funds with a plain transaction, with no signature at all. The owner has no code and 3,451 transactions. initialize sets the owner once and reverts if called again; the only way to change it is an owner-gated upgrade to new logic, which itself needs the owner to act (directly, as shown).

### Checks

- Header facts: this address alone, at block 26,590,000; 14 addresses run this code, each its own account with its own owner, sharing this same implementation.
- Ruled out: an ERC-1271 or code-first path for an owner with code: no such selector exists in the implementation.
- Ruled out: a stored-key notice with no direct call (PQ-17): execute accepts the owner's plain call, confirmed on chain for this account; the signed path is a lost shortcut, not the only way in.
- Ruled out: an own-key reading (PQ-20): the compared value is a separately stored owner address, not the address the code runs at.
- Ruled out: per-account variance: execute's caller check is part of the shared implementation, identical for every account of this family; only the stored owner address differs per account.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
