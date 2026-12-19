---
id: kettle-0d938d8a-rotate-signer-before-migrating
format: 2
title: Kettle auth signer must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored auth signer is checked by ecrecover only; its owner can replace it before its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  name: Kettle
  code: verified
  code_url: https://etherscan.io/address/0x0d938d8a4808c08827638289cda9310a2e17440f#code
  copies: 1
  admin: '0x85b3945744b2f7e7910ded1e9f61878d70c15efc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the auth signer with setAuthSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  file: contracts/Kettle.sol
  line: 19
  has: contract Kettle is
  says: the contract is named Kettle
  for:
  - name
- id: store
  source: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  file: contracts/OfferController.sol
  line: 19
  has: address public _AUTH_SIGNER;
  says: one auth signer is stored
  for:
  - what
- id: use
  source: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  file: contracts/OfferController.sol
  line: 192
  has: _verifyOfferAuthorization(authHash, _AUTH_SIGNER, signature);
  says: the auth signature is verified against the stored signer
  for:
  - what
- id: verify
  source: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  file: contracts/lib/Signatures.sol
  lines:
  - 316
  - 331
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: _verify recovers with ecrecover and reverts unless the result equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  file: contracts/OfferController.sol
  lines:
  - 26
  - 28
  has: function setAuthSigner(address authSigner) public onlyOwner {
  says: setAuthSigner replaces the signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  fn: owner()(address)
  is: '0x85b3945744B2F7e7910DEd1E9F61878D70C15EfC'
  says: the contract has a non-zero owner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x0d938d8a4808c08827638289cda9310a2e17440f'
  fn: _AUTH_SIGNER()(address)
  is: '0x8B572177c39f5998705546eF7F63c79F8cc26F2F'
  says: the stored auth signer
  for:
  - what
- id: signercode
  code: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  is: empty
  says: the signer holds no code
  for:
  - what
- id: signernonce
  nonce: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  is: 0
  says: the signer has sent no transactions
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
- who: r-0x0d938d8a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored auth signer is checked by ecrecover only; its owner can replace
    it before its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: Signatures.sol:316-331 _verify uses ecrecover vs stored _AUTH_SIGNER (OfferController:192), setAuthSigner onlyOwner, signer has no code/nonce 0."
  claims: "ff0d64bc0b6a8e9a8389dcfa87cfc960c3a859ee821a89bd0307609f439588bb"
related: []
---

## What happens

Kettle recovers each offer authorisation with ecrecover and compares it with one stored auth signer. If that signer's account moves to real code, its signatures stop matching. The owner can replace it with setAuthSigner. The stored signer holds no code and has sent no transactions.

## Evidence

- [_verify](https://etherscan.io/address/0x0d938d8a4808c08827638289cda9310a2e17440f#code) reverts unless the ecrecover result equals the stored signer.
- [setAuthSigner](https://etherscan.io/address/0x0d938d8a4808c08827638289cda9310a2e17440f#code) replaces the signer and is restricted to the owner.

## Reviewer notes

### Mechanism

use: the auth signature is checked against the stored signer. verify: _verify recovers with ecrecover and reverts unless equal to that signer. setter: setAuthSigner is onlyOwner. owner: owner() reads an address. signer/signercode/signernonce: the current signer's state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signercode shows the signer holds no code now, so nothing breaks until it moves to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
