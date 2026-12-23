---
id: rootverifier-1d000001-passport-issuer-keys
format: 2
title: Passport proof verifier trusts issuer keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  name: "RootVerifier"
  project: zkpassport
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d000001000efd9a6371f4d90bb8920d5431c0d8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0000c0c01ff0929187d375be18bf18ea512861e6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Plan to trust only post-quantum issuer certificates in the registry root once passport issuers adopt them.
evidence_level: source
checks:
- id: dispatch
  source: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  file: "src/RootVerifier.sol"
  line: 86
  has: "(valid, uniqueIdentifier) = subverifier.verify(rootRegistry, params);"
  says: "each proof goes to a sub-verifier with the root registry"
  for: [what, evidence-1]
- id: root-registry
  call: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  fn: "rootRegistry()(address)"
  is: "0x1d0000020038d6e40e1d98e09fa1bb3a7daa8b70"
  says: "the root registry this verifier hands to its sub-verifiers"
  for: [what, evidence-2]
- id: cert-registry
  call: "0x1d0000020038d6e40e1d98e09fa1bb3a7daa8b70"
  fn: "registries(bytes32)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  says: "registry id 1, the certificate registry, is the issuer-root registry at the block"
  for: [evidence-2, notes]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
- id: team
  source: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  file: "src/RootVerifier.sol"
  line: 18
  has: "* @title  ZKPassport Root Verifier"
  says: "the source names ZKPassport"
  for: [project]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dispatch hands each proof to sub-verifiers with the certificate registry as the issuer-root registry, so a forged issuer signature verifies; its oracle is the one operator"
  claims: "81bbdd7ffc88e6a063a6ef649b8eb0bfb97e01a6f4e7d6d74a3a0272c01f4bcd"
related: []
---

## What happens

This contract is the entry point apps call to check a ZKPassport proof. It passes the proof to a sub-verifier with the root registry, whose certificate root says which issuer keys count. A forged issuer key yields a passing proof, so an app admits someone without the passport.

## Evidence

- [verify](https://etherscan.io/address/0x1d000001000efd9a6371f4d90bb8920d5431c0d8#code) hands every proof and the root registry to the sub-verifier for its version.
- [rootRegistry](https://etherscan.io/address/0x1d000001000efd9a6371f4d90bb8920d5431c0d8#code) names the registry whose certificate root lists the trusted issuer keys.

## Reviewer notes

### Mechanism

verify(params) picks the sub-verifier for params.version and calls it with rootRegistry; the sub-verifier checks the proof's certificate root against the certificate registry (registry id 1) and the Honk proof. Its admin can swap sub-verifiers. The proof side is a BN254 pairing check (carded separately). Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. Impact liveness: the proof gates what an app lets a user do; the contract holds no funds and nothing can be taken through it.

### Checks

- eth_getCode at block 26,639,000: 4,951 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x0000c0c01ff0929187d375be18bf18ea512861e6
- Sourcify/Blockscout/Routescan for 0x1d000001000efd9a6371f4d90bb8920d5431c0d8: verified, name RootVerifier
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact set to liveness and the impact question resolved by the confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)); nothing is held at the block and the check gates app decisions only.
