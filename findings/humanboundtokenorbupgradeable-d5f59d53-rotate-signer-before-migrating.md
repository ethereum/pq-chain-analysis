---
id: humanboundtokenorbupgradeable-d5f59d53-rotate-signer-before-migrating
format: 2
title: Server signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A stored server signer is trusted by ECDSA recovery; the owner can replace it by a function.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5f59d53e9bd3e66c3103ad06b15458e01fae309'
  name: HumanBoundTokenOrbUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xc5f85861875db14e6588bff904b6dca39d501d9c#code
  proxy_of: '0xc5f85861875db14e6588bff904b6dca39d501d9c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd4696c08eba8d34b96ded66ab9f0987599564e3c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the server signer with setServerSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc5f85861875db14e6588bff904b6dca39d501d9c'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  lines:
  - 117
  - 119
  has: require(signer == serverSigner, "Invalid server signature");
  says: mint compares the recovered ECDSA signer with serverSigner
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xc5f85861875db14e6588bff904b6dca39d501d9c'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  lines:
  - 100
  - 104
  has: require(block.timestamp <= data.deadline, "Signature expired");
  says: mint's first guards read the call's deadline and nonce
  for:
  - notes
- id: signer
  call: '0xd5f59d53e9bd3e66c3103ad06b15458e01fae309'
  fn: serverSigner()(address)
  is: '0x2EF2e81F3E31f28D9aC494f8C572aAA338c15199'
  says: the stored server signer
  for:
  - what
- id: signercode
  code: '0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: setter
  source: '0xc5f85861875db14e6588bff904b6dca39d501d9c'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  lines:
  - 79
  - 79
  has: function setServerSigner(address newServerSigner) external onlyOwner {
  says: the setter is owner-guarded
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd5f59d53e9bd3e66c3103ad06b15458e01fae309'
  fn: owner()(address)
  is: '0xD4696C08eba8D34b96deD66ab9f0987599564e3C'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xd4696c08eba8d34b96ded66ab9f0987599564e3c'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: mintfn
  source: '0xc5f85861875db14e6588bff904b6dca39d501d9c'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  lines:
  - 100
  - 100
  has: function mint(MintData calldata data) external {
  says: mint is the function that takes the signed data
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd5f59d53, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored server signer is trusted by ECDSA recovery; the owner can replace
    it by a function.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (src/HumanBoundTokenOrbUpgradeable.sol:100-119) is permissionless, no pause or sale guard, and requires ECDSA recovery == serverSigner; setServerSigner is onlyOwner (line 79); signer and owner have no code."
  claims: "03dd04bdb14c9e608f6320590fe1d93d044e931a8deb570584e7cd4a2f4e55cd"
related: []
---

## What happens

A signature that recovers to the stored server signer lets mint run. The signer reads an account with no code and no sent transactions. The owner, an account with no code, can replace it with setServerSigner.

## Evidence

- [mint](https://etherscan.io/address/0xc5f85861875db14e6588bff904b6dca39d501d9c#code) compares the recovered address with serverSigner.

## Reviewer notes

### Mechanism

mintfn, recover: mint recovers the digest signer with ECDSA and compares it with serverSigner. signer, signercode, signernonce: the stored signer, its code and its nonce. setter, owner, ownercode: the setter's guard, the owner read, its code. guards: mint reads its deadline and nonce from its arguments.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: guards shows that the first guards of mint read the call's own deadline and nonce arguments; no other guard was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
