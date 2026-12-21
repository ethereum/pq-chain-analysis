---
id: attestationserviceinstance-1941164e-rotate-signer-before-migrating
format: 2
title: Attestation signers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: An attester that moves to real code stops counting; the admin role registers a replacement.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1941164ebe7f7828652b9562b9dd3f06a2d845f7'
  name: AttestationServiceInstance
  code: verified
  code_url: https://etherscan.io/address/0x117ada1c1be49c2c2a9eed49e28496f415630648#code
  proxy_of: '0x117ada1c1be49c2c2a9eed49e28496f415630648'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf0edabfec51bfe5acd14f572d090a03b8a54bac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new attester and remove the old one before an attester's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x117ada1c1be49c2c2a9eed49e28496f415630648'
  file: src/protocol/attestation/AttestationService.sol
  line: 106
  has: address recovered = ecrecover(hash, attestation.v, attestation.r, attestation.s);
  says: the attestation signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x117ada1c1be49c2c2a9eed49e28496f415630648'
  file: src/protocol/attestation/AttestationService.sol
  lines:
  - 100
  - 109
  has: if (recovered != attestation.attester)
  says: the attester must be registered and equal the recovered address
  for:
  - evidence-1
- id: register
  source: '0x117ada1c1be49c2c2a9eed49e28496f415630648'
  file: src/protocol/attestation/BaseAttestationService.sol
  line: 45
  has: function registerAttester(address attester) external override onlyRole(ATTESTATION_ADMIN_ROLE)
  says: the admin role registers an attester
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x117ada1c1be49c2c2a9eed49e28496f415630648'
  file: src/protocol/attestation/BaseAttestationService.sol
  line: 55
  has: function removeAttester(address attester) external override onlyRole(ATTESTATION_ADMIN_ROLE)
  says: the admin role removes an attester
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x1941164ebe7f7828652b9562b9dd3f06a2d845f7'
  fn: verificationEnabled()(bool)
  is: true
  says: attestation checking is on
  for:
  - what
- id: paused
  call: '0x1941164ebe7f7828652b9562b9dd3f06a2d845f7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1941164e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: attester signatures are checked with ecrecover against registered
    attesters; the admin role registers and removes attesters; the attester set and the role holders are not read
    (candidate).'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover vs registered attester (AttestationService.sol:100-109), admin-only register/remove (BaseAttestationService.sol:45,55), no ERC-1271 path; verificationEnabled true, paused false."
  claims: "341e6ef9ddb9ebc1388b663a4565cfc6c1c865aae2894c7a6ea9ade9dcfcd1b4"
related: []
---

## What happens

This proxy checks attestations with ECDSA; checking is on and the contract is not paused. An attester that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The attestation admin role can register and remove attesters.

## Evidence

- [_verifyAttestation](https://etherscan.io/address/0x117ada1c1be49c2c2a9eed49e28496f415630648#code) recovers the signature with ecrecover and requires it to equal a registered attester.

## Reviewer notes

### Mechanism

verify (AttestationService.sol, lines 27-49) returns early when verification is off or the call is bypassed, else calls _verifyAttestation, which requires attester registered (line 100) and ecrecover result equal to it (lines 106-109). registerAttester and removeAttester are gated by ATTESTATION_ADMIN_ROLE (BaseAttestationService.sol lines 45, 55). No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for attesters with real code: _verifyAttestation has none (lines 100-109).

### Questions

- Which attesters are registered, and who holds the attestation admin role at the block? The role lives in an external access-control contract whose member list does not answer, and the gateway's log window cannot reach the grants.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
