---
id: contract-5651289f-signed-shortcut-lost
format: 2
title: Smart account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5651289f4b55a4e1c813839b09c857f2efc1e2b2#code
  proxy_of: '0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a'
  copies: 650
  family: be19aac4f9101c77c99773eaa29cbf22
  upgradeable: 'yes'
  admin: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
value:
  usd: 1945
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call execute directly, or upgrade to code with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  fn: owner()(address)
  is: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  says: the account's one owner
  for:
  - what
  - whose
- id: owner-code
  code: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: empty
  says: the owner is a plain key account
  for:
  - whose
- id: owner-nonce
  nonce: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  min: 3368
  says: the owner key is live
  for:
  - notes
- id: entrypoint
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts ERC-4337 EntryPoint v0.6
  for:
  - what
- id: validate-sel
  selector: '0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates ERC-4337 user operations
  for:
  - justification
  - what
- id: upgrade-sel
  selector: '0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a'
  fn: upgradeTo(address)
  says: the implementation can be replaced
  for:
  - action
- id: notowner-str
  bytecode: '0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a'
  has: 6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74
  says: execute is gated to the owner or the entry point
  for:
  - evidence-1
- id: exec-owner
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  data: '0xb61d27f6000000000000000000000000c1acf4a7e6198403e0f4f8ac86c145dc50b352e1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-other
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  data: '0xb61d27f6000000000000000000000000c1acf4a7e6198403e0f4f8ac86c145dc50b352e1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: any other caller is refused
  for:
  - evidence-1
  - justification
  - what
- id: exec-all
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  data: '0xb61d27f6000000000000000000000000c1acf4a7e6198403e0f4f8ac86c145dc50b352e10000000000000000000000000000000000000000000000000ef557b97cd4f80000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: 0x
  says: the owner can send the whole ETH balance out by a direct execute
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  is: '1077864140000000000'
  says: the account holds 1.08 ETH
  for:
  - evidence-2
- id: uonce
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  fn: getNonce()(uint256)
  is: '0'
  says: no user operation has run through the entry point
  for:
  - what
- id: uonce-old
  call: '0x5651289f4b55a4e1c813839b09c857f2efc1e2b2'
  fn: getNonce()(uint256)
  is: '0'
  at: 23000000
  says: nor before block 23,000,000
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
- who: r-5651289f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount-style ERC-4337 account proxy (unverified implementation 0x8df6...915a; the reading
    is from selectors): validateUserOp accepts a user operation only on the owner''s ECDSA signature, while the
    owner (a live account) can call execute directly and move out all 1.08 ETH. An owner whose account takes real
    code loses only signed operations: moved from signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL,
    from the old LOW, a candidate on bytecode evidence. The refuter agreed and noted the one soft claim; the reader
    narrowed it: ''no user operation has ever run here'' became ''its entry-point nonce for key 0 is still 0'',
    which is what the checks show. This address only, not its 650 copies.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode carries ECDSA errors and the eth-signed-message prefix with no 1271 selector; owner execute succeeds and others revert on the node, so only the signed userop path is lost"
  claims: "d4c123ef7538967481768ea806c0ddb3ebc76d270135a22e9bf995fc189f2cfd"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "492f1bb288abd5e28be7398f039af264d0400cfafd7259df9dbe00e6653f64c1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "412a7c9b00f33c46a002b047959f0b551517a7135d1c662141bea0226fd87117"
related: []
---

## What happens

This ERC-4337 smart account accepts user operations signed by its one owner key; the owner can also call execute directly. Its entry-point nonce for key 0 is still 0. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [account](https://etherscan.io/address/0x5651289f4b55a4e1c813839b09c857f2efc1e2b2) accepts execute from its owner directly and refuses any other caller but the entry point.
- The [account](https://etherscan.io/address/0x5651289f4b55a4e1c813839b09c857f2efc1e2b2) holds 1.08 ETH, which its owner can move out by a direct execute.

## Reviewer notes

### Mechanism

EIP-1967 proxy to unverified implementation 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a whose selectors match a SimpleAccount-style ERC-4337 account (validateUserOp 0x3a871cdd, execute 0xb61d27f6, owner 0x8da5cb5b, entryPoint 0xb0d691fe, upgradeTo 0x3659cfe6). owner() is a plain EOA (nonce 3368), entryPoint() is EntryPoint v0.6. validateUserOp recovers the signer with ecrecover (staticcalls in the bytecode) and compares with the stored owner (slot 0). execute is gated by 'account: not Owner or EntryPoint': a direct call from the owner succeeds, moving the whole balance included; any other caller reverts. The EntryPoint nonce of the account is 0 at the block and earlier, so the signed path was never used; the account only receives ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 650 addresses run this code.
- Ruled out: signer-upgrade-only (PQ-17): the owner has no setter, but it keeps the full act by direct call to execute, so the migration loses only the signed shortcut.
- Ruled out: fixed gas: no constant gas on the precompile calls seen in the bytecode (GAS opcode before each STATICCALL).
- Ruled out: unused address: the owner is set and live; the account holds ETH that grew from 0.025 ETH at block 23,000,000 to 1.08 ETH.
- Ruled out: the 650 copies are separate accounts with their own owners; not read here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
