---
id: biconomytokenpaymaster-0000023d-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Accepts only the stored signer's ECDSA signature; the owner can replace that key before it moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  name: BiconomyTokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x0000023d6c240ae3c9610d519510004d2616c9ec#code
  copies: 2
  family: 2bd26efcef9fdf011178c03f60e0649f
  upgradeable: 'no'
  admin: '0x2cf491602ad22944d9047282abc00d3e52f56b37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifying signer with setVerifyingSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  file: contracts/token/BiconomyTokenPaymaster.sol
  line: 32
  has: contract BiconomyTokenPaymaster is
  says: the contract declaration
  for:
  - name
- id: ecdsa
  source: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  file: contracts/token/BiconomyTokenPaymaster.sol
  line: 486
  has: if (verifyingSigner != _hash.recover(signature)) {
  says: a signature that does not recover to the stored signer fails validation
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  file: contracts/token/BiconomyTokenPaymaster.sol
  lines:
  - 156
  - 158
  has: function setVerifyingSigner(
  says: setVerifyingSigner is restricted to the owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  fn: owner()(address)
  args: []
  is: '0x2cf491602ad22944D9047282aBC00D3e52F56B37'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x0000023d6c240ae3c9610d519510004d2616c9ec'
  fn: verifyingSigner()(address)
  args: []
  is: '0x9FF0B97C9FAd35c74a22fb714b4fCA644d850C60'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x9ff0b97c9fad35c74a22fb714b4fca644d850c60'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x9ff0b97c9fad35c74a22fb714b4fca644d850c60'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0000023d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: line 486 compares verifyingSigner with the recovered address; setVerifyingSigner is onlyOwner (156-158); signer has no code and nonce 0 at the block"
  claims: "d17a204f9c4f2754d3dd90a2fea727705905b38b55199cc848091835c8b86500"
related: []
---

## What happens

The paymaster accepts a request only if its signature recovers to the stored verifying signer. That signer account holds no code and has sent no transaction; the owner can replace it.

## Evidence

- [The check](https://etherscan.io/address/0x0000023d6c240ae3c9610d519510004d2616c9ec#code) compares the stored signer with the recovered address.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with the stored signer; signer reads it; setter shows the owner-only replacement; owner reads the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: ecdsa is the only signature comparison in the function lines it cites.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
