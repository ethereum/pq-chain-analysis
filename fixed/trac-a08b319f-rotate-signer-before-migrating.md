---
id: trac-a08b319f-rotate-signer-before-migrating
format: 2
title: TRAC trait updates stop if the verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  name: TRAC
  code: verified
  code_url: https://etherscan.io/address/0x7a915cfc6675c0fad584159b7299d5fc7109df29#code
  proxy_of: '0x7a915cfc6675c0fad584159b7299d5fc7109df29'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcab67698ad70253b1bd49a62f74caca7543d925f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before the current verifier account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7a915cfc6675c0fad584159b7299d5fc7109df29'
  file: contracts/TRAC.sol
  lines:
  - 330
  - 334
  has: signature) == _verifier, "verification failure");
  says: setMetadata accepts only a signature that recovers to the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x7a915cfc6675c0fad584159b7299d5fc7109df29'
  file: contracts/TRAC.sol
  line: 331
  has: require(ownerOf(token) == msg.sender, "must be owner");
  says: only the token's holder can call setMetadata
  for:
  - what
  - whose
- id: burn-line
  source: '0x7a915cfc6675c0fad584159b7299d5fc7109df29'
  file: contracts/TRAC.sol
  lines:
  - 335
  - 336
  has: _credit.burn(msg.sender, cost);
  says: the holder pays in CREDIT and the trait is stored
  for:
  - evidence-1
  - what
  - whose
- id: setter
  source: '0x7a915cfc6675c0fad584159b7299d5fc7109df29'
  file: contracts/TRAC.sol
  lines:
  - 316
  - 318
  has: function setVerifier(address verifier) external onlyOwner {
  says: the owner can replace the verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  storage: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  slot: 308
  is: '0x0000000000000000000000009144f297042ed6bab39d21868c70f2b72c878221'
  says: the verifier is set at the block
  for:
  - what
- id: verifier-code
  code: '0x9144f297042ed6bab39d21868c70f2b72c878221'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: owner
  call: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  fn: owner()(address)
  is: '0x8047C50CB373610c963bD69E44d707b5B78D2Ac6'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x8047c50cb373610c963bd69e44d707b5b78d2ac6'
  is: 125
  says: the owner account has sent transactions, so it is live
  for:
  - notes
- id: credit
  storage: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  slot: 307
  is: '0x000000000000000000000000eceabe75639e063efbd67c2bcf217731869b025d'
  says: the CREDIT token setMetadata burns from is set
  for:
  - notes
- id: burn-ok
  call: '0xeceabe75639e063efbd67c2bcf217731869b025d'
  data: '0x9dc29fac000000000000000000000000a65edca2f23386090b4c10a0c274ab26214136eb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  is: 0x
  says: CREDIT accepts a burn called by this proxy at the block
  for:
  - notes
- id: burn-guard
  call: '0xeceabe75639e063efbd67c2bcf217731869b025d'
  data: '0x9dc29fac000000000000000000000000a65edca2f23386090b4c10a0c274ab26214136eb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: only trac
  says: CREDIT refuses burns from other callers
  for:
  - notes
- id: supply
  call: '0xa08b319f0f09ae8261db2034d43bf40c673f0ad0'
  fn: totalSupply()(uint256)
  is: 8012
  says: 8,012 tokens exist, so holders can call setMetadata
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-a08b319f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; TRAC proxy setMetadata needs the stored verifier''s ECDSA signature;
    the live owner can setVerifier (or upgrade). Live: 8,012 tokens, no pause. Added by reader-76 step 5. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setMetadata requires recovery to stored verifier, owner setVerifier; live: 8,012 tokens, no pause"
  claims: "a1a7ca0c8813e9b58ba1ef43e48c0190e230597c4414771dbc7a31c0571e6a8a"
related: []
---

## What happens

This NFT collection lets a token holder change its traits, paid in CREDIT, only with an ECDSA signature from one stored verifier key. If that verifier account takes real code, every update fails until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- [setMetadata](https://etherscan.io/address/0x7a915cfc6675c0fad584159b7299d5fc7109df29#code) requires the recovered signer to equal the stored verifier, then burns the holder's CREDIT.
- [setVerifier](https://etherscan.io/address/0x7a915cfc6675c0fad584159b7299d5fc7109df29#code) lets the owner replace the verifier; the owner is the account 0x8047…2ac6.

## Reviewer notes

### Mechanism

The proxy runs TRAC (0x7a915cfc). setMetadata (TRAC.sol lines 330-337) requires the caller to own the token, recovers the signer of an eth-signed hash of (sender, token, key, id, cost) with OpenZeppelin ECDSA, which calls ecrecover, and requires it to equal _verifier (storage slot 308, read through the proxy: 0x9144f297…8221, an account with no code and nonce 0). It then calls CREDIT burn(sender, cost) and stores the trait id. CREDIT's burn reverts with 'only trac' for other callers and succeeds when called from this proxy at the block, so the path is open; no flag or pause guards it, and 8,012 tokens exist. setVerifier (lines 316-318, onlyOwner) replaces the key; the owner (slot 201) is 0x8047…2ac6, an account with no code and nonce 125, which also owns the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a verifier with code: setMetadata has none, and _metadataKeys is written only at line 336.
- Ruled out: a dead owner: owner() is 0x8047…2ac6 with nonce 125, so setVerifier can be called.
- Ruled out: a closed path: claimActive does not guard setMetadata, CREDIT accepts burns from this proxy at the block, and the verifier is set.
- Ruled out: the old note's logic 0x29b40582: the proxy's implementation slot now holds 0x7a915cfc, whose verified source is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
