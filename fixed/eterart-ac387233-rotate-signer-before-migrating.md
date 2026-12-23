---
id: eterart-ac387233-rotate-signer-before-migrating
format: 2
title: EterArt issuer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed mint trusts the stored issuer key; changeIssuer replaces it when the issuer calls.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  name: EterArt
  code: verified
  code_url: https://etherscan.io/address/0xac3872335ad27ec5b4d2b7d14058be4ef21011ff#code
  copies: 2
  family: abce641239cc17f5171af6d70e24a2f0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call changeIssuer with a new key before the issuer account takes real code.
evidence_level: source
checks:
- id: contract
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 44
  has: contract EterArt is ERC721
  says: the contract declaration
  for:
  - name
- id: name
  call: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  fn: name()(string)
  is: EterArt
  says: name() returns EterArt
  for:
  - what
- id: sign-decl
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 311
  has: function mint(
  says: the signed mint's declaration
  for:
  - evidence-1
  - what
- id: recover
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 324
  has: require(ecrecover(
  says: the signed mint requires an ecrecover result
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 324
  has: v, r, s) == _issuer);
  says: the ecrecover result is compared with _issuer
  for:
  - evidence-1
  - justification
  - what
- id: rotate-decl
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 209
  has: function changeIssuer(address _to)
  says: changeIssuer's declaration
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 210
  has: require(msg.sender == _issuer);
  says: changeIssuer requires the caller to be the issuer
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 211
  has: _issuer = _to;
  says: changeIssuer sets _issuer
  for:
  - action
  - evidence-2
  - justification
- id: twin-decl
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 302
  has: function mint(uint _tokenId, address _to)
  says: the direct mint's declaration
  for:
  - evidence-3
  - what
- id: twin-guard
  source: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  file: EterArt.sol
  line: 303
  has: require(msg.sender == _issuer);
  says: the direct mint requires the caller to be the issuer
  for:
  - evidence-3
  - what
- id: issuer
  call: '0xac3872335ad27ec5b4d2b7d14058be4ef21011ff'
  fn: issuer()(address)
  is: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  says: the stored issuer
  for:
  - what
- id: code
  code: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  is: empty
  says: the issuer has no code
  for:
  - what
- id: nonce
  nonce: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  is: 44
  says: the issuer has sent 44 transactions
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
- who: r-ac387233, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint trusts the stored issuer key; changeIssuer replaces it when
    the issuer calls. (candidate); the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint (EterArt.sol:324) compares ecrecover with _issuer, changeIssuer (209-211) and issuer-gated mint (302-303) read, issuer code empty, nonce 44."
  claims: "0095c4b5a5b1ffe66168066296bcddf34c786b86e2e0bf543c21941caf192bb6"
related: []
---

## What happens

The signed mint requires ecrecover of its signature to equal the stored issuer. The issuer can also call mint(uint _tokenId, address _to) directly, so the signed mint is one of two ways in. The issuer has no code and has sent 44 transactions.

## Evidence

- [mint](https://etherscan.io/address/0xac3872335ad27ec5b4d2b7d14058be4ef21011ff#code) requires ecrecover of the signature to equal _issuer.
- [changeIssuer](https://etherscan.io/address/0xac3872335ad27ec5b4d2b7d14058be4ef21011ff#code) sets _issuer when called by the current _issuer.
- [mint(uint _tokenId, address _to)](https://etherscan.io/address/0xac3872335ad27ec5b4d2b7d14058be4ef21011ff#code) requires the caller to be _issuer.

## Reviewer notes

### Mechanism

sign-decl, recover, ecdsa: the signed mint compares the ecrecover result with _issuer. rotate-decl, rotate, guard: changeIssuer sets _issuer under a msg.sender check. twin-decl, twin-guard: the direct mint is issuer-gated. issuer, code, nonce: the issuer read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### Questions

- Does the issuer's direct mint make the signed mint unnecessary? Not established by the checks here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
