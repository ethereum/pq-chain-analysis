---
id: genesiskey-a3183a3c-rotate-signer-before-migrating
format: 2
title: Stored signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is an address with no code, and the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  name: GenesisKey
  code: verified
  code_url: https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code
  proxy_of: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56c67dc117e04792e4fa303abffa772c23b86575'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: proxy-slot
  storage: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  says: the proxy's implementation slot holds the implementation whose source is cited
  for:
  - notes
- id: verify-head
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  line: 184
  has: function verifySignature(bytes32 hash, bytes memory signature) public view returns (bool) {
  says: the header of the signature check
  for:
  - evidence-1
- id: verify
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  lines:
  - 184
  - 186
  has: return signerAddress == hash.recover(signature);
  says: the whole function recovers the signature and compares the recovered address with the stored signer
  for:
  - evidence-1
  - what
- id: bid-sig
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  line: 283
  has: require(verifySignature(hash, signature) && !cancelledOrFinalized[hash]
  says: the sale call requires the signature check to pass
  for:
  - what
- id: sale-req
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  line: 284
  has: 'require(startPublicSale, "GEN_KEY: invalid time");'
  says: the sale call requires the sale flag
  for:
  - what
- id: setter
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  lines:
  - 165
  - 167
  has: signerAddress = _signer;
  says: setSigner assigns the stored signer
  for:
  - evidence-2
- id: owner-mod
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  lines:
  - 65
  - 68
  has: 'require(msg.sender == owner, "GEN_KEY: !AUTH");'
  says: onlyOwner requires the caller to be owner
  for:
  - evidence-2
- id: signer
  call: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  fn: signerAddress()(address)
  is: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  is: empty
  says: the signer address holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  is: 0
  says: the signer address has sent no transaction
  for:
  - what
- id: sale-flag
  call: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  fn: startPublicSale()(bool)
  is: false
  says: the sale flag reads false
  for:
  - what
- id: owner
  call: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  fn: owner()(address)
  is: '0x56c67dc117e04792e4fa303abffa772c23b86575'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x56c67dc117e04792e4fa303abffa772c23b86575'
  is: empty
  says: the owner address holds no code
  for:
  - notes
- id: rotate-guard
  call: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  fn: setSigner(address)
  args:
  - '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'GEN_KEY: !AUTH'
  says: setSigner from a stranger reverts with the owner-check message
  for:
  - justification
  - what
- id: rotate-ok
  call: '0xa3183a3c0998e0ec79ab043d094bb1ace31c9518'
  from: '0x56c67dc117e04792e4fa303abffa772c23b86575'
  reverts: false
  says: the same call from the owner passes
  data: '0x6c19e7830000000000000000000000009efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa3183a3c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is an address with no code, and the owner can replace
    it.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verify/bid-sig/sale-req read the signer compare and sale flag requirement, signer/signer-code/signer-nonce/sale-flag read the state, setter/owner-mod/rotate-guard/rotate-ok read the owner-guarded rotation; sale flag false states the path is dormant."
  claims: "c032e42cfd6d456c3030814bca2a9208160d51b20157cad9b1d9ceb5c2dfb35d"
related: []
---

## What happens

A signed sale call must recover with ECDSA to the stored signer address, which has no code and has sent no transaction. The sale flag reads false and the sale call requires it true; the owner can replace the signer.

## Evidence

- [The signature check](https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code) compares the recovered address with the stored signer.
- [The setter](https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code) replaces the stored signer and is guarded by an owner check.

## Reviewer notes

### Mechanism

The proxy's implementation slot holds the implementation (proxy-slot); verify-head and verify show the recovered address compared with signerAddress; bid-sig requires it in the sale call, sale-req requires the sale flag; setter and owner-mod show the owner-guarded replacement, rotate-guard and rotate-ok show it from a stranger and from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signature check body is the one line shown in verify; no other branch appears in it.
- Ruled out: The owner reads as an account with no code (owner-code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
