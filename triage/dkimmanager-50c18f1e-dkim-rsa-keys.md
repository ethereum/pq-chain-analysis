---
id: dkimmanager-50c18f1e-dkim-rsa-keys
format: 2
title: DKIM key registry trusts RSA email keys an attacker could factor
status: candidate
severity: LOW
justification: Factoring a stored RSA modulus forges email proofs; the registry owner alone can replace the keys.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x50c18f1e36174e8bc852bc7a240c968ac11fba07"
  name: "DKIMManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfdac4435e163d98d6acaf2fc428c93356b8b29f9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Replace or remove the registered RSA keys, and move email proofs to a post-quantum scheme.
evidence_level: source
checks:
- id: set
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 12
  has: function upgradeDKIM(bytes memory name, bytes memory _dkim) public onlyOwner {
  says: Only the owner can set a domain's DKIM key.
  for: [what, evidence-1, justification, action]
- id: store
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 13
  has: allDkim[name] = _dkim;
  says: The key is stored per domain name.
  for: [what, evidence-1]
- id: get
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 16
  has: function dkim(bytes memory name) public view returns (bytes memory) {
  says: Anyone reads a domain's stored key with dkim(name).
  for: [what, evidence-2]
- id: owner
  call: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  fn: owner()(address)
  is: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  says: The registry has a set owner at the block.
  for: [justification, action]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related:
- dkimverifier-e69307f1-dkim-rsa-proofs
---

## What happens

This registry maps each email domain to its DKIM RSA modulus, for contracts that check email proofs. Whoever factors a registered modulus can sign emails that pass checks against it. Only the registry's owner can change a key.

## Evidence

- [upgradeDKIM](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) lets only the owner set a domain's DKIM key.
- [dkim](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) returns the stored key for a domain to any caller.

## Reviewer notes

### Mechanism

DKIMManager (Ownable) keeps a private mapping from a domain name to bytes, the DKIM RSA modulus. upgradeDKIM (line 12, onlyOwner) writes an entry; dkim(name) (line 16) returns it. Contracts that verify DKIM email proofs read the modulus here and pass it to an RSA check, so the registry decides which keys are trusted. DKIM keys are RSA (commonly 1024 or 2048 bits), which a factoring attacker can break. Rated LOW: one known operator, the owner, can change the setting.

### Checks

- eth_getCode at block 26,620,000: 1,523 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,620,000: 0xfdac4435e163d98d6acaf2fc428c93356b8b29f9
- Sourcify/Blockscout/Routescan for 0x50c18f1e36174e8bc852bc7a240c968ac11fba07: verified, name DKIMManager
- value at block 26,620,000: 0.00 ETH + 0 priced tokens = $0
- Related: the verifier that runs the RSA check is filed beside this entry.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.

### Questions

- impact: what a forged email proof lets a contract that trusts this registry do; left for the confirmer.
