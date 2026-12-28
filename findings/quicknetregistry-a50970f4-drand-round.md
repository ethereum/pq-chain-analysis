---
id: quicknetregistry-a50970f4-drand-round
format: 2
title: Drand registry stores rounds checked with a BLS key a quantum computer recovers
status: confirmed
severity: MEDIUM
justification: "A recovered drand key gives foresight of rounds; the code has no owner or upgrade, so users must move."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  name: "QuicknetRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa50970f475f530fa9a93e0c55ebafef588b07ce3#code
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
  txs_90d: 0
  last:
impact: liveness
action: "Deploy the registry on a post-quantum signature scheme before any contract reads its rounds."
evidence_level: source
checks:
- id: verify
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 27
  has: "(bool callSuccess, bool pairingSuccess) = BLS2.verifySingle("
  says: a round is stored only if its BLS12-381 signature verifies against the fixed drand key
  for: [justification, what, evidence-1]
- id: store
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 34
  has: "roundRandomness[roundNumber] = sha256(signature);"
  says: a proven round is stored as randomness anyone can read
  for: [what, evidence-1]
- id: key
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 11
  has: "function PUBLIC_KEY() public pure returns (BLS2.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [justification, what]
- id: no-proxy
  storage: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, notes]
- id: one-round
  logs: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  topic: "0xa182e3f3b3442b5cf3c2f1b440a7570dd913b4c654c88e8dee059c5af662b885"
  from: 23000000
  to: 26588000
  count: 1
  says: the registry emitted one RoundProven, for round 20986100, and none since
  for: [what, evidence-2, justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one-round shows the single RoundProven for round 20986100; the source stores the hash, nothing reads it, and the registry holds nothing."
  claims: "35227a3081b6ca6370b098c0145f8bfdc4e3181bce31fbdb98f1104b711d70cd"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proveRound (QuicknetRegistry.sol 26-37) checks a BLS12-381 pairing against a constant key; no owner or proxy, so users must move: MEDIUM"
  claims: "076c4962504603bf0cdd023bdf5805fe584f024a76ec60631107acc0bf12f830"
related: []
---

## What happens

This registry stores drand quicknet rounds once their BLS12-381 signature verifies against a fixed key. A quantum computer recovers drand's key and learns every round in advance, but cannot choose one: BLS signatures are unique. One round was ever proven and nothing reads it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xa50970f475f530fa9a93e0c55ebafef588b07ce3#code), proveRound verifies the round's signature against a fixed key and stores its hash as the round's randomness.
- One RoundProven, for round 20986100, is [the only event in its history](https://eth.blockscout.com/address/0xa50970f475f530fa9a93e0c55ebafef588b07ce3?tab=logs), at block 23,188,016.

## Reviewer notes

### Mechanism

proveRound (QuicknetRegistry.sol 26-37) hashes sha256(round) to G1, runs the pairing (EIP-2537) against the constant
key and stores sha256(signature). The source sits in a demos folder; no owner, no proxy, no storage beyond the round
hashes, and it holds nothing. One RoundProven event exists, from 2025-08-21. Rated MEDIUM as an immutable public
verifier, like drandquicknet-9ab9cbee and contract-beac0377: any contract can read its rounds, and only its users can move.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; the address holds 0.00 ETH.
- Exactly one RoundProven log, for round 20986100, and one transaction to the address (block 23,188,016).
- Not a proxy (EIP-1967 slot empty); no owner function in the source.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: one round was ever proven, nothing reads it and it holds nothing; confirmed LOW.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on nothing reading its rounds, and use never changes a rating.
