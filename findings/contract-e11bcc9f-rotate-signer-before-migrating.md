---
id: contract-e11bcc9f-rotate-signer-before-migrating
format: 2
title: Flash-loan executor's signed intents are closed while no policy signer is set
status: confirmed
severity: INFORMATIONAL
justification: The policy signer is unset at the block, so no signed intent runs; the owner sets or replaces it, so it can rotate.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe4754d8237c9528fc23e81f9bb8f0aee9b646bf8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: If a policy signer is set, have the owner replace it before that key's account migrates.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: policy-shape
  selector: "0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da"
  fn: policySigner()
  says: the code stores a policy signer beside usedIntents(bytes32), configVersion, route limits and keeper controls
  for: [what]
- id: roles
  call: "0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da"
  fn: policySigner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the policy signer is unset at the block
  for: [what, evidence-2, justification, action]
- id: wiring
  call: "0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da"
  fn: pool()(address)
  is: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  says: the Aave v3 pool is wired (weth constant beside it), while the signing roles lag
  for: [what, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L481
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: intent-needs-signer
  bytecode: '0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da'
  has: '60026009556005546001600160a01b0316158061'
  says: the intent entry 0x7f7489ad first reads the policy signer and refuses while it is unset
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: policySigner reads zero at the block and the intent entry refuses while it is unset (roles, intent-needs-signer), so the signed path is closed; ecrecover-only, no 1271"
  claims: "a0659fe49da14c0e8b6f815a5279e62f0cf7fc516961a079986e73e20d20b71b"
related: []
---

## What happens

An unverified Aave v3 flash-loan executor (executeOperation, route limits, intent nonces) checks signed intents against a stored policy signer, beside keeper and guardian controls. The policy signer is unset at the block, so the signed path is closed.

## Evidence

- The [code](https://etherscan.io/address/0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da#code) carries `executeOperation`, `policySigner()`, `usedIntents(bytes32)`, `configVersion()`, `routeLimits(bytes32)`, keeper and guardian controls and one ecrecover callsite.
- `policySigner()` reads the zero address while `pool()` reads the Aave v3 pool at block 26,590,000 ([the account](https://etherscan.io/address/0xe11bcc9fd55b3957d4a45280ff5d379929a9e9da)).

## Reviewer notes

### Mechanism

The owner (slot 0) or a keeper (slot 2 map) calls the intent entry 0x7f7489ad. It requires a policy signer (slot 5), the current config version, an unused intent hash and a 65-byte signature; it recovers an eth_sign digest with ecrecover and compares it with the policy signer. The owner-only setter 0xb116bd3e writes the policy signer, the guardian and the config version together; the other keeper entry, 0xb3af07c8, takes no signature and is refused to keepers while a policy signer is set. Aave v3's pool calls executeOperation. At the block the policy signer is unset, so the signed path cannot run; once set, a signer whose account takes real code stops it until the owner sets another.

### Checks

- eth_getCode at block 26,590,000: 11,240 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- weth() reads the canonical WETH; the owner (0xe4754d82…) is set at the block; value $0.
- The intent path, the setter's writes and its owner guard (0x30cd7471 for any other caller) come from the bytecode, run on a local interpreter.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the consumer is the keeper intent entry 0x7f7489ad and the owner's setter 0xb116bd3e sets the signer; the unverified flashLoan and swapExactIn names dropped; question closed, as who will hold the key is not a check.
