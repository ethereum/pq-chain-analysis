---
id: realestatecontrollerprivate-e897eec2-rotate-signer-before-migrating
format: 2
title: Real estate mint checks stop if an issuer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an issuer key's account takes real code; the owner can authorize a new issuer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  name: RealEstateControllerPrivate
  code: verified
  code_url: https://etherscan.io/address/0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new issuer key with setIssuer and revoke the old one before moving an issuer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  file: contracts/controllers/RealEstateControllerPrivate.sol
  line: 63
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: validateMint recovers the signer of the property data with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issuer
  source: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  file: contracts/controllers/RealEstateControllerPrivate.sol
  line: 65
  has: require(authorizedIssuers[signer], "Invalid oracle signature");
  says: the recovered signer must be an authorized issuer
  for:
  - evidence-1
  - justification
  - what
- id: setissuer
  source: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  file: contracts/controllers/RealEstateControllerPrivate.sol
  lines:
  - 37
  - 38
  has: authorizedIssuers[_issuer] = _authorized;
  says: the owner sets or clears an issuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  fn: owner()(address)
  is: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  says: the owner that can call setIssuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: 59
  says: the owner key has sent 59 transactions, so it is live
  for:
  - what
- id: ownerissuer
  call: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  fn: authorizedIssuers(address)(bool)
  args:
  - '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: true
  says: the owner is an authorized issuer
  for:
  - what
- id: ctor-issuer
  source: '0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600'
  file: contracts/controllers/RealEstateControllerPrivate.sol
  line: 33
  has: authorizedIssuers[_issuer] = true;
  says: the constructor authorizes one issuer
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
- who: r-e897eec2, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RealEstateControllerPrivate: a mint check needs an authorized issuer''s ECDSA signature; the live
    owner, the only issuer, can change the list. The reader answered the author''s questions from the logs. PQ-17,
    INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMint needs an authorized issuer's ecrecover match; the live owner, itself the only issuer, adds or removes issuers by a direct call: PQ-17, INFORMATIONAL."
  claims: "f7897483033344c99e3e87bb8e473a4aeb767a0f0a38045e9d5f0446ecb595cc"
related: []
---

## What happens

This controller approves a real estate mint only when an issuer the owner authorized signs the property data with ECDSA. If that issuer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner, a live key, is an issuer and can add or remove issuers.

## Evidence

- [validateMint](https://etherscan.io/address/0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600#code) recovers the signer with ECDSA and requires it to be an authorized issuer.
- [setIssuer](https://etherscan.io/address/0xe897eec253fa14d0dd7bf8339b06d8c6b04cd600#code) lets the [owner](https://etherscan.io/address/0x03cfde06db9dd820ab0f467e43f93026afb2d277) add or remove issuers.

## Reviewer notes

### Mechanism

validateMint (lines 47-88) decodes the property hash, valuation, Merkle root, nullifier hash and an ECDSA signature, recovers the signer of the eth-signed hash of the first three (line 63) and requires authorizedIssuers[signer] (line 65). It then checks the nullifier, calls the Semaphore verifier when one is set, and returns the valuation. setIssuer (lines 37-40, onlyOwner) sets or clears an issuer; onlyOwner compares msg.sender, so the owner can call it directly even after its own account takes real code. At the block the owner is an account with no code and nonce 59, and it is an authorized issuer. The verifier is set to a contract. The constructor authorizes one issuer and no IssuerUpdated log exists up to block 26,440,000 (XATU), so the owner's account is the only issuer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an issuer with code: validateMint calls ECDSA.recover only (line 63) and the source has no isValidSignature.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: the Semaphore proof check uses a pairing-based verifier; that is a separate pre-quantum exposure, not this notice.
- Ruled out: upgrade: the address is not a proxy; issuers are replaced through setIssuer only.
- Ruled out: a use today: no call reached the contract from block 25,400,000 to 26,440,000 (XATU traces), so no caller of validateMint is named; the owner can still use it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
