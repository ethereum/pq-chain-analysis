---
id: contract-192450db-rotate-signer-before-migrating
format: 2
title: CoW order vault's operator stops verifying if its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and the owner re-keys the operator without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x192450dbc2e9a1bc190caea18ccca899d83cb4fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7fb2c7a6e2773155d0e2e8dea472283fc5b86330"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new operator before replacing the operator account's code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: erc1271
  selector: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  fn: isValidSignature(bytes32,bytes)
  says: the vault implements ERC-1271, answering signature checks over digests, beside the CoW domain separator and relayer constants
  for: [what]
- id: operator-setter
  selector: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  fn: setOperator(address)
  says: the code has a function that replaces the operator
  for: [action]
- id: operator
  call: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  fn: operator()(address)
  is: "0x9078a7dedc9c5d0f89ccfa561d13f7de5210226c"
  says: the stored operator at the block
  for: [what, evidence-2]
- id: operator-code
  code: "0x9078a7dedc9c5d0f89ccfa561d13f7de5210226c"
  is: empty
  says: the operator's account is a plain key today, so it still signs
  for: [justification]
- id: paused
  call: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for: [notes]
- id: relayer
  selector: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  fn: VAULT_RELAYER()
  says: the vault carries the CoW Protocol relayer constant beside COW_DOMAIN_SEPARATOR
  for: [what, evidence-1]
- id: guard
  call: "0x192450dbc2e9a1bc190caea18ccca899d83cb4fb"
  data: "0xb3ab15fb0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x7fb2c7a6e2773155d0e2e8dea472283fc5b86330"
  is: "0x"
  says: a read-only simulation of setOperator by the owner succeeds, while a random caller reverts with NotOwner
  for: [action, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L444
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovered address with the stored operator (slot 3), no outgoing ERC-1271 call; paused() false; setOperator only from the owner"
  claims: "ec9c17b6f101a0e6429ad9ff95a843ca48199f5562f600d7f56a674565652399"
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovered address with the stored operator (slot 3), no outgoing ERC-1271 call; paused() false; setOperator only from the owner"
  claims: "5167f27fa984e46d74340dcd6a9bc207ac6a6ffce4501e2a8aea5fa0a2721146"
related: []
---

## What happens

An unverified USDC vault in the CoW Protocol shape answers ERC-1271 checks for its orders by comparing a recovered signature with the stored operator, a plain key at the block. If that account takes real code, the vault's orders stop validating until the owner sets a new operator.

## Evidence

- The [code](https://etherscan.io/address/0x192450dbc2e9a1bc190caea18ccca899d83cb4fb#code) carries `isValidSignature(bytes32,bytes)`, `setOperator(address)`, `invalidatedDigests(bytes32)`, `approveRelayer`, `VAULT_RELAYER()`, `COW_DOMAIN_SEPARATOR()` and staleness bounds.
- `operator()` reads 0x9078a7de…226c, a plain key, and a simulated setOperator succeeds only from the owner, at block 26,590,000 ([the account](https://etherscan.io/address/0x192450dbc2e9a1bc190caea18ccca899d83cb4fb)).

## Reviewer notes

### Mechanism

Read from bytecode: only isValidSignature and the view 0x7cc9a4ad(uint256,bytes) reach the ecrecover call. Both read the operator and pause word (slot 3) and the guard configuration (slots 5 to 11). The recovered address is compared with the operator, and the vault makes no outgoing ERC-1271 call, so a migrated operator is not asked. The vault is Ownable2Step and Pausable: withdrawToken, withdrawETH, rescueERC20 and approveRelayer for the owner; setOperator for the owner alone; a digest invalidation list (invalidatedDigests). Under EIP-8151 the operator's account taking real code makes every order signature fail until the owner sets a new operator.

### Checks

- eth_getCode at block 26,590,000: 15,133 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- The signed path is live: paused() is false at the block.
- Ruled out: a direct twin. The operator has no function to place or pre-sign orders directly; the vault's orders validate only through the operator's signature.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; the functions that recover decoded from bytecode, invalidateOrder (not in the code by that name) replaced by invalidatedDigests, pause read; rating stands.
