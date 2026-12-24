---
id: contract-6b97f4de-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b97f4def0f67d339985f65bc826ddecb8a0bc55#code
  proxy_of: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Owner 0x0f832545 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  fn: owner()(address)
  is: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
  says: the account's single owner key
  for:
  - action
  - what
  - whose
- id: owner-code
  code: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
  is: 0
  says: the owner account has nonce 0
  for:
  - notes
- id: ep
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  - '0'
  is: '1'
  says: one user operation of this account has run through the EntryPoint
  for:
  - what
- id: validate
  selector: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries the ECDSA library''s ''ECDSA: invalid signature'' revert string'
  for:
  - what
- id: direct
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg-owner
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0x0f8325451fb3404a3c9636d7f18f1e437f665662'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - justification
- id: upg-others
  call: '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo is refused to anyone but the owner
  for:
  - action
- id: no1271
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b97f4def0f67d339985f65bc826ddecb8a0bc55'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - what
- id: validate-sel
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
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
- who: r11-6b97f4de, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 account proxy of 0xacc9d9d9 (unverified SimpleAccount-style), in use: user operations
    need the owner''s ECDSA signature, no ERC-1271; the owner keeps direct execute and upgradeTo. PQ-19, INFORMATIONAL
    from HIGH; bytecode, candidate. Same judgment as contract-b6ec4fbe-signed-shortcut-lost. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ECDSA with the owner, no 1271; owner's direct execute and upgradeTo succeed, others revert"
  claims: "eaf8b5008f1d44dd30b7d0e1663a045782e56c333c6969a12e2aafa63fb5986e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "a2316333370e0b61d6fb25f58e2882b0f29eb6e04b639568749b8500e8bd5f15"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x0f832545 signs it with ECDSA, or when the owner calls execute itself. It holds no ETH. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [implementation](https://etherscan.io/address/0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs a SimpleAccount-style implementation (0xacc9d9d9). validateUserOp, called by the EntryPoint 0x5ff137d4, hashes the user operation as an Ethereum signed message, recovers the ECDSA signer (the OpenZeppelin ECDSA revert strings are in the bytecode) and accepts it only if it equals the stored owner. execute accepts a call from the EntryPoint or the owner (others revert 'account: not Owner or EntryPoint'), and upgradeTo is owner-only (others revert 'only owner'). There is no ERC-1271 path. An owner whose account takes real code loses relayed operations but can still call execute and upgrade directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused address: the account is initialized with owner 0x0f832545 and its EntryPoint nonce is 1, so one user operation has run.
- Ruled out: an ERC-1271 path for an owner with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute and upgradeTo directly (both succeed from the owner at the block).
- Ruled out: the owner already having code: it has no code and nonce 0 at the block (presumed live).
- Ruled out: other copies: the filed card contract-b6ec4fbe-signed-shortcut-lost covers another proxy of the same implementation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
