---
id: proxy-d54f502e-escape-hatch-dac
format: 2
title: "StarkEx escape hatch's data availability rests on pre-quantum DAC keys"
status: candidate
severity: LOW
justification: "The escape hatch needs DAC-attested data; forging the DAC's secp256k1 keys blocks it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0xd54f502e184b6b739d7d27a6410a67dc462d69c8"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd54f502e184b6b739d7d27a6410a67dc462d69c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 452272
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Migrate the DAC committee's keys to a post-quantum scheme or move data on-chain before quantum computers arrive."
evidence_level: source
checks:
- id: frozen
  call: "0xd54f502e184b6b739d7d27a6410a67dc462d69c8"
  fn: isFrozen()(bool)
  is: true
  says: the StarkPerpetual contract is frozen at the block
  for: [what, evidence-1]
- id: code-size
  code: "0xdf9c117cad37f2ed8c99e36a40317d8cc340d4a0"
  is: contract
  says: the implementation contract exists behind the proxy
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This frozen StarkEx contract's escape hatch pays Merkle proofs against a STARK-proven root. The off-chain data those proofs need is attested by a DAC whose members sign with secp256k1 keys. A quantum attacker who recovers the committee's keys blocks the escape, locking the bridge's funds.

## Evidence

- The [StarkPerpetual contract](https://etherscan.io/address/0xd54f502e184b6b739d7d27a6410a67dc462d69c8) is frozen at the block.
- The [implementation](https://etherscan.io/address/0xdf9c117cad37f2ed8c99e36a40317d8cc340d4a0) contains the escape hatch and the DAC mechanism.

## Reviewer notes

### Mechanism

The StarkEx L1 contract accepts state roots via `updateState` (verified by a STARK proof, post-quantum) with the DAC committee's ECDSA signatures attesting to data availability. When frozen, users escape via `escape(starkKey, vaultId, quantizedAmount)` checking `escapeVerifier_.isValid(claimHash)` against `sharedStateHash`. The Merkle proofs need the off-chain data whose availability the DAC attests. Forging the DAC's secp256k1 keys blocks the escape (funds locked) but does not produce a false root (the STARK proof is post-quantum).

### Checks

- eth_getCode at the block: 5,879 bytes (the proxy); the implementation at 0xdf9c117cad is verified on Sourcify
- isFrozen at the block: true

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3311 by skylenet's agent.
- 2026-12-17: project left empty: the name dYdX comes from L2BEAT's labeling, not from verified source or the team.
