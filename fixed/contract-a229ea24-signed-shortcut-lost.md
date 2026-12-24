---
id: contract-a229ea24-signed-shortcut-lost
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
  address: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  code: bytecode
  code_url: https://etherscan.io/address/0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73#code
  proxy_of: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  copies: 6
  family: 714345f8c167b532d97072bf9955f0c0
  upgradeable: 'yes'
  admin: '0xa6f63815959a3b716a7e966e3e53c2ba9f9aa573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Owner 0xa6f63815 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008912541af92f959dddc88a01d20187d55b74e6dc'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  fn: owner()(address)
  is: '0xa6f63815959a3b716a7e966e3e53c2ba9f9aa573'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xa6f63815959a3b716a7e966e3e53c2ba9f9aa573'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa6f63815959a3b716a7e966e3e53c2ba9f9aa573'
  is: 10
  says: the owner account has nonce 10
  for:
  - notes
- id: ep
  call: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: validate
  selector: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6f63815959a3b716a7e966e3e53c2ba9f9aa573'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded (owner-gated in SimpleAccount)
  for:
  - action
- id: no1271
  bytecode: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa229ea24563a02ee7e02a6da9e24bd3c6ced8e73'
  is: '0'
  says: the account's ETH at the block
  for:
  - notes
- id: validate-sel
  bytecode: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  has: '19822f7c'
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
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a229ea24, the row's refuter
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
    smart account runs a user operation when owner 0xa6f63815 signs it with ECDSA, or when the owner calls execute
    itself. If the owner''s account takes real code, signed operations stop and direct calls still work; an EIP-7702
    delegation keeps both. Owner 0xa6f63815 should call execute directly, or upgrade the account, before moving
    its own account to INFORMATIONAL PQ-19 (candidate), moved from the old LOW entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "8f46dcb20b9208f96471ce48b871639d1f7caee4b677a296d78cb3d99880f534"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "5addf03474e7d61bcd9298b9ccf64f854469b9392e60e31d54c15286e4c9bdb0"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xa6f63815 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x8912541af92f959dddc88a01d20187d55b74e6dc#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation. validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and accepts it only if it equals the stored owner. execute and executeBatch accept a call from the EntryPoint or from the owner directly, and the upgrade is owner-gated. With no ERC-1271 path, an owner whose account has real code loses relayed operations but can still call execute and upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute and upgrade directly.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
