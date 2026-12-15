---
id: trlabbuynowv1-b1d80815-rotate-signer-before-migrating
format: 2
title: Purchase signers must rotate keys before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner's addSigner and removeSigner replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  name: TRLabBuyNowV1
  code: verified
  code_url: https://etherscan.io/address/0xb1d80815212a191d2576d5b2d25ed6db86905e00#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call addSigner for a new key and removeSigner for the old one before a signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/TRLabBuyNowV1.sol
  line: 18
  has: contract TRLabBuyNowV1 is
  says: the contract declaration
  for:
  - name
- id: buynow
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/TRLabBuyNowV1.sol
  line: 89
  has: require(_verifySignedMessage(messageHash, v, r, s)
  says: buyNow requires the signed message check
  for:
  - what
- id: modpaused
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/TRLabBuyNowV1.sol
  line: 86
  has: whenNotPaused
  says: buyNow carries the whenNotPaused modifier
  for:
  - what
- id: recover
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/base/SignerRole.sol
  lines:
  - 45
  - 46
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(messageHash), v, r, s);
  says: the signature is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: isigner
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/base/SignerRole.sol
  line: 46
  has: return isSigner(recoveredSigner);
  says: the recovered address is checked with isSigner
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/TRLabBuyNowV1.sol
  line: 44
  has: function addSigner(address account) public override onlyOwner
  says: addSigner is owner-only
  for:
  - action
  - justification
- id: remove
  source: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  file: contracts/TRLabBuyNowV1.sol
  line: 50
  has: function removeSigner(address account) public onlyOwner
  says: removeSigner is owner-only
  for:
  - action
  - justification
- id: owner
  call: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  fn: owner()(address)
  is: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-signer
  call: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  fn: isSigner(address)(bool)
  args:
  - '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: true
  says: isSigner returns true for the owner
  for:
  - what
- id: owner-eoa
  code: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0xb1d80815212a191d2576d5b2d25ed6db86905e00'
  fn: paused()(bool)
  is: false
  says: paused() returns false at the block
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
- who: r-0xb1d80815, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer whose account takes real code stops counting; the owner''s addSigner
    and removeSigner replace it.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNow requires _verifySignedMessage (TRLabBuyNowV1.sol:89), which ECDSA-recovers and checks isSigner (SignerRole.sol:45-46); addSigner/removeSigner are onlyOwner; paused() false."
  claims: "d6e3d583e36a92516445a9eab413849e2d882c0c8d2e66ce83cee8b6e39f0e7a"
related: []
---

## What happens

buyNow recovers the signature of its message hash and requires isSigner for the recovered address. The owner reads as a signer, holds no code, and paused() returns false. A signer whose account takes real code no longer recovers.

## Evidence

- [_verifySignedMessage](https://etherscan.io/address/0xb1d80815212a191d2576d5b2d25ed6db86905e00#code) recovers the signer with ECDSA.recover and returns isSigner of that address.

## Reviewer notes

### Mechanism

recover and isigner: the recovered address is compared through isSigner. add and remove: onlyOwner setters. owner and owner-eoa: the owner read and its empty code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No other card or copy is read; the reads cover this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
