---
id: kettle-b95fb494-rotate-signer-before-migrating
format: 2
title: Kettle's authorization signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Matching works until the signer moves to real code; the owner can replace the stored signer before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  name: Kettle
  code: verified
  code_url: https://etherscan.io/address/0xb95fb494781c1faa87859f54f7bb5e15d71bd835#code
  copies: 1
  admin: '0x7cb76096b18cbc0b4de77f8af5990faea5eedd91'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setAuthSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/Kettle.sol
  line: 33
  has: contract Kettle is
  says: the contract is named Kettle
  for:
  - name
  - what
- id: authcall
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/OfferController.sol
  line: 192
  has: _verifyOfferAuthorization(authHash, _AUTH_SIGNER, signature);
  says: the authorization check receives the stored signer
  for:
  - what
- id: ecrecover
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/lib/Signatures.sol
  line: 327
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/lib/Signatures.sol
  line: 328
  has: signer != recoveredSigner
  says: the recovered address is compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: storedvar
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/OfferController.sol
  line: 19
  has: address public _AUTH_SIGNER;
  says: one stored address holds the authorization signer
  for:
  - what
- id: setter
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/OfferController.sol
  line: 26
  has: function setAuthSigner(address authSigner) public onlyOwner {
  says: the setter is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter2
  source: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  file: contracts/OfferController.sol
  line: 27
  has: _AUTH_SIGNER = authSigner;
  says: the setter replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerget
  call: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  fn: owner()(address)
  is: '0x7cb76096B18cBc0b4dE77f8aF5990faeA5EeDd91'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xb95fb494781c1faa87859f54f7bb5e15d71bd835'
  fn: _AUTH_SIGNER()(address)
  is: '0x8B572177c39f5998705546eF7F63c79F8cc26F2F'
  says: the stored signer at the block
  for:
  - evidence-3
  - what
- id: sigcode
  code: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  is: empty
  says: the stored signer has no code
  for:
  - evidence-3
  - what
- id: signonce
  nonce: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  is: 0
  says: the stored signer has sent no transactions
  for:
  - evidence-3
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
- who: r-0xb95fb494, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Matching works until the signer moves to real code; the owner can replace
    the stored signer before that.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signature.sol:327-328 ecrecover vs stored _AUTH_SIGNER (OfferController.sol:192); setAuthSigner onlyOwner (26-27); signer has no code, nonce 0; no ERC-1271 claim made."
  claims: "7441933d4a198dad2ddd55eef919596c9d8c8ecffa97aa57d81931edb8278a54"
related: []
---

## What happens

Kettle compares the address recovered from an offer authorization with one stored signer. The owner can replace it with setAuthSigner. The stored signer reads as an account with no code and no sent transactions. A signer that moves to real code stops matching.

## Evidence

- [The signature check](https://etherscan.io/address/0xb95fb494781c1faa87859f54f7bb5e15d71bd835#code) recovers the signer with ecrecover and compares it with the stored signer.
- [setAuthSigner](https://etherscan.io/address/0xb95fb494781c1faa87859f54f7bb5e15d71bd835#code) is owner-only and replaces the stored signer.
- [The stored signer](https://etherscan.io/address/0x8B572177c39f5998705546eF7F63c79F8cc26F2F) has no code and has sent no transactions.

## Reviewer notes

### Mechanism

The authorization check (authcall) passes the stored signer (storedvar) to the signature check, which recovers with ecrecover (ecrecover) and compares the result with that signer (cmp). The owner (ownerget) can call the setter (setter, setter2). The signer read (signer) has no code (sigcode) and no sent transactions (signonce).

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
