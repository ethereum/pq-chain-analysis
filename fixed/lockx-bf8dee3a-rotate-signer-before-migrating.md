---
id: lockx-bf8dee3a-rotate-signer-before-migrating
format: 2
title: Stored signing keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: rotateLockboxKey verifies an ECDSA signature against the stored key of its token.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  name: Lockx
  code: verified
  code_url: https://etherscan.io/address/0xbf8dee3a9f62849d340e85911991d569d41aee7a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate a stored key with rotateLockboxKey before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/Lockx.sol
  line: 32
  has: contract Lockx is
  says: the contract is named Lockx
  for:
  - name
- id: stored
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/SignatureVerification.sol
  line: 43
  has: address activeLockboxPublicKey;
  says: each token has one stored key
  for:
  - what
- id: ecdsa
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/SignatureVerification.sol
  line: 130
  has: address signer = expectedHash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/SignatureVerification.sol
  line: 131
  has: if (signer != tokenAuth.activeLockboxPublicKey) {
  says: the recovered address is compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: rotate-fn
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/Lockx.sol
  line: 276
  has: function rotateLockboxKey(
  says: rotateLockboxKey exists
  for:
  - action
  - what
- id: rotate-verify
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/Lockx.sol
  lines:
  - 296
  - 302
  has: OperationType.ROTATE_KEY
  says: rotateLockboxKey verifies a signature before changing the key
  for:
  - action
  - justification
  - what
- id: owner0
  call: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  fn: ownerOf(uint256)(address)
  args:
  - '0'
  is: '0xe53db74ff22b9c93dd1ab4d01647cf3dd2453e12'
  says: token 0 has an owner at the block
  for:
  - notes
- id: key0
  call: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  fn: getActiveLockboxPublicKeyForToken(uint256)(address)
  args:
  - '0'
  from: '0xe53db74ff22b9c93dd1ab4d01647cf3dd2453e12'
  is: '0xae681c29d319f5134a12cf5f11d1b526b28b948e'
  says: the key stored for token 0
  for:
  - what
- id: key0-code
  code: '0xae681c29d319f5134a12cf5f11d1b526b28b948e'
  is: empty
  says: that key's account holds no code
  for:
  - what
- id: key0-nonce
  nonce: '0xae681c29d319f5134a12cf5f11d1b526b28b948e'
  is: 0
  says: that key's account nonce reads 0
  for:
  - what
- id: verify-fn
  source: '0xbf8dee3a9f62849d340e85911991d569d41aee7a'
  file: contracts/SignatureVerification.sol
  line: 116
  has: function _verifySignature(
  says: _verifySignature is the function that recovers and compares
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xbf8dee3a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: rotateLockboxKey verifies an ECDSA signature against the stored key of its
    token.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rotateLockboxKey calls _verifySignature (Lockx.sol:296-302), which recovers with ECDSA and compares to the stored key (SignatureVerification.sol:130-131); key0 reads code-empty, nonce 0."
  claims: "a6a7dcaae094996c82f2033e4b920e6a789a594d2d147db1beda6126705f9d43"
related: []
---

## What happens

rotateLockboxKey needs a signature that recovers to the key stored for its token. The key stored for token 0 reads an account with no code and nonce 0.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xbf8dee3a9f62849d340e85911991d569d41aee7a#code) recovers the signature with ECDSA and compares it to the stored key.

## Reviewer notes

### Mechanism

ecdsa and compare: the signature is recovered and compared with the key stored for the token. rotate-verify: rotateLockboxKey verifies a signature of operation type ROTATE_KEY. key0 reads the stored key of token 0 from its owner (owner0).

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
