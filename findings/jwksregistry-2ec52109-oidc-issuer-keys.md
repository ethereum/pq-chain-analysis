---
id: jwksregistry-2ec52109-oidc-issuer-keys
format: 2
title: Login-provider key registry trusts RSA keys a quantum attacker could factor
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x2ec521092e00ef24869da34ea9eaafd3548e9026"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2ec521092e00ef24869da34ea9eaafd3548e9026#code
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
impact: liveness
action: Register only provider keys you can withdraw quickly, and move recovery to post-quantum keys once providers offer them.
evidence_level: bytecode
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
  call: "0x2ec521092e00ef24869da34ea9eaafd3548e9026"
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
- id: no-key
  logs: "0x2ec521092e00ef24869da34ea9eaafd3548e9026"
  topic: "0x21e248e9289635590343319b7de16cc7b6239a8770da47fe21aae72f8bdee4cd"
  from: 23285559
  count: 0
  says: "no UpdatedKey event from the registry's creation to the block: no provider key was ever registered"
  for: [what, notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000002ec521092e00ef24869da34ea9eaafd3548e9026"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xcc9efb66ced5f864e410acae4c8abec3db35fca3fd6263f99dc05f62a0397aae"
  says: "this contract's code hashes to this"
  for: [evidence-1, evidence-2, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000007eea0cfe57c910b3e8e9b278edbfd1eafd80dcde"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xcc9efb66ced5f864e410acae4c8abec3db35fca3fd6263f99dc05f62a0397aae"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [evidence-1, evidence-2, justification, what]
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
  note: "tools/verify_card.py, another model, from --prepare: no UpdatedKey event from creation leaves the key store empty, so nothing passes isRegisteredKey today; one operator schedules a key to open the path"
  claims: "6610aecb70c32f5090c5939ffd6370792f9da108e21ac89e732f8011561f2772"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "c476879af12152e6458f051d3253b2908363b01f8411dab813aac6992bcd03d9"
related: []
---

## What happens

This registry lists the RSA keys of login providers whose signed tokens can recover an account. Only its operator schedules key changes, and no key is registered at the block. Once a key is listed, whoever factors it can sign a token for any user of that provider.

## Evidence

- [scheduleUpdateJWKS](https://etherscan.io/address/0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde#code) lets only the operator role add a provider key.
- [isRegisteredKey](https://etherscan.io/address/0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde#code) answers recovery modules; a key is an RSA modulus and exponent.

## Reviewer notes

### Mechanism

scheduleUpdateJWKS (operator role) schedules a key; after the delay anyone executes it and registry[provider][kid] stores the key's hash. The operator and guardian roles belong to an access manager contract that acts on signatures from its role holders; one plain account holds its admin role at the block. No UpdatedKey event exists from the registry's creation (block 23,285,559) to the card block, so nothing can pass isRegisteredKey today; the operator scheduling a key is the step that opens the path. Rated LOW: one operator changes the trusted keys.

### Checks

- eth_getCode at block 26,639,000: 6,192 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x0041d5c452acf9064466ea6b199d312ad5acce55
- Etherscan shows source for 0x2ec521092e00ef24869da34ea9eaafd3548e9026 only as a Similar Match of 0x7eea0cfe57c910b3e8e9b278edbfd1eafd80dcde (JwksRegistry), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- eth_getLogs UpdatedKey from creation block 23,285,559 to 26,639,000: 0 events

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read UpdatedKey logs from creation to the card block: none. Impact set to liveness; the registry holds no funds and its key store is empty at the block.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
