---
id: feralfileexhibitionv4-2-be0a4e26-rotate-signer-before-migrating
format: 2
title: Signed bulk buys stop if the Feralfile signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A signed bulk buy needs the stored signer's ECDSA signature; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  name: FeralfileExhibitionV4_2
  code: verified
  code_url: https://etherscan.io/address/0xbe0a4e26a156b2a60cf515e86b3df9756dee1952#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  file: contracts/ECDSASigner.sol
  lines:
  - 27
  - 33
  has: return reqSigner == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  file: contracts/FeralfileArtworkV4_2.sol
  lines:
  - 104
  - 106
  has: if (!isValidSignature(message, r_, s_, v_)) {
  says: the bulk buy is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: selling-live
  call: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  fn: selling()(bool)
  is: true
  says: the sale is running at the block
  for:
  - what
- id: setter
  source: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  file: contracts/ECDSASigner.sol
  lines:
  - 37
  - 42
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the signer set at the block
  for:
  - evidence-2
- id: owner
  call: '0xbe0a4e26a156b2a60cf515e86b3df9756dee1952'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the owner that can rotate the key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be0a4e26-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the signature check can pass - quantity is a uint16 with no lower bound, so a sale
    with quantity 0 passes `balance < quantity` and reaches isValidSignature; selling() is true at block 26,438,999,
    so the function is not paused either.; disproof: the author read the balance but never read the `_selling` guard
    (FeralfileArtworkV4_2.sol lines 90-92), which is true at the block; the sale is live, not ended.; disproof:
    the stored signer 0xBEb9F810862c40A144925f568b1853d72Acc492F has no code  (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeralfileExhibitionV4_2 checks signed bulk buys with ECDASigner.isValidSignature, which recovers
    the sale data with ECDSA and requires the stored signer; setSigner replaces it under onlyOwner. PQ-17 migration
    notice, severity moved from the study''s LOW to INFORMATIONAL. Correction: my first draft removed the row on
    the ground that the sale could not run, and the refuter showed selling() is true and a zero-quantity sale reaches
    the signature check; the row is a card again, with a call check for the running sale.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed bulk buy recovers the sale data with ECDSA and requires the stored signer, which setSigner replaces under a live owner; selling() is true"
  claims: "527eba802e80377256c40df883b4a3243aa3f28471f5ef496cf0d295fed9a8ea"
related: []
---

## What happens

FeralfileExhibitionV4_2 sells artworks in bulk against a signature over the sale data that must recover to the stored signer. If that key takes real code the recovery returns nothing and signed bulk buys are refused until the owner sets a new signer.

## Evidence

- [buyBulkArtworks](https://etherscan.io/address/0xbe0a4e26a156b2a60cf515e86b3df9756dee1952#code) checks the sale data with ECDSA and requires it to recover to the stored signer.
- [setSigner](https://etherscan.io/address/0xbe0a4e26a156b2a60cf515e86b3df9756dee1952#code) lets the owner replace the key; at the block it is 0xBEb9…492F.

## Reviewer notes

### Mechanism

FeralfileArtworkV4_2.buyBulkArtworks (contracts/FeralfileArtworkV4_2.sol lines 84-110) requires _selling, then calls isValidSignature(message, r_, s_, v_) at line 105. ECDSASigner.isValidSignature (contracts/ECDSASigner.sol lines 21-34) recovers ECDSA.toEthSignedMessageHash(message_) with v, r, s and returns reqSigner == _signer. _signer is a private storage address (line 8) set in the constructor (lines 10-13) and replaced by setSigner under onlyOwner (lines 39-42).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on that address.
- Ruled out: a closed path: selling() is true at the block.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
