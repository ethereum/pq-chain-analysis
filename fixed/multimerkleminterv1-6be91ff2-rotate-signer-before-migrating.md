---
id: multimerkleminterv1-6be91ff2-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signed mint recovers its signer with ECDSA; the artist's setter can replace the stored address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  name: MultiMerkleMinterV1
  code: verified
  code_url: https://etherscan.io/address/0x6be91ff26ab62b45eaedd06254b051589aa20a38#code
  copies: 2
  family: d5e222eabcc95a61f7e9be489f8dd876
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 44
  has: contract MultiMerkleMinterV1 is
  says: the contract's declaration line
  for:
  - name
- id: use
  source: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 418
  - 423
  has: _projectConfig.systemAddress
  says: the signed mint passes the project's stored system address to the signature check
  for:
  - what
- id: recover
  source: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 661
  - 673
  has: return signedHash.recover(signature) == _systemAddress;
  says: 'the whole check function: it recovers an address from the signature and compares it with the passed address'
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 655
  - 658
  has: function updateSystemAddress(uint256 _projectId, address _address) external onlyArtist(_projectId)
  says: the setter that stores a new system address for a project, guarded by onlyArtist
  for:
  - justification
- id: guard
  source: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 135
  - 138
  has: msg.sender == genArtCoreContract_Base.projectIdToArtistAddress(_projectId)
  says: the guard compares the caller with the artist address the core contract returns for the project
  for:
  - justification
- id: cfg
  call: '0x6be91ff26ab62b45eaedd06254b051589aa20a38'
  fn: projectConfig(uint256)(bool,bool,uint8,uint8,uint24,address)
  args:
  - 0
  is:
  - false
  - true
  - 5
  - 5
  - 26
  - '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  says: 'project 0 reads: flag false, price set, stage 5 of 5, max 26, stored signer 0xbba1...193b'
  for:
  - what
- id: signer-code
  code: '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  is: 0
  says: the stored signer has sent no transaction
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
- who: r-0x6be91ff2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed mint recovers its signer with ECDSA; the artist''s setter can replace
    the stored address. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: the signed mint passes the stored systemAddress to a recover-and-compare check (use, recover); project 0's stored signer has no code and nonce 0 (cfg, signer-code, signer-nonce); the artist-guarded setter replaces it. Live/closed state is not claimed; what was read is stated and the rest is an open question of a candidate (rule 6)."
  claims: "d2eff6f579154e428e5d1d623ef9dc901fd9e6fe751a307d7d60c989f1d22cf0"
related: []
---

## What happens

A mint call is signed; its signature must recover to the signer address stored for the project. For project 0 that address has no code and has sent no transaction; the stored stage id reads 5 of 5.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6be91ff26ab62b45eaedd06254b051589aa20a38#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

use: the signed mint passes the stored signer to the check; recover: the check recovers an address and compares it; setter and guard: the stored signer is replaced through the artist-guarded setter; cfg, signer-code, signer-nonce: the values read for project 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 branch is claimed: recover covers the whole function.

### Questions

- The price, nonce and allowlist inputs of a caller, and whether the minter filter lists this minter for project 0, are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
