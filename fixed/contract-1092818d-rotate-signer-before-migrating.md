---
id: contract-1092818d-rotate-signer-before-migrating
format: 2
title: NFT sale's signed orders stop verifying if the order signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes code, and the operator Safe re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1092818d8f75a0de3d2e152e8d8488eb992ba738#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new orderSigner before replacing the signer account's code; the operator Safe can do it at once.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with the address pushed 21 bytes ahead, a layout the fixed-gas scan misses
  for: [what, evidence-1]
- id: signer-getter
  selector: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  fn: orderSigner()
  says: the code has a stored order signer
  for: [what]
- id: set-signer
  selector: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  fn: setOrderSigner(address)
  says: the code has a function that replaces the order signer
  for: [action]
- id: signer
  call: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  fn: orderSigner()(address)
  is: "0x9e310ae817e43ffb34d1308dae6404f62755766b"
  says: the stored order signer at the block
  for: [what, evidence-2, justification]
- id: signer-code
  code: "0x9e310ae817e43ffb34d1308dae6404f62755766b"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: mint
  bytecode: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  has: 635596d0ba
  says: the payable mint that takes a signed order (nine words and a signature) and is the only function that reaches the recovery
  for: [what, notes]
- id: sales-open
  call: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  fn: salesOpen()(bool)
  is: true
  says: sales are open at the block, a flag the mint checks
  for: [what, evidence-2, notes]
- id: operator
  call: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  fn: operator()(address)
  is: "0xd9e5f111958aae476a0f130d556db705b1d2b8e5"
  says: the operator that alone may call setOrderSigner
  for: [action, notes]
- id: operator-threshold
  call: "0xd9e5f111958aae476a0f130d556db705b1d2b8e5"
  fn: getThreshold()(uint256)
  is: "2"
  says: the operator is a Safe that needs two owner approvals
  for: [action, notes]
- id: operator-set
  call: "0x1092818d8f75a0de3d2e152e8d8488eb992ba738"
  data: "0x937832f90000000000000000000000001111111111111111111111111111111111111111"
  from: "0xd9e5f111958aae476a0f130d556db705b1d2b8e5"
  is: "0x"
  says: a read-only simulation of setOrderSigner by the operator succeeds, while a random caller reverts with 0xae5e3e00
  for: [action, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L424
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed mint 0x5596d0ba compares with orderSigner, live as salesOpen() is true; setOrderSigner runs only from the operator Safe (threshold 2), checked by simulation"
  claims: "09a96fe9f3316fb1a9f0f221de6bd5c5e9c251cd7da9262504b69a04bda2143d"
related: []
---

## What happens

An unverified ERC-721 sale mints against orders signed by the orderSigner it stores, a plain key at the block, and sales are open. When that account takes real code, orders stop verifying until the operator Safe calls setOrderSigner.

## Evidence

- The [code](https://etherscan.io/address/0x1092818d8f75a0de3d2e152e8d8488eb992ba738#code) carries `orderSigner()`, `setOrderSigner(address)`, `usedOrder(bytes32)` and a payable signed-order mint, and calls the ecrecover precompile.
- `orderSigner()` reads 0x9e310ae8…766b, a plain key, `salesOpen()` true, and a simulated setOrderSigner by the operator Safe succeeds at block 26,590,000 ([the account](https://etherscan.io/address/0x1092818d8f75a0de3d2e152e8d8488eb992ba738)).

## Reviewer notes

### Mechanism

The payable mint 0x5596d0ba takes an order (nine words) and a signature. Read from bytecode, it is the only external function that reaches the recovery, and it reads orderSigner (slot 8), signerEpoch (slot 9), saleEpoch, the salesOpen flag and the per-token sold and price maps. The recovered address must equal orderSigner; the code never asks that account through ERC-1271. setOrderSigner writes orderSigner and signerEpoch and accepts only the operator, a Safe with threshold 2. Under EIP-8151 a signer account with real code stops recovering, so orders fail until the operator re-keys.

### Checks

- eth_getCode at block 26,590,000: 10,231 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- The signed path is live: salesOpen() is true at the block.
- setOrderSigner simulated from a random address reverts with 0xae5e3e00; from the current orderSigner, the same error
- Ruled out: a direct twin. A buyer cannot mint without an order signed by orderSigner, and the signer has no direct mint for buyers.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; the signed entry point (0x5596d0ba) decoded from bytecode and the sales flag read (open); rating stands.
