---
id: certificateregistry-baf7fb72-passport-issuer-keys
format: 2
title: Passport issuer roots trust RSA and ECDSA keys a quantum attacker could forge
status: candidate
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  name: "CertificateRegistry"
  project: zkpassport
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbaf7fb72b8d1024f67f3e636db84c9639059e05d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9cf1e6240f7e38c95eef14707395f5366687b502"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Plan to trust only post-quantum issuer certificates in the registry root once passport issuers adopt them.
evidence_level: source
checks:
- id: oracle-only
  source: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  file: "src/RegistryInstance.sol"
  line: 112
  has: "require(msg.sender == oracle, \"Not authorized: oracle only\");"
  says: "only the oracle may post a new root"
  for: [what, evidence-1, justification]
- id: batch-update
  source: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  file: "src/RegistryInstance.sol"
  line: 204
  has: "function batchUpdateRoots(RootInput[] calldata roots) external onlyOracle whenNotPaused {"
  says: "roots are posted by the oracle"
  for: [evidence-1, notes]
- id: set-oracle
  source: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  file: "src/RegistryInstance.sol"
  line: 412
  has: "function setOracle(address newOracle) external onlyAdmin {"
  says: "the admin can replace the oracle"
  for: [notes, action]
- id: root-valid
  source: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  file: "src/RegistryInstance.sol"
  line: 281
  has: "function isRootValid(bytes32 root, uint256 timestamp) external view returns (bool) {"
  says: "verifiers ask the registry whether a root is valid"
  for: [what, evidence-2]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
- id: cert-registry
  call: "0x1d0000020038d6e40e1d98e09fa1bb3a7daa8b70"
  fn: "registries(bytes32)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  says: "registry id 1, the certificate registry, is the issuer-root registry at the block"
  for: [what, evidence-2, notes]
- id: team
  source: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  file: "src/CertificateRegistry.sol"
  line: 2
  has: "// Copyright © 2025 ZKPassport"
  says: "the source names ZKPassport"
  for: [project]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

This registry keeps the root of the passport and ID-card issuer certificates that ZKPassport proofs must chain to. Only its oracle posts a new root. Whoever factors or forges an issuer's key can sign a document for anyone, and a proof about it passes against these roots.

## Evidence

- [batchUpdateRoots](https://etherscan.io/address/0xbaf7fb72b8d1024f67f3e636db84c9639059e05d#code) and the other root setters run only for the registry's oracle.
- [isRootValid](https://etherscan.io/address/0xbaf7fb72b8d1024f67f3e636db84c9639059e05d#code) is what verifiers ask, and the root registry names this contract as its certificate registry.

## Reviewer notes

### Mechanism

The root registry's registry id 1 is this contract. Its oracle posts Merkle roots of the country signing certificates (RSA and ECDSA keys) that passport and ID-card issuers use; the admin can replace the oracle. ZKPassport proofs show inside a Noir circuit that a document's signature chains to a certificate under a valid root, and the sub-verifier checks the root here. An issuer signature is an outside issuer's signature, so the pattern applies whether it is checked on chain or inside the proof; the proof itself (a BN254 Honk verifier, carded separately) is a pairing check whose setup a quantum computer also breaks. Rated LOW: one operator, the oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action.

### Checks

- eth_getCode at block 26,639,000: 6,723 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x9cf1e6240f7e38c95eef14707395f5366687b502
- Sourcify/Blockscout/Routescan for 0xbaf7fb72b8d1024f67f3e636db84c9639059e05d: verified, name CertificateRegistry
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.

### Questions

- impact: what a forged document lets an app built on this do; left for the confirmer.
