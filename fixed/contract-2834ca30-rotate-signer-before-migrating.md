---
id: contract-2834ca30-rotate-signer-before-migrating
format: 2
title: Liquidity hook's signed passes verify against its stored pass signer
status: confirmed
severity: INFORMATIONAL
justification: Signed passes verify against the stored pass signer, which the owner can replace with setPassSigner before it migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2834ca30bc8b6767544d799751edda218e50bacc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2834ca30bc8b6767544d799751edda218e50bacc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x41a8d4ec910311b3eb0a5255745db9b7c0215572"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the pass signer's account migrates, the owner sets a new pass signer with setPassSigner.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x2834ca30bc8b6767544d799751edda218e50bacc"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: hook-shape
  selector: "0x2834ca30bc8b6767544d799751edda218e50bacc"
  fn: beforeAddLiquidity(address,(address,address,uint24,int24,address),(int24,int24,int256,bytes32),bytes)
  says: the code is a Uniswap v4 hook (before/after liquidity hooks, donate, poolKey, HookNotImplemented) with an owner and a treasury
  for: [what]
- id: owner
  call: "0x2834ca30bc8b6767544d799751edda218e50bacc"
  fn: owner()(address)
  is: "0x41a8d4ec910311b3eb0a5255745db9b7c0215572"
  says: the stored owner at the block, which also reads as the treasury
  for: [what, evidence-2]
- id: owner-code
  code: "0x41a8d4ec910311b3eb0a5255745db9b7c0215572"
  is: empty
  says: the owner's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L493
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: pass-signer
  call: '0x2834ca30bc8b6767544d799751edda218e50bacc'
  fn: passSigner()(address)
  is: '0x8616e041b4bb252bbd8b7706fc2662ce29450543'
  says: the stored pass signer at the block is 0x8616e041
  for: [what, evidence-2]
- id: pass-signer-code
  code: '0x8616e041b4bb252bbd8b7706fc2662ce29450543'
  is: empty
  says: the pass signer's account is a plain key today, so it still signs
  for: [justification]
- id: pass-compare
  bytecode: '0x2834ca30bc8b6767544d799751edda218e50bacc'
  has: '600d546001600160a01b03838116911614'
  says: the recovered signer is compared with slot 0x0d, the value passSigner() returns
  for: [what, evidence-1]
- id: set-pass-owner-only
  call: '0x2834ca30bc8b6767544d799751edda218e50bacc'
  fn: setPassSigner(address)()
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone but the owner is refused by setPassSigner (OwnableUnauthorizedAccount)
  for: [justification, action]
- id: set-pass-owner
  call: '0x2834ca30bc8b6767544d799751edda218e50bacc'
  fn: setPassSigner(address)()
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x41a8d4ec910311b3eb0a5255745db9b7c0215572'
  is: []
  says: the owner can replace the pass signer
  for: [justification, action]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: passSigner (slot 0x0d) is the compared key (pass-compare), a plain key at the block; setPassSigner runs for the owner and refuses others"
  claims: "baa7241b63d625e22a85fa66b1307cedd359b7688729a70501a82523b304bf9e"
related: []
---

## What happens

An unverified Uniswap v4 hook checks signed passes, recovered with ecrecover, against a stored pass signer. If that key's account takes real code, passes stop verifying until the owner sets another pass signer.

## Evidence

- The [code](https://etherscan.io/address/0x2834ca30bc8b6767544d799751edda218e50bacc#code) recovers a pass signature with ecrecover and compares it with the stored passSigner (slot 0x0d), which setPassSigner replaces for the owner only.
- `passSigner()` reads 0x8616e041…0543, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x2834ca30bc8b6767544d799751edda218e50bacc)).

## Reviewer notes

### Mechanism

The hook's beforeInitialize, callable only by the PoolManager 0x000000000004444c, checks a signed pass when its constant pass flag is set (it is). The check decodes a deadline and v, r, s, builds the pass digest, recovers it with ecrecover and requires the deadline unpassed and the signer equal to passSigner (slot 0x0d). A second internal path runs the same check before it credits a top-up (topUpOf, slot 0x0e) after a call to 0x89a5535b. setPassSigner (0x8a66e7e8) is owner-only (OwnableUnauthorizedAccount otherwise); the owner 0x41a8d4ec is a separate plain key, and ownership moves in two steps. Under EIP-8151 a pass signer whose account takes real code stops recovering; the owner can set a new one.

### Checks

- eth_getCode at block 26,590,000: 24,564 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- passSigner() reads 0x8616e041, a plain key; the owner 0x41a8d4ec is a plain key too.
- PARTNER_TOKEN() reads the zero address at the block; pendingOwner() zero; value $0.
- The consuming paths and the slot come from the bytecode, run on a local interpreter; the owner-only setter is run on the node.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the compared key is the pass signer (slot 0x0d), not the owner; the owner rotates it with setPassSigner; question closed.
