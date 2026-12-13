---
id: multisender-3845fa03-fixed-signer
format: 2
title: Multisender's two fixed signers must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the two signers are fixed in the code and cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3845fa0348d45284a4c5041195353b08091915c8'
  name: Multisender
  code: verified
  code_url: https://etherscan.io/address/0x3845fa0348d45284a4c5041195353b08091915c8#code
  copies: 2
  family: f676074fa82707a44168745fd4ce818c
  upgradeable: 'no'
  admin: '0xb7bc72a8fa1cfc41850b2cafc418971ae361b866'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Deploy a new Multisender with new signers before either signer moves its account to real code.
evidence_level: source
checks:
- id: immutable
  source: '0x3845fa0348d45284a4c5041195353b08091915c8'
  file: src/Multisender.sol
  lines:
  - 136
  - 137
  has: _SIGN_0 = sign0;
  says: the two signers are set once in the constructor into immutable variables
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3845fa0348d45284a4c5041195353b08091915c8'
  file: src/Multisender.sol
  line: 289
  has: ECDSA.tryRecover(digest, signatures[0])
  says: the first signature is recovered with ECDSA and compared with the fixed signer
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3845fa03, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sourcify source confirms _SIGN_0/_SIGN_1 immutables set in the constructor (136-137) and ECDSA.tryRecover only in _verifySignatures (289-295), no ERC-1271 or setter."
  claims: "71971426882c99cca8ab701e01248372cc5ea8b32a858b3ae687c4391fccfb52"
related: []
---

## What happens

Multisender's multisig payments need signatures from two signers fixed at deployment. Both are checked with ECDSA recovery only; a signer whose account takes real code stops counting. An EIP-7702 delegation keeps working.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x3845fa0348d45284a4c5041195353b08091915c8#code) recovers both signatures with ECDSA and compares them with the two fixed signers.

## Reviewer notes

### Mechanism

_verifySignatures (Multisender.sol lines 284-296) recovers signatures[0] and signatures[1] with ECDSA.tryRecover and requires them to equal _SIGN_0 and _SIGN_1, two immutables set once in the constructor (lines 136-137). There is no ERC-1271 path and no setter. Under EIP-8151 a signer whose account holds real code recovers nothing, so every *Multisig call reverts. The send/sendBatch functions called directly by a wallet need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _verifySignatures has none (lines 284-296).
- Ruled out: a function that replaces a signer: both are immutable (lines 64-65, 136-137).
- Ruled out: a signature-free route for the signers: the direct send functions act for msg.sender, a wallet that approved the holder, not for the signers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
