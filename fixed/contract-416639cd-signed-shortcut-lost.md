---
id: contract-416639cd-signed-shortcut-lost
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
  address: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  code: bytecode
  code_url: https://etherscan.io/address/0x416639cdb5dcc91a16e3df052a9dacc8a0c77424#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x43608487c8ab5295a2ca76953ad50e87f6a6efd1'
value:
  usd: 9
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  fn: owner()(address)
  is: '0x43608487c8ab5295a2ca76953ad50e87f6a6efd1'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0x43608487c8ab5295a2ca76953ad50e87f6a6efd1'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x43608487c8ab5295a2ca76953ad50e87f6a6efd1'
  is: 0
  says: the owner key has sent no transaction; it is presumed live
  for:
  - notes
- id: ep
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: used
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  fn: getNonce()(uint256)
  is: '2'
  says: the account has run two signed operations
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  is: '5083898334075270'
  says: the account holds about 0.005 ETH
  for:
  - whose
- id: prefix
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 19457468657265756d205369676e6564204d6573736167653a
  says: the code prefixes the hash with the Ethereum signed-message header
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries the ECDSA recovery library's revert strings
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  absent: true
  fn: isValidSignature(bytes32,bytes)
  says: the account's code never asks a signer through ERC-1271
  for:
  - what
- id: nonowner-sig
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416639cdb5dcc91a16e3df052a9dacc8a0c774240000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'validateUserOp, called by the entry point with a valid ECDSA signature of another key, returns 1: the signer
    is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  data: '0xb61d27f600000000000000000000000043608487c8ab5295a2ca76953ad50e87f6a6efd1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x43608487c8ab5295a2ca76953ad50e87f6a6efd1'
  is: 0x
  says: execute runs on a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  data: '0xb61d27f600000000000000000000000043608487c8ab5295a2ca76953ad50e87f6a6efd1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses callers other than the owner and the entry point
  for:
  - evidence-2
  - justification
  - what
- id: no-setter
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  absent: true
  fn: transferOwnership(address)
  says: the account has no transferOwnership function
  for:
  - notes
- id: init-used
  call: '0x416639cdb5dcc91a16e3df052a9dacc8a0c77424'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: allgas
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 019060a0016020604051602081039080840390855afa
  says: the ecrecover staticcall forwards all remaining gas
  for:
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
- who: r-416639cd, the row's refuter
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
    only for the owner''s ECDSA key (no ERC-1271, no transferOwnership, initialize done), but the owner can still
    call execute, executeBatch and upgradeTo directly (owner calls succeed, others revert), so it is signed-shortcut-lost
    (PQ-19), not signer-upgrade-only: moved, as on the filed card simpleaccount-a1a94785. Owner has no code, nonce
    0. Candidate. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count only for the owner's ECDSA key (no ERC-1271, no transferOwnership, initialize done), but the own..."
  claims: "9f5c2842a103fd5123ffd23f03c1d677c7e4386858b58261fa8c829cf2ed264b"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "d2723de6df078c030f9e83b6e27e02307080946173112f16c1f8278b4eb4cbdf"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) recovers an operation's signer with ECDSA and refuses a signer that is not the stored owner.
- Its [execute](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) also runs on a direct call from the owner, and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0xf0bfad0c whose selectors and revert strings match the ERC-4337 v0.6 SimpleAccount sample (validateUserOp 0x3a871cdd, execute, executeBatch with values, upgradeTo, initialize). validateUserOp accepts only the entry point 0x5ff137d4 as caller, prefixes the operation hash with the Ethereum signed-message header, recovers it with ECDSA and returns 1 (signature failure) for a signer other than the stored owner: a valid signature by another key, called from the entry point at the block, returns 1. No ERC-1271 selector is in the code. execute accepts the entry point or the owner as caller: a direct call from the owner succeeds at the block, a call from another address reverts with 'account: not Owner or EntryPoint'. upgradeTo is limited to the owner ('only owner'); there is no function that replaces the owner, and initialize is already used. The owner 0x43608487 has no code and nonce 0 at the block (it has only signed operations, two so far: getNonce is 2); a key that has never sent a transaction is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner keeps control without a signature, since execute accepts the owner as caller (direct-call check); the row's old root issue does not fit.
- Ruled out: rotate-signer-before-migrating: no owner setter; transferOwnership's selector is absent and initialize reverts as already initialized.
- Ruled out: a fixed gas amount for the recovery: the ecrecover staticcall forwards GAS (bytecode ...855afa), all remaining gas.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: copies: the dossier lists none, and this address is in use (entry point nonce 2, holds 0.005 ETH plus a 0.0022 ETH entry point deposit).
- Ruled out: sender-gas-limits: the dossier has no replays for this account; a tight verificationGasLimit in a future signed operation is not shown.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
