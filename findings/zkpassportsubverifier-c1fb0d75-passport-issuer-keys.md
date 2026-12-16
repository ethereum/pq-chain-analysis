---
id: zkpassportsubverifier-c1fb0d75-passport-issuer-keys
format: 2
title: Passport proof checks accept issuer signatures a quantum attacker could forge
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8"
  name: "ZKPassportSubVerifier"
  project: zkpassport
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2000ab040a899f914d6dfd2457c3dfbb22d4c762"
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
- id: cert-root
  source: "0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8"
  file: "src/ZKPassportSubVerifier.sol"
  line: 147
  has: "_rootRegistry.isRootValid(RegistryID.CERTIFICATE, certificateRoot, timestamp),"
  says: "the proof's certificate root must be valid in the certificate registry"
  for: [what, evidence-1]
- id: proof
  source: "0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8"
  file: "src/ZKPassportSubVerifier.sol"
  line: 237
  has: "IProofVerifier(verifier).verify(params.proofVerificationData.proof, params.proofVerificationData.publicInputs);"
  says: "then the proof itself is verified"
  for: [what, evidence-2]
- id: root-verifier
  call: "0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8"
  fn: "rootVerifier()(address)"
  is: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  says: "only the root verifier calls this sub-verifier"
  for: [notes]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
- id: team
  source: "0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8"
  file: "src/ZKPassportSubVerifier.sol"
  line: 2
  has: "// Copyright 2025 ZKPassport"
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
  note: "tools/verify_card.py, another model, from --prepare: the certificate root must be valid in the certificate registry before the proof verifies, so a forged issuer signature passes; only the root verifier calls it"
  claims: "a7829a5c307b868c25ceb6c6e59988cf0192f5a1e98396bb7494b46007872f57"
related: []
---

## What happens

This contract checks ZKPassport proofs for the root verifier. It requires the proof's certificate root to be valid in the certificate registry, then verifies the proof. A forged-issuer-key proof passes both checks, so apps built on the root verifier accept it; nothing is held here.

## Evidence

- [_validateCertificateRoot](https://etherscan.io/address/0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8#code) asks the root registry whether the proof's certificate root is valid.
- [verify](https://etherscan.io/address/0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8#code) then runs the proof verifier for the proof's circuit key.

## Reviewer notes

### Mechanism

verify(rootRegistry, params) is callable only by the root verifier. It checks the certificate and circuit roots with isRootValid, then calls the Honk proof verifier listed for the proof's verification key (a BN254 pairing check, carded separately). Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. Impact liveness: the check gates app decisions through the root verifier; the contract holds no funds and nothing can be taken through it.

### Checks

- eth_getCode at block 26,639,000: 5,579 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x2000ab040a899f914d6dfd2457c3dfbb22d4c762
- Sourcify/Blockscout/Routescan for 0xc1fb0d750a95fb95d5bcc585b17f8fab62681bf8: verified, name ZKPassportSubVerifier
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact set to liveness and the impact question resolved by the confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)); nothing is held at the block and the check gates app decisions only.
