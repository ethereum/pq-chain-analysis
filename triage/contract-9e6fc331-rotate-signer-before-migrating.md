---
id: contract-9e6fc331-rotate-signer-before-migrating
format: 2
title: Trading executor's signed path compares against its owner key
status: candidate
severity: INFORMATIONAL
justification: The executor verifies its signed path against its stored owner, and the owner re-keys by setOwner before migrating.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9e6fc33145d1dd611184573811f25c0c8e060bd2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9e6fc33145d1dd611184573811f25c0c8e060bd2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x42dc1aa378e5435c7a4107c0917383d84ee68357"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new owner with setOwner before replacing the owner account's code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x9e6fc33145d1dd611184573811f25c0c8e060bd2"
  has: 60015afa
  says: the code calls the ecrecover precompile in the fixed-gas layout the sweep scans for
  for: [what, evidence-1]
- id: trading-shape
  selector: "0x9e6fc33145d1dd611184573811f25c0c8e060bd2"
  fn: swap(uint256,uint256,address,bytes)
  says: the code is a personal trading executor (swap, take, pull, withdraw, opList, balances) with setOwner(address)
  for: [what]
- id: owner
  call: "0x9e6fc33145d1dd611184573811f25c0c8e060bd2"
  fn: owner()(address)
  is: "0x42dc1aa378e5435c7a4107c0917383d84ee68357"
  says: the stored owner at the block
  for: [what, evidence-2]
- id: owner-code
  code: "0x42dc1aa378e5435c7a4107c0917383d84ee68357"
  is: empty
  says: the owner's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L491
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: key-slot
  call: '0x9e6fc33145d1dd611184573811f25c0c8e060bd2'
  data: '0xb6f9de95'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000158'
  says: the fallback refuses a caller that is neither the owner nor a listed operator, with the reason X
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified personal trading executor (swap, take, pull, withdraw over WETH and listed tokens, an operation list and feature flags) recovers signatures with the ecrecover precompile and compares them with its stored owner, a plain key at the block.

## Evidence

- The [code](https://etherscan.io/address/0x9e6fc33145d1dd611184573811f25c0c8e060bd2#code) carries `swap(uint256,uint256,address,bytes)`, `take`, `pull`, `withdraw(uint256)`, `opList(uint256)`, `feature3()` and `setOwner(address)`, with an ecrecover callsite in the scanned layout.
- `owner()` reads 0x42dc1aa3…8357, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x9e6fc33145d1dd611184573811f25c0c8e060bd2)).

## Reviewer notes

### Mechanism

The executor's fallback serves owner and operator calls: setOwner and addOp/removeOp (opList) manage who may call, setKey stores a 32-byte key (slot 4) with which the entry 0xb6f9de95 decodes its targets (a target is the calldata XOR the key; NO_KEY while unset). Inside that entry a signed-order path rebuilds a digest over the contract, the chain, the caller and the order, prefixes it as an eth_sign message, recovers it with ecrecover, refuses a reused digest (slot 2 map, USED), an expired block (OLD) and a caller other than the order's wallet (W1), and compares the signer with a stored address. Which stored address that is was not decoded: the comparison reads a slot taken from the stack. Under EIP-8151 that signer's account taking real code stops the signed path.

### Checks

- eth_getCode at block 26,590,000: 20,638 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- weth() reads the canonical WETH; feature3() reads 1; value $0.
- The entry's caller check is run on the node; the signed-order path comes from the bytecode.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Which stored address the signed-order path compares the recovered signer with (the owner in slot 0 or another value), and whether that path can run at the block (the key in slot 4 and the operator list): a run of the entry with a signed order settles both.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the signed path located inside the owner/operator entry 0xb6f9de95 (eth_sign digest, USED, OLD, W1); the compared slot is not decoded; it stays a candidate.
