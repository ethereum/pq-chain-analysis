---
id: contract-24e2e259-rotate-signer-before-migrating
format: 2
title: Trading-account signatures stop when a stored signer key's account takes code
status: confirmed
severity: INFORMATIONAL
justification: The account's ERC-1271 check trusts a stored signer set; its owner can re-key before a holder migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x24e2e2596213664828128bb4036c5a0b6b271802"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xfb2dc81b39fa7e174c4af2cf969bc8965aa6f2e4a46f73aa53b1caa5a00b9e46.sol
  proxy_of:
  copies: 9
  family: "0x5879688c4a26a2ed982ae5f7952d0bbd8b403309380f6022ed854b2d10ea284b"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace a signer key with the account's setter before its holder's account takes code.
evidence_level: bytecode
checks:
- id: helper-addr
  bytecode: "0x24e2e2596213664828128bb4036c5a0b6b271802"
  has: "3c04183a959bcc35823421c6e0be1783d5b74ce2"
  says: the account's code calls the recovery helper at a fixed address
  for: [what, evidence-1]
- id: helper-ecrecover
  bytecode: "0x3c04183a959bcc35823421c6e0be1783d5b74ce2"
  has: "60015afa"
  says: the helper staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1, evidence-2]
- id: setters
  bytecode: "0x24e2e2596213664828128bb4036c5a0b6b271802"
  has: "d8e13fcd"
  says: the account carries the owner-setter selector 0xd8e13fcd that writes the signer set
  for: [justification, action]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the account routes ERC-1271 recovery through the fixed helper (helper-addr) which ecrecovers (helper-ecrecover); the owner-setter selector d8e13fcd is in the account's code, so a replacement key can be set first"
  claims: "a2658d0130b7f8f63a05a5782e841102ee8d69b4e2611f64f1e45ccd3d03d078"
related: []
---

## What happens

This account's ERC-1271 isValidSignature recovers a signer through a helper contract and accepts it only when the account's stored signer set contains it. A signer key whose holder moves that account to real code stops recovering until the account's owner sets another key.

## Evidence

- The account's [bytecode](https://etherscan.io/address/0x24e2e2596213664828128bb4036c5a0b6b271802#code) calls a fixed recovery helper.
- The [helper](https://etherscan.io/address/0x3c04183a959bcc35823421c6e0be1783d5b74ce2#code) staticcalls the ecrecover precompile.

## Reviewer notes

### Mechanism

A standalone account contract (no proxy), one of nine same-code accounts, each deployed by a Safe through execTransaction (the sample's creation). Its isValidSignature (selector 0x1626ba7e, lines 34-58 of the decompilation) staticcalls the recovery helper 0x3c04183a959bcc35823421c6e0be1783d5b74ce2 (selector 0x97aba7f9), which recovers the signature by delegating the ecrecover precompile (its code carries 60015afa), and accepts the recovered address only against the account's stored signer mapping (the decompiled lookup at storage_map_a; the view getter 0x4fd0faeb answers it). The account's owner functions (0xd8e13fcd, 0xe5993b80 and siblings) write the set; who may call them was not established at the block. The account also exposes balance views (getAvailableBalance, bufferBalance, accountToken) and a permissions registry setter, the shape of a per-user trading account. The scan grouped the nine accounts by the helper's code; each account is its own contract.

### Checks

- Header facts: the family counts 9 accounts using this helper at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: who may change the signer set (the owner functions' guard), and which consumer reads the account's isValidSignature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
