---
id: ownedupgradeabilityxbridgeproxy-47ddb6a4-signer-quorum
format: 2
title: "XBridge pays out on seven signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Seven forged keys pay out what the bridge holds once it reopens; the owner can upgrade the proxy."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  name: "OwnedUpgradeabilityXBridgeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x47ddb6a433b76117a98fbeab5320d8b67d468e31#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signatures before it reopens."
evidence_level: source
checks:
- id: "impl"
  call: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  fn: "implementation()(address)"
  is: "0x354CCA2F55ddE182d36fE34D673430E226a3cB8C"
  says: "the proxy runs XBridge at 0x354cca2f at the block"
  for:
  - evidence-1
- id: "all"
  source: "0x354cca2f55dde182d36fe34d673430e226a3cb8c"
  file: "contracts/XBridge4.sol"
  lines: [363, 364]
  has: "require(sigR.length == len && sigS.length == len && sigV.length == len, \"INVALID_NUMBER_OF_SIGNERS\");"
  says: "verify needs one signature per stored signer"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x354cca2f55dde182d36fe34d673430e226a3cb8c"
  file: "contracts/XBridge4.sol"
  line: 367
  has: "address signer = ecrecover(hash, sigV[i], sigR[i], sigS[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x354cca2f55dde182d36fe34d673430e226a3cb8c"
  file: "contracts/XBridge4.sol"
  line: 369
  has: "require(admin[i] == signer, \"INVALID_VALIDATOR\");"
  says: "each recovered address must equal the stored signer at its position"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x354cca2f55dde182d36fe34d673430e226a3cb8c"
  file: "contracts/XBridge4.sol"
  lines: [558, 563]
  has: "admin = newAdmin;"
  says: "changeAdmin, owner only, replaces the signer list"
  for:
  - evidence-2
- id: "owner"
  call: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  fn: "owner()(address)"
  from: "0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD"
  is: "0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD"
  says: "the XBridge owner is 0xfe6bb165"
  for:
  - evidence-2
- id: "unlockcall"
  source: "0x354cca2f55dde182d36fe34d673430e226a3cb8c"
  file: "contracts/XBridge4.sol"
  lines: [205, 206]
  has: "require(success, \"INVALID_RECOVERED_SIGNER\");"
  says: "unlock pays out only after verify accepts the signatures"
  for:
  - what
- id: "maint"
  call: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  fn: "maintenance()(bool)"
  is: true
  says: "the proxy is in maintenance at the block"
  for:
  - what
- id: "powner"
  call: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  fn: "proxyOwner()(address)"
  is: "0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD"
  says: "the proxy owner is the same account"
  for:
  - justification
  - action
- id: "setmaint"
  source: "0x47ddb6a433b76117a98fbeab5320d8b67d468e31"
  file: "contracts/OwnedUpgradeabilityProxyFactory.sol"
  line: 52
  has: "function setMaintenance(bool _maintenance) external onlyProxyOwner {"
  says: "the proxy owner can lift maintenance"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify needs one ecrecover match per stored signer (363-369) before unlock pays; the proxy is in maintenance and its owner, the same account, can lift it"
  claims: "b67fbed02a55489a7a56d9913db0d61d2ae30fcd72f9434ecc68dfdaecd954af"
related:
- ownedupgradeabilityxbridgeproxy-47ddb6a4-rotate-signer-before-migrating
---

## What happens

This bridge pays out a transfer when all seven of its stored signers have signed it with ECDSA. It is in maintenance, so only its owner can call it. Once it reopens, a quantum attacker who derives the seven keys can take what it holds.

## Evidence

- [verify](https://etherscan.io/address/0x354cca2f55dde182d36fe34d673430e226a3cb8c#code) recovers every signature with ecrecover and requires it to equal the stored signer at the same position.
- [changeAdmin](https://etherscan.io/address/0x354cca2f55dde182d36fe34d673430e226a3cb8c#code) lets the owner replace the signer list; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

unlock (lines 185-206) calls verify, which requires exactly one signature per stored signer (lines 363-364), recovers each with ecrecover over an EIP-191 hash (line 367) and requires it to equal admin[i] (line 369). changeAdmin (lines 558-563, onlyOwner) replaces the list with at least three addresses. The XBridge owner and the proxy owner are the same externally owned account (nonce 199). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy's owner.

### Checks

- eth_getCode at block 26,700,000: 1,516 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x47ddb6a433b76117a98fbeab5320d8b67d468e31: verified, name OwnedUpgradeabilityXBridgeProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
