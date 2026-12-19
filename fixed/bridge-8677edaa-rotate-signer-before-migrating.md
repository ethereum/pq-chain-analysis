---
id: bridge-8677edaa-rotate-signer-before-migrating
format: 2
title: Bridge signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop counting once the stored signer has real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d#code
  proxy_of: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd94631fccc25222075acfc82aa4e64c4fb397760'
value:
  usd: 1211
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 348
  has: address recovered = ecrecover(messageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 354
  has: if (recovered != signer) {
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set-signer
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 168
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  fn: signer()(address)
  is: '0xcbf0ea1221e5dde85722b0ecc4f989f8bd5ed9e6'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xcbf0ea1221e5dde85722b0ecc4f989f8bd5ed9e6'
  is: empty
  says: the stored signer is an account without code
  for:
  - what
- id: owner
  call: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  fn: owner()(address)
  is: '0xd94631fccc25222075acfc82aa4e64c4fb397760'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xd94631fccc25222075acfc82aa4e64c4fb397760'
  is: empty
  says: the owner is an account without code, so one key drives setSigner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8677edaa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge signer key must be rotated before its account moves to real code. This bridge releases tokens
    for claims that one stored signer key signs, checked with ecrecover. If that signer''s account moves to real
    code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key. Filed
    INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol:348 ecrecover and :354 compare to stored signer; setSigner onlyOwner at :168; signer and owner are codeless accounts; no other card."
  claims: "b223a532357e7d46e98bd5c1e3a835488d7f331ae0d9c40c3dca3e54d276cdbf"
related: []
---

## What happens

This bridge releases tokens for claims that one stored signer key signs, checked with ecrecover. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [_verifyProof](https://etherscan.io/address/0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d#code) recovers the signer with ecrecover and rejects any other address than the stored signer.

## Reviewer notes

### Mechanism

transferAndExecute (Bridge.sol) calls _verifyProof on both the transfer claim and the intent claim. _verifyProof (lines 333-357) rebuilds the EIP-191 hash, recovers the address with the ecrecover precompile and reverts unless it equals the stored signer. There is no ERC-1271 path. Under EIP-8151 a signer account that holds real code recovers nothing, so every claim reverts with FailedToRecoverSigner until the owner calls setSigner (line 168, onlyOwner). The signer and the owner are plain accounts at the block; the signer has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifyProof has none (lines 333-357).
- Ruled out: a direct-call alternative to the signed claim: transferAndExecute needs both proofs, and no owner function does the same act (emergencyWithdraw is the withdrawer's, a different act).
- Ruled out: the implementation 0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d is not itself used; this address is the proxy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
