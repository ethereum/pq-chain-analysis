---
id: lockx-0eee0bc6-rotate-signer-before-migrating
format: 2
title: A lockbox's signing key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Rotation goes through the same ECDSA check, so a key should be rotated before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  name: Lockx
  code: verified
  code_url: https://etherscan.io/address/0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call rotateLockboxKey to replace a lockbox's key before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  line: 32
  has: contract Lockx is ERC721, Ownable, Withdrawals, IERC5192 {
  says: the contract is named Lockx
  for:
  - name
- id: recover
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/SignatureVerification.sol
  line: 136
  has: address signer = expectedHash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/SignatureVerification.sol
  line: 137
  has: if (signer != tokenAuth.activeLockboxPublicKey) {
  says: the recovered address is compared with the lockbox's stored key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsalib
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setkey
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/SignatureVerification.sol
  line: 146
  has: tokenAuth.activeLockboxPublicKey = newLockboxPublicKey;
  says: a rotation writes the new key as the stored key
  for:
  - action
- id: rotfn
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  line: 326
  has: function rotateLockboxKey(
  says: rotateLockboxKey is the function that rotates a lockbox's key
  for:
  - action
  - evidence-2
- id: rotowner
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  line: 334
  has: _requireOwnsLockbox(tokenId);
  says: rotateLockboxKey requires the caller to own the lockbox
  for:
  - action
  - evidence-2
- id: rotexp
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  line: 335
  has: if (block.timestamp > signatureExpiry) revert SignatureExpired();
  says: rotateLockboxKey requires an unexpired deadline
  for:
  - action
  - evidence-2
- id: owner0
  call: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  fn: ownerOf(uint256)(address)
  args:
  - '0'
  is: '0x5eadab57a4c520756a93eb61576d72ab63f99eee'
  says: lockbox 0 has an owner
  for:
  - notes
- id: key0
  call: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  fn: getActiveLockboxPublicKeyForToken(uint256)(address)
  args:
  - '0'
  from: '0x5eadab57a4c520756a93eb61576d72ab63f99eee'
  is: '0x08304e1475b42625de1c48264848da5506b0eb22'
  says: the stored key of lockbox 0, read as its owner
  for:
  - what
- id: keycode
  code: '0x08304e1475b42625de1c48264848da5506b0eb22'
  is: empty
  says: the key of lockbox 0 has no code
  for:
  - what
- id: keynonce
  nonce: '0x08304e1475b42625de1c48264848da5506b0eb22'
  is: 0
  says: the key of lockbox 0 has sent no transaction
  for:
  - what
- id: callverify
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  lines:
  - 344
  - 351
  has: verifySignature(
  says: rotateLockboxKey calls verifySignature with the rotate-key operation type
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotop
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/Lockx.sol
  line: 349
  has: OperationType.ROTATE_KEY,
  says: the operation type passed is ROTATE_KEY
  for:
  - notes
- id: setguard
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/SignatureVerification.sol
  line: 145
  has: if (opType == OperationType.ROTATE_KEY && newLockboxPublicKey != address(0)) {
  says: the stored key is replaced after the signature check when the operation is ROTATE_KEY and the new key is
    not zero
  for:
  - notes
- id: init87
  source: '0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03'
  file: contracts/SignatureVerification.sol
  line: 87
  has: _tokenAuth[tokenId].activeLockboxPublicKey = lockboxPublicKey;
  says: initialize also writes the stored key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0eee0bc6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Rotation goes through the same ECDSA check, so a key should be rotated before
    its account takes real code.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verifySignature recovers via ecrecover and compares to the stored key (SignatureVerification.sol:136-137); rotateLockboxKey (Lockx.sol:326-351) guards read; key0 has no code, nonce 0."
  claims: "096eef44e4de80f31faa020da3393ebd128cc83bc89e10d61ed7ce428f5db122"
related: []
---

## What happens

A lockbox has a stored key. rotateLockboxKey calls a check that recovers the signer with ECDSA and compares it to that key. A key whose account takes real code stops being accepted, so it can no longer sign a rotation. The key of lockbox 0 has no code and has sent no transaction.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03#code) recovers the signer with ECDSA and requires it to equal the lockbox's stored key.
- [rotateLockboxKey](https://etherscan.io/address/0x0eee0bc6bd6f79eec1e2b319e2200785d5cb3a03#code) needs the lockbox owner as caller and an unexpired deadline, and calls verifySignature.

## Reviewer notes

### Mechanism

callverify, rotop: rotateLockboxKey calls verifySignature with the ROTATE_KEY type. recover, compare, ecdsalib: that function recovers the signer with ecrecover and compares it to the stored key. setguard, setkey: for ROTATE_KEY with a non-zero new key it then writes the new key. rotowner, rotexp: the caller must own the lockbox and the deadline must not have passed. owner0, key0, keycode, keynonce: lockbox 0's key differs from its owner, has no code and a zero nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: init87: initialize also writes the stored key, so the card does not call rotateLockboxKey the writer of the key.
- Ruled out: Whether the signature check has an ERC-1271 branch was not checked, so the card says nothing about it.
- Ruled out: The guards read on the rotation path are rotowner and rotexp; no further guard was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
