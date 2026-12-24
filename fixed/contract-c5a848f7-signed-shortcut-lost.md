---
id: contract-c5a848f7-signed-shortcut-lost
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
  address: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  code: bytecode
  code_url: https://etherscan.io/address/0xc5a848f752a35e81b15227af6223c5b41ba07adf#code
  proxy_of: '0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec'
  copies: 5
  family: fb32c3b54373b65b20fdfeb35a03a3ea
  upgradeable: 'yes'
  admin: '0x66042a19412e7cde50f7b87743d5871c583502a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Owner 0x66042a19 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000091b5ac16eaa3327cfe98de10c9a9b58b934414ec'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  fn: owner()(address)
  is: '0x66042a19412e7cde50f7b87743d5871c583502a5'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x66042a19412e7cde50f7b87743d5871c583502a5'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x66042a19412e7cde50f7b87743d5871c583502a5'
  is: 0
  says: the owner account has nonce 0
  for:
  - notes
- id: ep
  call: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: validate
  selector: '0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x66042a19412e7cde50f7b87743d5871c583502a5'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded (owner-gated in SimpleAccount)
  for:
  - action
- id: no1271
  bytecode: '0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5a848f752a35e81b15227af6223c5b41ba07adf'
  is: '87133925'
  says: the account's ETH at the block
  for:
  - notes
- id: validate-sel
  bytecode: '0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec'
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c5a848f7, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account owner with real code loses signed operations, keeps direct execute. This ERC-4337
    smart account runs a user operation when owner 0x66042a19 signs it with ECDSA, or when the owner calls execute
    itself. If the owner''s account takes real code, signed operations stop and direct calls still work; an EIP-7702
    delegation keeps both. Owner 0x66042a19 should call execute directly, or upgrade the account, before moving
    its own account to INFORMATIONAL PQ-19 (candidate), moved from the old LOW entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "260e3ee82eca212e28f91955417a8b1142c466a4206643ba7b46122e423636ad"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "6bc6b113965c0c9be28af43b1b6981564768aeac7cf8fac13a6c75e226e72a7d"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x66042a19 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x91b5ac16eaa3327cfe98de10c9a9b58b934414ec#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation. validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and accepts it only if it equals the stored owner. execute and executeBatch accept a call from the EntryPoint or from the owner directly, and the upgrade is owner-gated. With no ERC-1271 path, an owner whose account has real code loses relayed operations but can still call execute and upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute and upgrade directly.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
