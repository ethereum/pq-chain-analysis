---
id: contract-9a9477d6-signed-shortcut-lost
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
  address: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a9477d6bc563ba2b1182b488213b14e5ba3915a#code
  proxy_of: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Owner 0xb3b1f3bb should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  says: the account runs this implementation
  for:
  - proxy_of
- id: owner
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  fn: owner()(address)
  is: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
  says: the account's single owner key
  for:
  - action
  - admin
  - what
  - whose
- id: ownercode
  code: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
  is: 0
  says: the owner account has sent no transaction
  for:
  - notes
- id: ep
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - what
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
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
- id: badsig
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000009a9477d6bc563ba2b1182b488213b14e5ba3915a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041729f4d49c86c4c135ba2647806a92b1f99aa77edde9adc4ebd91b8b7435f9e1e2e2ab5f4d6acc7128fc32918ec95b88c9e8258fff7e62d93fd472309664e6cad1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed with ECDSA by a key other than the owner returns validation failure
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has an upgrade function
  for:
  - upgradeable
- id: upgown
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  data: '0x4f1ef286000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb3b1f3bbc9e5da259dc207e2d5ed39d29e4f380f'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - admin
  - justification
  - upgradeable
- id: upgother
  call: '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  data: '0x4f1ef286000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: nobody but the owner can upgrade
  for:
  - admin
  - upgradeable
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
  - '0x9a9477d6bc563ba2b1182b488213b14e5ba3915a'
  is: '0'
  says: the account holds no ETH at the block
  for:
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r11-9a9477d6, the row's refuter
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
    need the owner''s ECDSA signature, no ERC-1271; the owner keeps direct execute and upgrade. PQ-19, INFORMATIONAL
    from HIGH; bytecode, candidate. Same judgment as contract-b6ec4fbe-signed-shortcut-lost. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ECDSA with the owner, no 1271; owner's direct execute and upgrade succeed, others revert"
  claims: "0664b82d9b6f077b40030464c1cbe64cfacfce72854554b194a5d91d444e2161"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "82894b87e6717a88c09bdd53f161681375bb41d7f08abe8fb8aa132c3ca5b485"
related: []
---

## What happens

This ERC-4337 smart account, empty at the block, runs a user operation when owner 0xb3b1f3bb signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [implementation](https://etherscan.io/address/0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4#code) refuses a user operation signed by another key, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs an unverified SimpleAccount-style implementation (EntryPoint v0.6). validateUserOp, callable by the EntryPoint, recovers the ECDSA signer of the user operation hash and returns validation failure (1) when it is not the stored owner, as a simulated call with another key's signature shows. execute accepts a call from the EntryPoint or the owner, and upgradeToAndCall accepts only the owner. The implementation has no ERC-1271 selector, so an owner whose account has real code loses relayed operations but still calls execute and upgradeToAndCall directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a locked account: the owner calls execute and upgradeToAndCall directly at the block (simulated calls return without error).
- Ruled out: an ERC-1271 path for an owner with code: 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: an unused address: the account is initialized (owner set) and the EntryPoint nonce shows one user operation ran.
- Ruled out: other copies: 0xb6ec4fbe runs the same implementation and has its own card; this card covers this address only.
- Ruled out: the owner key: it has no code and nonce 0 at the block, so it is presumed live; it has never sent a transaction itself.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
