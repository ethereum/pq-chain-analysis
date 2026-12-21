---
id: commitstore-e4167750-rotate-signer-before-migrating
format: 2
title: CCIP commit store signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their own accounts to real code; the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  name: CommitStore
  project: chainlink
  code: verified
  code_url: https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setOCR2Config before that signer's account moves to real code.
evidence_level: source
checks:
- id: c1
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: Each report signature is recovered with ecrecover.
  for:
  - evidence-1
  - what
- id: f1
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  has: expectedNumSignatures = configInfo.f + 1;
  line: 228
  says: f+1 signatures are required.
  for:
  - what
- id: s-signer
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  line: 260
  says: Recovered signers must hold the Signer role.
  for:
  - evidence-1
  - what
- id: s-root
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/CommitStore.sol
  has: s_roots[report.merkleRoot] = block.timestamp;
  line: 231
  says: Accepted reports store a Merkle root.
  for:
  - what
- id: setcfg
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  has: onlyOwner {
  says: setOCR2Config is owner-only
  lines:
  - 113
  - 120
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tlcode
  code: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: contract
  says: the owner is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4167750, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCIP commit store signers must be replaced before moving to real code. This CCIP commit store
    accepts a report only with f+1 ECDSA signatures from its configured signers. Signers whose accounts move to
    real code stop counting; with fewer than f+1 left, commits stop until the owner timelock sets new signers. Replace
    a signer with setOCR2Config before that signer''s account moves to real code. INFORMATIONAL PQ-17 (confirmed),
    re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This CCIP commit store accepts a report only with f+1 ECDSA signatures from its configured signers. Signers whose accounts move to real code stop counting; with fewer than f+1 left, commits stop until the owner timelock sets new signers.

## Evidence

- [transmit](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) recovers each signature with ecrecover and requires the Signer role.
- [setOCR2Config](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) lets only the owner replace signers.

## Reviewer notes

### Mechanism

OCR2Base.transmit requires f+1 signatures (line 228), recovers each with ecrecover (line 256) and requires the Signer role (line 260); an accepted report stores a Merkle root (CommitStore line 231). setOCR2Config (lines 113-120, onlyOwner) replaces signers; the owner is the RBACTimelock 0x44835bbb, a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: transmit uses ecrecover only (line 256).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
