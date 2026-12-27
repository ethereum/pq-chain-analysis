---
id: certificateregistry-baf7fb72-passport-issuer-keys
format: 2
title: Passport issuer roots trust RSA and ECDSA keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  name:
  project: zkpassport
  label:
  code: bytecode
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
impact: liveness
action: Plan to trust only post-quantum issuer certificates in the registry root once passport issuers adopt them.
evidence_level: bytecode
checks:
- id: oracle-only
  source: "0x6863e9a6ff2d313fdee00869ea09b56006423c98"
  file: "src/RegistryInstance.sol"
  line: 112
  has: "require(msg.sender == oracle, \"Not authorized: oracle only\");"
  says: "only the oracle may post a new root"
  for: [what, evidence-1, justification]
- id: batch-update
  source: "0x6863e9a6ff2d313fdee00869ea09b56006423c98"
  file: "src/RegistryInstance.sol"
  line: 204
  has: "function batchUpdateRoots(RootInput[] calldata roots) external onlyOracle whenNotPaused {"
  says: "roots are posted by the oracle"
  for: [evidence-1, notes]
- id: set-oracle
  source: "0x6863e9a6ff2d313fdee00869ea09b56006423c98"
  file: "src/RegistryInstance.sol"
  line: 412
  has: "function setOracle(address newOracle) external onlyAdmin {"
  says: "the admin can replace the oracle"
  for: [notes, action]
- id: root-valid
  source: "0x6863e9a6ff2d313fdee00869ea09b56006423c98"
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
  source: "0x6863e9a6ff2d313fdee00869ea09b56006423c98"
  file: "src/CircuitRegistry.sol"
  line: 2
  has: "// Copyright © 2025 ZKPassport"
  says: "the source names ZKPassport"
  for: [project]
- id: roots-posted
  logs: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  topic: "0xfbb39be4ca604678a03f274b4aa5d67f6462fede75234a602a07742560095986"
  from: 26000000
  min: 1
  says: "the oracle posted certificate roots in the 90 days to the block: the registry is in use"
  for: [notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000baf7fb72b8d1024f67f3e636db84c9639059e05d"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x191cebc80847b45aa5a3b62baf33819de273dd6c2363a654f8b2a7fb39a0e911"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000006863e9a6ff2d313fdee00869ea09b56006423c98"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x191cebc80847b45aa5a3b62baf33819de273dd6c2363a654f8b2a7fb39a0e911"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, notes, what]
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
  note: "tools/verify_card.py, another model, from --prepare: only the oracle may post an issuer root and 12 RootUpdated events in the 90 days to the block show the registry in use; a forged issuer key passes root-valid"
  claims: "94a0692364e360fe61e33fca5c68756e7473b6ac06f96aefcfc5ace73dcf1c29"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "7966b3c7a43310f539081277dc1d009cbb6310a24daced8e537c04890a3264fb"
related: []
---

## What happens

This registry keeps the root of the passport and ID-card issuer certificates that ZKPassport proofs must chain to. Only its oracle posts a new root. Whoever forges an issuer's key can sign a document for anyone and a proof about it passes; nothing is held here.

## Evidence

- [batchUpdateRoots](https://etherscan.io/address/0x6863e9a6ff2d313fdee00869ea09b56006423c98#code) and the other root setters run only for the registry's oracle.
- [isRootValid](https://etherscan.io/address/0x6863e9a6ff2d313fdee00869ea09b56006423c98#code) is what verifiers ask, and the root registry names this contract as its certificate registry.

## Reviewer notes

### Mechanism

The root registry's registry id 1 is this contract. Its oracle posts Merkle roots of the country signing certificates (RSA and ECDSA keys) that passport and ID-card issuers use; the admin can replace the oracle. ZKPassport proofs show inside a Noir circuit that a document's signature chains to a certificate under a valid root, and the sub-verifier checks the root here. An issuer signature is an outside issuer's signature, so the pattern applies whether it is checked on chain or inside the proof; the proof itself (a BN254 Honk verifier, carded separately) is a pairing check whose setup a quantum computer also breaks. Rated LOW: one operator, the oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. The oracle posted roots through the 90 days to the card block (RootUpdated events), so the registry is in use. Impact liveness: the roots gate what apps accept from ZKPassport proofs; the contract holds no funds and nothing can be taken through it.

### Checks

- eth_getCode at block 26,639,000: 6,723 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x9cf1e6240f7e38c95eef14707395f5366687b502
- Etherscan shows source for 0xbaf7fb72b8d1024f67f3e636db84c9639059e05d only as a Similar Match of 0x6863e9a6ff2d313fdee00869ea09b56006423c98 (named CircuitRegistry there), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- eth_getLogs RootUpdated from block 26,000,000 to 26,639,000: at least one event

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read RootUpdated logs for the 90 days to the card block: the oracle posted roots. Impact set to liveness; the registry holds no funds and gates app decisions only.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
