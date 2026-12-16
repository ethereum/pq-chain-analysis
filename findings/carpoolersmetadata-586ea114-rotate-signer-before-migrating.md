---
id: carpoolersmetadata-586ea114-rotate-signer-before-migrating
format: 2
title: Score signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Score submission stops working if the signer account moves to real code; a stored-signer setter exists.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  name: CarpoolersMetadata
  code: verified
  code_url: https://etherscan.io/address/0x586ea114da4f64ad564458fe36eb9908a3e36d23#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cb8d03ac40f952c394564981d809559417bada0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  file: src/CarpoolersMetadata.sol
  line: 227
  has: address recovered = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  file: src/CarpoolersMetadata.sol
  line: 228
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: guards
  source: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  file: src/CarpoolersMetadata.sol
  lines:
  - 215
  - 216
  has: if (usedNonces[nonce]) revert NonceAlreadyUsed();
  says: submitScore reverts on an expired deadline or a used nonce
  for:
  - what
- id: setter
  source: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  file: src/CarpoolersMetadata.sol
  line: 255
  has: function setSigner(address newSigner) external onlyOwner {
  says: setSigner is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: enabled
  call: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  fn: scoreEnabled()(bool)
  is: true
  says: scoreEnabled reads true
  for:
  - what
- id: signer
  call: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  fn: signer()(address)
  is: '0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1'
  says: the stored signer
  for:
  - notes
- id: signercode
  code: '0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1'
  is: 1187
  says: the signer account has sent 1187 transactions
  for:
  - what
- id: owner
  call: '0x586ea114da4f64ad564458fe36eb9908a3e36d23'
  fn: owner()(address)
  is: '0x5cb8d03ac40f952c394564981d809559417bada0'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x5cb8d03ac40f952c394564981d809559417bada0'
  is: empty
  says: the owner account has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x586ea114, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Score submission stops working if the signer account moves to real code;
    a stored-signer setter exists.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitScore (CarpoolersMetadata.sol:227-228) requires ECDSA-recovered == signer; signer has no code, nonce 1187, scoreEnabled true; setSigner onlyOwner (line 255)"
  claims: "417a646123311e07915bc568b3a62539f7a8301542c2a13e87593a62ee6213af"
related: []
---

## What happens

submitScore recovers the signer of a score with ECDSA and requires it to equal the stored signer. The signer account has no code and has sent 1187 transactions; scoreEnabled reads true. Each submission also needs an unexpired deadline and an unused nonce.

## Evidence

- [submitScore](https://etherscan.io/address/0x586ea114da4f64ad564458fe36eb9908a3e36d23#code) compares the ECDSA-recovered address with signer.
- [setSigner](https://etherscan.io/address/0x586ea114da4f64ad564458fe36eb9908a3e36d23#code) is guarded by onlyOwner.

## Reviewer notes

### Mechanism

recover and cmp show the recovery and the comparison; setter shows the owner-only setter; signer reads the stored signer, signercode and signernonce read that account; enabled and guards show the flag, deadline and nonce guards.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
