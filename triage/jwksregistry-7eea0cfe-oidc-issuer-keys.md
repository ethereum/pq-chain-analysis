---
id: jwksregistry-7eea0cfe-oidc-issuer-keys
format: 2
title: Login-provider key registry trusts RSA keys a quantum attacker could factor
status: candidate
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  name: "JwksRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0041d5c452acf9064466ea6b199d312ad5acce55"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Register only provider keys you can withdraw quickly, and move recovery to post-quantum keys once providers offer them.
evidence_level: source
checks:
- id: schedule
  source: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  file: "src/recovery/JwksRegistry.sol"
  line: 96
  has: "onlyRoles(OPERATOR_ROLE)"
  says: "only an operator can schedule a key change"
  for: [what, evidence-1, justification]
- id: store
  source: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  file: "src/recovery/JwksRegistry.sol"
  line: 163
  has: "registry[op.provider][jwk.kid] = op.jwkHash;"
  says: "an executed change stores the key for the provider"
  for: [what]
- id: rsa
  source: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  file: "src/interfaces/IJwksRegistry.sol"
  line: 38
  has: "string n;"
  says: "a key is an RSA modulus n with its exponent"
  for: [what, evidence-2]
- id: is-registered
  source: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  file: "src/recovery/JwksRegistry.sol"
  line: 176
  has: "function isRegisteredKey(uint8 provider, JWK memory jwk) public view returns (bool) {"
  says: "recovery modules ask whether a key is registered"
  for: [what, evidence-2]
- id: operator-roles
  call: "0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  fn: "rolesOf(address)(uint256)"
  args: ["0x0041d5c452acf9064466ea6b199d312ad5acce55"]
  is: "3"
  says: "the access manager holds the operator and guardian roles that schedule key changes"
  for: [justification, action, notes]
- id: am-admin
  call: "0x0041d5c452acf9064466ea6b199d312ad5acce55"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: ["0", "0x0652516cc3d74d56fd096b9d28db9c306b9113fc"]
  is: [true, 0]
  says: "one account holds the access manager's admin role at the block"
  for: [justification, action, notes]
- id: am-admin-eoa
  code: "0x0652516cc3d74d56fd096b9d28db9c306b9113fc"
  is: "empty"
  says: "that admin is a plain account, not a contract"
  for: [justification, action, notes]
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

This registry lists the RSA keys of login providers whose signed tokens can recover an account. Only its operator schedules key changes. Whoever factors a listed key can sign a token for any user of that provider.

## Evidence

- [scheduleUpdateJWKS](https://etherscan.io/address/0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde#code) lets only the operator role add a provider key.
- [isRegisteredKey](https://etherscan.io/address/0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde#code) answers recovery modules; a key is an RSA modulus and exponent.

## Reviewer notes

### Mechanism

scheduleUpdateJWKS (operator role) schedules a key; after the delay anyone executes it and registry[provider][kid] stores the key's hash. The operator and guardian roles belong to an access manager contract that acts on signatures from its role holders; one plain account holds its admin role at the block. Rated LOW: one operator changes the trusted keys.

### Checks

- eth_getCode at block 26,639,000: 6,192 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x0041d5c452acf9064466ea6b199d312ad5acce55
- Sourcify/Blockscout/Routescan for 0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde: verified, name JwksRegistry
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.

### Questions

- impact: what a forged document lets an app built on this do; left for the confirmer.
- Whether any provider key is registered at the block (only UpdatedKey logs show it; explorer leads show none).
