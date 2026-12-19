---
id: contract-b9feaf34-rotate-signer-before-migrating
format: 2
title: Pool's USDC withdrawals stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb9feaf34577b898cf5e48ad5d4b211b72e857b23#code
  proxy_of: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
value:
  usd: 29787
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code.
evidence_level: trace
checks:
- id: signer
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  fn: signer()(address)
  is: '0xf45d0520e8593be50a43c29916be40e43d2078a1'
  says: the pool stores one signer, 0xf45d...78a1
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0xf45d0520e8593be50a43c29916be40e43d2078a1'
  is: empty
  says: the signer is a plain account today
  for:
  - justification
- id: initiate-selector
  bytecode: '0x0b8626ca7fa6befbe493cffb1eda528741fdef64'
  has: '631ecc0164'
  says: the logic has the signed withdrawal entry 0x1ecc0164
  for:
  - what
- id: initiate-tx
  tx: '0x069f581f0c7e44a353c7648b5c8d98fae5042d45230343ce57e3c3a725683aee'
  to: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  ok: true
  says: a user's call to 0x1ecc0164 succeeded; its trace recovers 0xf45d...78a1 with ecrecover and it emits WithdrawalInitiated
  for:
  - what
  - evidence-1
- id: pending-written
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x0964c95b0000000000000000000000004fb0bdf955968bbcfa3f2ec9602ed7bbe6f5d5bb'
  at: 26582546
  is: '0x0000000000000000000000000000000000000000000000000000000000b287200000000000000000000000000000000000000000000000000000000000b28720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b176c5b'
  says: after that call the user's pending withdrawal holds the requested amount
  for:
  - what
  - notes
- id: set-signer-owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  is: 0x
  says: the owner can call setSigner
  for:
  - justification
  - action
  - evidence-2
- id: set-signer-other
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4fb0bdf955968bbcfa3f2ec9602ed7bbe6f5d5bb'
  reverts_with: '0x82b42900'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  fn: owner()(address)
  is: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  says: the owner is 0x2cb0...e478
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: upgrade-owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x4f1ef2860000000000000000000000000b8626ca7fa6befbe493cffb1eda528741fdef6400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  is: '0x'
  says: 'the owner can upgrade the proxy (upgradeToAndCall runs)'
  for: [notes]
- id: upgrade-other
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x4f1ef2860000000000000000000000000b8626ca7fa6befbe493cffb1eda528741fdef6400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: 'anyone else is refused'
  for: [notes]
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the stored signer is recovered by ECDSA and only the owner can replace it or upgrade the proxy (set-signer-*, upgrade-*)."
  claims: "0d8f62f5e13d08d7de486b9aeac98233acfb7a71da6d1fabe1d309a3ec945408"
related: []
---

## What happens

This pool holds users' USDC. A user starts a withdrawal with a signature from one stored signer key, recovered with
ECDSA, and collects it after a delay. If the signer's account takes real code, new withdrawals stop until the owner
sets another signer. An EIP-7702 delegation keeps working.

## Evidence

- A [withdrawal request](https://etherscan.io/tx/0x069f581f0c7e44a353c7648b5c8d98fae5042d45230343ce57e3c3a725683aee) recovers the stored signer 0xf45d...78a1 with ecrecover before it records the withdrawal.
- The [pool's code](https://etherscan.io/address/0xb9feaf34577b898cf5e48ad5d4b211b72e857b23#code) lets its owner 0x2cb0...e478 replace the signer with setSigner; others are refused.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy for unverified logic 0x0b8626ca. Selector 0x1ecc0164 (amount, deadline, nonce,
signature) recovers a signer with ecrecover and compares it with the stored signer; on success it writes the
sender's pendingWithdrawal and emits WithdrawalInitiated. finalizeWithdrawal pays the USDC after withdrawalDelay
(86,400 s). setSigner is owner-only. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 118 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0b8626ca7fa6befbe493cffb1eda528741fdef64
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x2cb083d315844f0b05d472094d1ed31fb0dae478
- Sourcify/Blockscout for 0xb9feaf34577b898cf5e48ad5d4b211b72e857b23: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x0b8626ca7fa6befbe493cffb1eda528741fdef64: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $29,787
- Block 26,590,000: token USDC, not paused, signer 0xf45d...78a1 has no code and nonce 0, owner 0x2cb0...e478.
- Read from the decompiled logic and the callTracer trace of 0x069f581f; the decompiled code is not added under code/.
- Upgradeable: upgradeToAndCall runs from the owner (upgrade-owner) and is refused for anyone else (upgrade-other).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 104).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): upgradeability read (the owner can upgrade); the open question is settled in Checks.
