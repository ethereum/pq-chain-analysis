---
id: publicrange-89b4d891-proof-verifier
format: 2
title: AZTEC PublicRange validator accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "It holds nothing and nothing has called it since 2020, so a forged range proof takes nothing through it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  name: "PublicRange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89b4d891848b81fb093fb606e44bdb1bb4cbd602#code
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
action: "Register a post-quantum range validator in the ACE before any asset relies on this one."
evidence_level: source
checks:
- id: static
  source: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  file: PublicRange.sol
  line: 281
  has: "* The intended use case is to call this externally via `staticcall`. External"
  says: the validator is meant to be called on its own, by staticcall
  for: [what, notes, justification]
- id: pairing
  source: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  file: PublicRange.sol
  line: 601
  has: "let success := staticcall(gas, 8, 0x20, 0x180, 0x20, 0x20)"
  says: it checks proofs with the BN254 pairing precompile
  for: [what, evidence-1, justification, action]
- id: no-proxy
  storage: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes, evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: pairing and static hold in the verified source, the address holds nothing, and only its 2020 deployment ever reached it."
  claims: "2548aa54fb8f98ab114671d634df4cd7801c40f510c6d0d8555a1378c7f6d055"
related: []
---

## What happens

This AZTEC public validator checks public range proofs on notes with a BN254 pairing against AZTEC's trusted setup, and the
Cryptography Engine calls it by staticcall. A quantum computer could forge a range proof it accepts; it holds
nothing and nothing has called it since 2020.

## Evidence

- In the [verified source](https://etherscan.io/address/0x89b4d891848b81fb093fb606e44bdb1bb4cbd602#code), the validator is called by staticcall and checks proofs with the pairing precompile.
- Its [only transaction](https://eth.blockscout.com/address/0x89b4d891848b81fb093fb606e44bdb1bb4cbd602) is its own deployment in 2020, and it holds 0.00 ETH.

## Reviewer notes

### Mechanism

public has no storage and makes no calls but to precompiles; the ACE routes proofs of its type to it. No owner, no
proxy. Its deployer 0xe9cd…91a2 also deployed the sibling range validator six blocks apart. One transaction ever
reached the address, its deployment at block 9391841, and it holds nothing: a forged range proof therefore takes nothing
through this contract. Which ACE routes proofs to it today is not established, and it decides neither whether the card
exists nor its rating (AGENTS.md, "file everything we find").

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; the address holds 0.00 ETH.
- One transaction to the address, its deployment at block 9391841; no internal transaction and no event.
- Not a proxy (EIP-1967 slot empty); the source has no owner, no storage and no setter.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: it holds nothing and only its deployment ever reached it, so a forged range proof
  takes nothing; the ACE-routing question is now a scope note; confirmed LOW.
