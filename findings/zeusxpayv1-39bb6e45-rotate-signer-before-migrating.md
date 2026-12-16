---
id: zeusxpayv1-39bb6e45-rotate-signer-before-migrating
format: 2
title: Payments stop if the trusted signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  name: ZEUSxPayV1
  code: verified
  code_url: https://etherscan.io/address/0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb#code
  copies: 4
  family: 660bf573de2986f0cd4b025226669d88
  upgradeable: 'no'
  admin: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new trusted signer with setTrustedSigner before moving the signer's account, which is also the owner,
  to real code.
evidence_level: source
checks:
- id: ecdsa-token
  source: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  file: src/ZEUSxPayV1.sol
  lines:
  - 230
  - 232
  has: if (signer != trustedSigner) revert InvalidSignature();
  says: processPayment recovers the approval with ECDSA and reverts unless it is the trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-native
  source: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  file: src/ZEUSxPayV1.sol
  lines:
  - 302
  - 304
  has: if (signer != trustedSigner) revert InvalidSignature();
  says: processNativePayment recovers the approval with ECDSA and reverts unless it is the trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  file: src/ZEUSxPayV1.sol
  lines:
  - 346
  - 350
  has: trustedSigner = newTrustedSigner;
  says: setTrustedSigner, owner only, replaces the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-reverts
  source: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when ecrecover returns no address
  for:
  - what
- id: signer
  call: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  fn: trustedSigner()(address)
  is: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  says: the trusted signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  fn: owner()(address)
  is: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  says: the owner is the same address as the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb'
  fn: paused()(bool)
  is: false
  says: payments are not paused at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  is: 6
  says: the signer and owner account has sent 6 transactions, a live key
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
- who: r-39bb6e45, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ZeusXPayV1 payments need the stored trusted signer''s ECDSA approval; owner can
    setTrustedSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "11ed40755dea4eefeb6a819bad3ee456bbb9736eabe327a44a14d3cde63c4d14"
related: []
---

## What happens

Customers pay merchants in ETH or tokens through this contract only with a payment approval signed by one trusted key, checked with ECDSA. If that key's account moves to real code, payments stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [processPayment and processNativePayment](https://etherscan.io/address/0x39bb6e457fc86c6715960986dccb7bfcdd92b7eb#code) recover the approval with ECDSA and revert unless it comes from the stored signer.
- The [owner](https://etherscan.io/address/0xe53b6f29bc832f1fa6901aed411f770b070ee0f2) is also the trusted signer and can replace it with setTrustedSigner; payments are not paused.

## Reviewer notes

### Mechanism

processPayment (lines 195-261) and processNativePayment (lines 270-335) check the pause flag, a non-empty transaction id, a non-zero merchant, the minimum amount, the expiry and that the id is unused, then recover the signer of the packed payment fields with OpenZeppelin ECDSA.recover and revert with InvalidSignature unless it equals trustedSigner. ECDSA.recover reverts when ecrecover returns the zero address, which is what EIP-8151 makes it return for a signer account with real code. setTrustedSigner (lines 346-353, onlyOwner) replaces the key with any non-zero address. At the block the owner, the trusted signer and the platform wallet are the same address, an account with no code and nonce 6, so the owner can rotate the key before migrating; after migrating it could still call setTrustedSigner directly if its new code can make calls. Payments are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: both payment functions compare the ECDSA-recovered address only (lines 230-232, 302-304).
- Ruled out: a payment path without the signature: processPayment and processNativePayment are the only payment functions and both require it.
- Ruled out: setPlatformFeeRateBySigner checks msg.sender, not a signature, so it keeps working for a signer with code (line 374).
- Ruled out: a rated issue: the approval is used once by the customer in the same call that pays; if it fails, no funds move, so nothing relied on is lost (lines 239-247).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all available gas (ECDSA.sol line 148).
- Ruled out: activity: the dossier lists no calls or copies for this address; activity is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
