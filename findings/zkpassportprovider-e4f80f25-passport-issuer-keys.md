---
id: zkpassportprovider-e4f80f25-passport-issuer-keys
format: 2
title: Sale whitelist accepts passport proofs that forged issuer keys would pass
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479"
  name: "ZKPassportProvider"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x81a62d779d696fed5893e043fd5eb95e5ad887a1"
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
- id: verify
  source: "0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479"
  file: "src/soulbound/providers/ZKPassportProvider.sol"
  line: 69
  has: "(bool verified, bytes32 nullifier, ZKPassportHelper helper) = zkPassportVerifier.verify(params);"
  says: "the provider asks the ZKPassport verifier to check the user's proof"
  for: [what, evidence-1]
- id: verifier
  call: "0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479"
  fn: "zkPassportVerifier()(address)"
  is: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  says: "the verifier it asks is the ZKPassport root verifier"
  for: [what, evidence-1]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the provider's verify asks the ZKPassport root verifier, whose issuer roots one oracle controls, so a forged issuer signature earns a pass verdict"
  claims: "f7539964fbe7944fcbc87c9f4233b2ec18260aa924304f1741d9e292d450916e"
related: []
---

## What happens

This provider approves a user when a ZKPassport proof about their passport or ID card verifies. A forged issuer key yields a proof that passes, so anyone could be approved, and apps built on it act on that approval; nothing is held here.

## Evidence

- [verify](https://etherscan.io/address/0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479#code) calls the ZKPassport root verifier on the user's proof.

## Reviewer notes

### Mechanism

verify(_user, _auth) decodes ZKPassport verification params, calls zkPassportVerifier.verify and records the nullifier; a consumer contract uses its verdict. Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. Impact liveness: the approval gates app decisions; the contract holds no funds and nothing can be taken through it.

### Checks

- eth_getCode at block 26,639,000: 5,559 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x81a62d779d696fed5893e043fd5eb95e5ad887a1
- Sourcify/Blockscout/Routescan for 0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479: verified, name ZKPassportProvider
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact set to liveness and the impact question resolved by the confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)); nothing is held at the block and the approval gates app decisions only.
