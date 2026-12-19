---
id: bungeegateway-14e5d6d2-rotate-signer-before-migrating
format: 2
title: Signed requests need their stored signer rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  name: BungeeGateway
  code: verified
  code_url: https://etherscan.io/address/0x14e5d6d274cfc4e57648b11ee96827fc18452fb6#code
  copies: 2
  family: ddd8189d890f86c21b142e90ede436ef
  admin: '0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setMofaSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: delegate
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/core/BungeeGateway.sol
  line: 54
  has: address(SINGLE_OUTPUT_REQUEST_IMPL).delegatecall(data)
  says: the gateway runs the single-output implementation by delegatecall
  for:
  - what
- id: impl
  call: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  fn: SINGLE_OUTPUT_REQUEST_IMPL()(address)
  is: '0xa5a197e5668524b2681d1BCf4109522Cf7818F95'
  says: the implementation the gateway delegates to
  for:
  - what
- id: fn
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/core/SingleOutputRequestImpl.sol
  line: 54
  has: function extractRequests(
  says: the signed batch extraction
  for:
  - evidence-1
- id: check
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/core/SingleOutputRequestImpl.sol
  line: 56
  has: _checkMofaSig(extractExecs, mofaSignature);
  says: the signature is checked first in that function
  for:
  - evidence-1
  - what
- id: recover
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/lib/AuthenticationLib.sol
  line: 25
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - justification
  - what
- id: compare
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/core/SingleOutputRequestImpl.sol
  line: 126
  has: if (signer != MOFA_SIGNER) revert MofaSignatureInvalid();
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  fn: MOFA_SIGNER()(address)
  is: '0x9033472EC5dCf3e2905ED93108dE5f8961005F40'
  says: the stored signer
  for:
  - justification
  - what
- id: nocode
  code: '0x9033472ec5dcf3e2905ed93108de5f8961005f40'
  is: empty
  says: the stored signer account has no code
  for:
  - what
- id: nonce
  nonce: '0x9033472ec5dcf3e2905ed93108de5f8961005f40'
  is: 0
  says: the stored signer account has sent no transaction
  for:
  - what
- id: setter
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/core/BungeeGatewayBase.sol
  lines:
  - 45
  - 47
  has: function setMofaSigner(address _mofaSigner) external onlyOwner {
  says: setMofaSigner replaces the stored signer and is owner-only
  for:
  - action
  - justification
- id: onlyowner
  source: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  file: src/utils/Ownable.sol
  lines:
  - 17
  - 21
  has: if (msg.sender != _owner) {
  says: onlyOwner admits only the stored owner
  for:
  - action
  - justification
- id: owner
  call: '0x14e5d6d274cfc4e57648b11ee96827fc18452fb6'
  fn: owner()(address)
  is: '0xDaeE4D2156DE6fe6f7D50cA047136D758f96A6f0'
  says: the stored owner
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
- who: r-0x14e5d6d2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer takes real code; the owner can replace that
    key first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery is ecrecover (AuthenticationLib.sol:25, recoverSigner has no other branch), compared to MOFA_SIGNER (Impl:126); signer has no code, nonce 0; setMofaSigner onlyOwner (Base:45-47)."
  claims: "1ba4cd9dfdab4fcd3d28072e1a4ac586cc7b38bc37a8cce9942d3b3e5a5498b1"
related: []
---

## What happens

The gateway runs signed batch extractions that recover the signature with ECDSA and compare it with one stored signer. The stored signer reads an account with no code that has sent no transaction.

## Evidence

- [extractRequests](https://etherscan.io/address/0x14e5d6d274cfc4e57648b11ee96827fc18452fb6#code) rejects a batch whose recovered signer differs from the stored one.

## Reviewer notes

### Mechanism

delegate and impl: the gateway runs the single-output implementation by delegatecall. fn and check: extractRequests verifies the batch signature first. recover: ecrecover. compare: the result is compared with the stored signer. signer, nocode, nonce: the stored signer account. setter, onlyowner, owner: the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: compare shows the recovered address is compared directly with the stored signer; no other comparison was found in that function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
