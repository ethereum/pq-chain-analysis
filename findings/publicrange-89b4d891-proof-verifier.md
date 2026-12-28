---
id: publicrange-89b4d891-proof-verifier
format: 2
title: AZTEC PublicRange validator accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "AZTEC's engine sends it no proofs; only the engine's owner can register it (setProof), and nobody's money waits for it."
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
  for: [what, evidence-1, notes]
- id: pairing
  source: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  file: PublicRange.sol
  line: 601
  has: "let success := staticcall(gas, 8, 0x20, 0x180, 0x20, 0x20)"
  says: it checks proofs with the BN254 pairing precompile
  for: [what, evidence-1, action]
- id: no-proxy
  storage: "0x89b4d891848b81fb093fb606e44bdb1bb4cbd602"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: ace-none
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  fn: "getValidatorAddress(uint24)(address)"
  args: ["66563"]
  reverts_with: "expected the validator address to exist"
  says: "AZTEC's engine names no validator for public range proofs, so it sends none here"
  for: [what, evidence-2, justification, action, notes]
- id: ace-owner
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  fn: "owner()(address)"
  is: "0x19b8328f54017a6fa3a277209b7b6c5d2b50a4a2"
  says: "the engine's owner"
  for: [justification, notes]
- id: ace-owner-code
  code: "0x19b8328f54017a6fa3a277209b7b6c5d2b50a4a2"
  is: "contract"
  says: "the owner is a contract"
  for: [notes]
- id: register-owner
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  data: "0x4d1d4dc6000000000000000000000000000000000000000000000000000000000001040300000000000000000000000089b4d891848b81fb093fb606e44bdb1bb4cbd602"
  from: "0x19b8328f54017a6fa3a277209b7b6c5d2b50a4a2"
  is: "0x"
  says: "the owner can register this validator in one call"
  for: [what, justification, action, notes]
- id: register-stranger
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  data: "0x4d1d4dc6000000000000000000000000000000000000000000000000000000000001040300000000000000000000000089b4d891848b81fb093fb606e44bdb1bb4cbd602"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: never-unset
  source: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  file: "ACE.sol"
  line: 2461
  has: "require(validators[epoch][category][id] == address(0x0), \"existing proofs cannot be modified\");"
  says: "a proof type that once had a validator keeps it, so an empty one never had any"
  for: [justification, notes]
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

This AZTEC validator checks public range proofs on notes with a BN254 pairing. A quantum computer could forge a proof it accepts. AZTEC's engine sends it none today: it names no validator for this proof type, and only the engine's owner can register one.

## Evidence

- In the [verified source](https://etherscan.io/address/0x89b4d891848b81fb093fb606e44bdb1bb4cbd602#code), the validator is called by staticcall and checks proofs with the pairing precompile.
- [AZTEC's engine](https://etherscan.io/address/0xb9bb032206da5b033a47e62d905f26269dabe839#readContract) names no validator for proof type 66563; its owner can register this one.

## Reviewer notes

### Mechanism

The validator has no storage and calls only precompiles; its source has no owner and no setter, and it is not a proxy (no-proxy). The engine 0xb9bb0322 would send it proofs of type 66563, but names no validator for that type (ace-none). setProof is the engine owner's alone (register-owner, register-stranger).

Rated LOW (exposure rubric, step 3; the closed-path ruling on #5908, 2026-12-28). A guard shuts the path, only the engine's administration can lift it, and nobody is stranded: the engine never had a validator for this type (never-unset), so no note there waits for a range proof. Other deployments of the engine were not read. A contract that names this validator itself has its own card.

### Checks

- Block 26,588,000 for every read.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: it holds nothing and only its deployment ever reached it, so a forged range proof
  takes nothing; the ACE-routing question is now a scope note; confirmed LOW.
- 2026-12-28: reason line corrected (#5908): it had cited the balance and use. LOW kept under the closed-path ruling.
