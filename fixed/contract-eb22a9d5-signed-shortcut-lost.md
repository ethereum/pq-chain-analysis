---
id: contract-eb22a9d5-signed-shortcut-lost
format: 2
title: Hub delegate's signed token path stops for a signer whose account takes code
status: confirmed
severity: INFORMATIONAL
justification: The delegate's ecrecover path is a signed token shortcut; direct token calls stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xeb22a9d52f13d3887e358b4c28ad13ee90d2f0ab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeb22a9d52f13d3887e358b4c28ad13ee90d2f0ab#code
  proxy_of:
  copies: 7
  family: "0x3891d3e632e114d4ea17d70f271d70ab5f3f5e948c2f5d5ae6029c9fae35ed21"
  upgradeable: "no"
  admin: "0x435e0af2fbda6caa6b170d803a5948b2b3573a27"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct token calls once the signer's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0xeb22a9d52f13d3887e358b4c28ad13ee90d2f0ab"
  has: "60015afa"
  says: the delegate code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1, justification, action]
- id: domain-hash
  bytecode: "0xeb22a9d52f13d3887e358b4c28ad13ee90d2f0ab"
  has: "c89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc6"
  says: the code hashes the EIP-712 domain typehash for its signed path
  for: [what, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the delegate's ecrecover call sits in an EIP-712 signed token path (eip712, domain-hash), and plain token calls never reach it"
  claims: "17ae3fff566be8353a48862051422974f7814db5d9f0bd5d505846fb27c59e87"
related: []
---

## What happens

This unverified EIP-7702 delegate is a batch-execution hub: delegated accounts run its code and it executes batches with a fee share. Its one ecrecover use is a signed EIP-712 token path; a signer whose account takes real code loses the signed path. The delegation itself keeps working.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xeb22a9d52f13d3887e358b4c28ad13ee90d2f0ab#code) carries the ecrecover precompile call and the EIP-712 domain typehash.

## Reviewer notes

### Mechanism

The delegate (unverified, 7.3 KB) dispatches a fee-sharing batch executor: NATIVE_TOKEN, HUB, setFeeBps/changeOwner/owner (owner 0x435e0af2fbda6caa6b170d803a5948b2b3573a27), execNonce, onERC721/1155 receivers, and an isDelegatedToHub check that requires the caller's 23-byte delegation indicator to point at the hub itself ("Hub: EOA not delegated to this hub"). Its single ecrecover call (solady's recover helper, ending in 60015afa) sits in a path that hashes the EIP-712 domain typehash and reads balances (0x70a08231) — a permit-shaped signed token path; which token and which entry reaches it were not resolved from the bytecode. Seven accounts ran this delegate at the block; the card stands on the delegate's code, which every delegated account shares. The direct token paths stay for a signer whose account takes code.

### Checks

- Header facts: the delegate address alone in the study's rows; 7 accounts ran its code at block 26,590,000.
- Questions: the token and entry of the signed path, and the list of delegated accounts.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
