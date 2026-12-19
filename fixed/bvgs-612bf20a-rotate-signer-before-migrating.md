---
id: bvgs-612bf20a-rotate-signer-before-migrating
format: 2
title: Keys replaced through rotateBvgsKey with a signature from the current key
status: candidate
severity: INFORMATIONAL
justification: Signatures are compared with a stored key, and replacing that key takes a signature from the current
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  name: BVGS
  code: verified
  code_url: https://etherscan.io/address/0x612bf20a948edf32295df4d4b79268ac7e7d90fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2231d21e3d378bc2c0e7f34929d7f8a30c5cdd03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the token owner rotate the key through rotateBvgsKey with a signature from the current key before migrating.
evidence_level: source
checks:
- id: name
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/BVGS.sol
  line: 25
  has: contract BVGS is
  says: the contract's declared name
  for:
  - name
- id: verify-head
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/SignatureVerification.sol
  line: 111
  has: function verifySignature(
  says: the function's header
  for:
  - what
- id: recover
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/SignatureVerification.sol
  lines:
  - 111
  - 150
  has: address signer = expectedHash.recover(signature);
  says: inside verifySignature the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/SignatureVerification.sol
  line: 139
  has: if (signer != tokenData.activeBvgsPublicKey) {
  says: the recovered address is compared with the token's stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rot-head
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/Withdrawals.sol
  line: 284
  has: function rotateBvgsKey(
  says: the rotation function's header
  for:
  - action
  - evidence-2
  - what
- id: rot-body
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/Withdrawals.sol
  lines:
  - 284
  - 304
  has: verifySignature(
  says: rotateBvgsKey calls verifySignature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key0
  call: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xb305d06bb2c433143a44e908012f8749fc239418'
  is: '0x007e5ea2aea36c83422550256f759b944dbef64f'
  says: token 0's stored key, read from the token's owner
  for:
  - what
- id: key0-code
  code: '0x007e5ea2aea36c83422550256f759b944dbef64f'
  is: empty
  says: that key's account has no code at the block
  for:
  - what
- id: key0-nonce
  nonce: '0x007e5ea2aea36c83422550256f759b944dbef64f'
  is: 0
  says: that key's account has sent no transaction at the block
  for:
  - what
- id: own-guard
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/Deposits.sol
  lines:
  - 39
  - 41
  has: if (_erc721.ownerOf(tokenId) != msg.sender) revert NotOwner();
  says: _requireOwnsBag reverts unless the caller owns the token
  for:
  - action
  - what
- id: expiry-guard
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/Withdrawals.sol
  line: 293
  has: if (block.timestamp > signatureExpiry) revert SignatureExpired();
  says: rotateBvgsKey reverts if the current time is past the caller's signatureExpiry argument
  for:
  - what
- id: reentrancy-guard
  source: '0x612bf20a948edf32295df4d4b79268ac7e7d90fe'
  file: contracts/Withdrawals.sol
  line: 291
  has: external nonReentrant {
  says: rotateBvgsKey's header carries the nonReentrant modifier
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
- who: r-0x612bf20a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are compared with a stored key, and replacing that key takes
    a signature from the current key. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rotateBvgsKey (Withdrawals.sol:284-304) calls verifySignature, which ecrecovers and compares with activeBvgsPublicKey (SignatureVerification.sol:138-139); guards and token 0 key reads match."
  claims: "8f1d53a268fd139d888eee0437bf223612406ce7847905ab4dab93d020f907d6"
related: []
---

## What happens

rotateBvgsKey replaces a token's stored key (lines 284-304) via verifySignature, comparing the recovered address with it (139). It carries nonReentrant (291), requires caller ownership (Deposits.sol:40), and expiry not past (293). Token 0's key has no code and has sent no transaction.

## Evidence

- [verifySignature](https://etherscan.io/address/0x612bf20a948edf32295df4d4b79268ac7e7d90fe#code) recovers the signer and compares it with the stored key.
- [rotateBvgsKey](https://etherscan.io/address/0x612bf20a948edf32295df4d4b79268ac7e7d90fe#code) passes the rotation through verifySignature.

## Reviewer notes

### Mechanism

Checks rot-head, rot-body, verify-head, recover and compare show rotateBvgsKey calling verifySignature, which recovers the signer with ECDSA and compares it with the stored key (line 139); reentrancy-guard, own-guard and expiry-guard show rotateBvgsKey's nonReentrant modifier and ownership and expiry checks; key0, key0-code and key0-nonce read token 0's key: no code, no transaction sent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: the whole of verifySignature is read in recover and has none of its own.

### Questions

- Other tokens' keys were not read; token 0's key state is the one established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
