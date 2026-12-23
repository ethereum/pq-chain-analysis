---
id: keystoneforwarder-0b93082d-rotate-signer-before-migrating
format: 2
title: Keystone forwarder DON signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their own accounts to real code; the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  name: KeystoneForwarder
  project: chainlink
  code: verified
  code_url: https://etherscan.io/address/0x0b93082d9b3c7c97facd250082899bacf3af3885#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4044a864754760c37200e3a76d1953512ee18da8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a DON signer with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: c1
  source: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  file: src/v0.8/keystone/KeystoneForwarder.sol
  line: 288
  has: address signer = ecrecover(
  says: report recovers each signer with ecrecover.
  for:
  - evidence-1
  - what
- id: sig-count
  source: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  file: src/v0.8/keystone/KeystoneForwarder.sol
  has: if (f + 1 != signatures.length) revert InvalidSignatureCount(f + 1, signatures.length);
  line: 280
  says: Report needs exactly f+1 signatures.
  for:
  - what
- id: sig-check
  source: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  file: src/v0.8/keystone/KeystoneForwarder.sol
  has: if (index == 0) revert InvalidSigner(signer);
  line: 297
  says: Recovered signer must be in the configured DON set.
  for:
  - evidence-1
  - what
- id: owner-config
  source: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  file: src/v0.8/keystone/KeystoneForwarder.sol
  has: function setConfig(uint32 donId, uint32 configVersion, uint8 f, address[] calldata signers) external onlyOwner
    {
  line: 224
  says: Only the owner sets the DON signer configuration.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  fn: owner()(address)
  is: '0x4044a864754760c37200e3a76d1953512ee18da8'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4044a864754760c37200e3a76d1953512ee18da8'
  is: contract
  says: the owner is a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b93082d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Keystone forwarder DON signers must be replaced before moving to real code. This Chainlink Keystone
    forwarder delivers a workflow report only with f+1 ECDSA signatures from the DON''s configured signers. A signer
    whose account moves to real code stops counting; once fewer than f+1 can sign, reports stop until the owner
    sets new signers. Replace a DON signer with setConfig before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This Chainlink Keystone forwarder delivers a workflow report only with f+1 ECDSA signatures from the DON's configured signers. A signer whose account moves to real code stops counting; once fewer than f+1 can sign, reports stop until the owner sets new signers.

## Evidence

- [report](https://etherscan.io/address/0x0b93082d9b3c7c97facd250082899bacf3af3885#code) recovers each signature with ecrecover and requires a configured signer.
- [setConfig](https://etherscan.io/address/0x0b93082d9b3c7c97facd250082899bacf3af3885#code) lets only the owner replace a DON's signers.

## Reviewer notes

### Mechanism

report requires exactly f+1 signatures (line 280), recovers each with ecrecover (line 288) and requires a configured signer of that DON (line 297). setConfig (line 224, onlyOwner) replaces a DON's signer list; the owner is 0x4044a864 (a contract). The forwarder holds nothing; the receivers it calls rely on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: report uses ecrecover only (line 288).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
