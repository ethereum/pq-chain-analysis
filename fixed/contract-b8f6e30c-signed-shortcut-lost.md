---
id: contract-b8f6e30c-signed-shortcut-lost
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
  address: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8f6e30c84daed5043cb070de8997fc1af8e95ed#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 10
  family: c5d4e50f7583b149fa5de4c8f05e7854
  upgradeable: 'yes'
  admin: '0xc370c60fb3c775dd608dc309a6186a1c2e2b39e9'
value:
  usd: 259
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs the implementation 0xf0bfad0c
  for:
  - notes
- id: init
  storage: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  slot: '0x0'
  is: '0x00000000000000000000c370c60fb3c775dd608dc309a6186a1c2e2b39e90001'
  says: the account is initialized and slot 0 holds the owner 0xc370c60f
  for:
  - notes
- id: owner
  call: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  fn: owner()(address)
  is: '0xc370c60fb3c775dd608dc309a6186a1c2e2b39e9'
  says: the account's owner is one key at the block
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0xc370c60fb3c775dd608dc309a6186a1c2e2b39e9'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xc370c60fb3c775dd608dc309a6186a1c2e2b39e9'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: ep
  call: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: validate
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code has the v0.6 validateUserOp function
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code recovers signatures with OpenZeppelin ECDSA (''ECDSA: invalid signature'')'
  for:
  - evidence-1
  - justification
  - what
- id: recgas
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call passes all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: no1271
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - notes
- id: execute
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: execute(address,uint256,bytes)
  says: the code has an execute function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74
  says: 'execute admits only the owner or the entry point (''account: not Owner or EntryPoint'')'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: upgradeTo(address)
  says: the code can be replaced by upgradeTo
  for:
  - notes
- id: onlyowner
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 6f6e6c79206f776e6572
  says: owner-only functions revert with 'only owner'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  is: '143442855738087475'
  says: the account holds about 0.143 ETH
  for:
  - whose
- id: deploy
  tx: '0xf1a930358518006bdb486e9c5c9d698bad652604beaf9bf8af0eb9db29f90f31'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the account's first operation went through the entry point and succeeded
  for:
  - evidence-3
- id: initlog
  logs: '0xb8f6e30c84daed5043cb070de8997fc1af8e95ed'
  topic: '0x47e55c76e7a6f1fd8996a1da8008c1ea29699cca35e7bcd057f2dec313b6e5de'
  from: 20074248
  to: 20074248
  has: c370c60fb3c775dd608dc309a6186a1c2e2b39e9
  says: the account was initialized with owner 0xc370c60f in that block
  for:
  - evidence-3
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
reviews:
- who: r-b8f6e30c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): one owner 0xc370c60f
    (no code), ECDSA only, no ERC-1271, no owner setter; the owner can call execute directly, so it is signed-shortcut-lost
    (PQ-19): moved, as on simpleaccount-a1a94785. Richest of the family''s proxy rows in the lane. Candidate. INFORMATIONAL.
    Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): one owner 0xc370c60f (no code), ECDSA only, no ERC-1271, no owner setter; the owner can call execute directly, so it is ..."
  claims: "afb18ba6aef85477b3613fdf058bba976bd26b137818f5d35864cef627268c13"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "d9949d92017e1f4d7e327d258ce56505013a8a6c5fc2397ff4072370998ce5ef"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) checks a signed operation with ECDSA and has no other way to ask the owner.
- The same [code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) lets execute be called by the entry point or by the owner directly.
- Its [first operation](https://etherscan.io/tx/0xf1a930358518006bdb486e9c5c9d698bad652604beaf9bf8af0eb9db29f90f31) deployed it through the entry point and set the owner.

## Reviewer notes

### Mechanism

EIP-1967 proxy to an unverified implementation whose bytecode matches the ERC-4337 SimpleAccount sample for entry point v0.6 (selectors validateUserOp 0x3a871cdd, execute 0xb61d27f6, upgradeTo 0x3659cfe6, entryPoint returning 0x5ff137d4). validateUserOp accepts calls only from the entry point and recovers the operation's signature with OpenZeppelin ECDSA (its revert strings are in the code), comparing it with the owner stored in slot 0. execute and executeBatch revert with 'account: not Owner or EntryPoint' unless the caller is the entry point or the owner, so the owner acts directly without a signature. upgradeTo and withdrawDepositTo are owner-or-self ('only owner'). The owner 0xc370c60f has no code and nonce 0 at the block: it acts only by signed operations so far. The account was initialized (slot 0) and holds 0.143 ETH plus a 0.0134 ETH entry point deposit. The signed path is open: no pause or other guard besides the entry point's nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: signer-upgrade-only: the owner keeps control without a signature, since execute accepts the owner as caller ('account: not Owner or EntryPoint' check), so the lost path is only the signed one.
- Ruled out: rotate-signer-before-migrating: no function replaces the owner; initialize is spent (slot 0 holds the initialized flag), and only upgradeTo by the owner or the account itself could change the logic.
- Ruled out: a fixed gas amount for the recovery: the ecrecover call forwards all gas (GAS before STATICCALL in the bytecode).
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: the owner already has code: it has none and nonce 0 at the block.
- Ruled out: other copies of this code in the same lane, each with its own row: 0x416639cd, 0x68100aa3, 0x9b89b4d4, 0x99621697, 0x5099a020, 0x4e478bee, 0x2c5ebb3c, 0xc20cd700, 0x6c9d69ef; this address holds the most of the family.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
