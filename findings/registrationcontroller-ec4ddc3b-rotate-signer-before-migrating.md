---
id: registrationcontroller-ec4ddc3b-rotate-signer-before-migrating
format: 2
title: Oxide registration terms signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed custom terms stop working if the domain owner's account takes real code; its owner can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec4ddc3b27fffc9593ee63085cbf05bffab6be37'
  name: RegistrationController
  code: verified
  code_url: https://etherscan.io/address/0xec4ddc3b27fffc9593ee63085cbf05bffab6be37#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Replace the domain owner key with updateDomainOwner on the name registry before its account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xec4ddc3b27fffc9593ee63085cbf05bffab6be37'
  file: src/periphery/RegistrationController.sol
  line: 239
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), terms.signature) != NAME_REGISTRY.domainOwner()) {
  says: terms signatures are recovered with ECDSA and compared with the registry's domain owner
  for:
  - evidence-1
  - justification
  - what
- id: default-terms
  source: '0xec4ddc3b27fffc9593ee63085cbf05bffab6be37'
  file: src/periphery/RegistrationController.sol
  line: 232
  has: if (terms.signature.length == 0) return false;
  says: without a signature the default terms apply
  for:
  - what
- id: domain-owner
  code: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  is: empty
  says: the domain owner (read from the registry's domainOwner(), 0x768001056e4d89fd45bf74df3d91809f9beb1ee1) is
    an account with no code
  for:
  - evidence-1
  - justification
  - what
- id: update-owner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  from: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  says: the registry owner can call updateDomainOwner without reverting
  data: '0xee71a7fb000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  for:
  - action
  - justification
- id: update-stranger
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateDomainOwner(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: any other caller is refused with an unauthorized error
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec4ddc3b, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: line 239 (RegistrationController.sol) compares ECDSA.recover with NAME_REGISTRY.domainOwner(); no ERC-1271 path, owner key rotation by updateDomainOwner checked"
  claims: "5723b3c4c32c348b2375725bea9360a08efc7047cd2f8462621bdf63c834474b"
related: []
---

## What happens

Name registration here can use custom fee terms signed by the name registry's domain owner, recovered with plain ECDSA. If that account takes real code, its terms signatures stop counting; an EIP-7702 delegation keeps working. Registrations without signed terms use the default fee.

## Evidence

- [_consumeSignedTermsIfPresent](https://etherscan.io/address/0xec4ddc3b27fffc9593ee63085cbf05bffab6be37#code) compares the ECDSA-recovered signer with the registry's domainOwner.

## Reviewer notes

### Mechanism

_consumeSignedTermsIfPresent (RegistrationController.sol 228-246) recovers the terms signature with OpenZeppelin ECDSA.recover and requires it to equal NAME_REGISTRY.domainOwner(); there is no ERC-1271 path. domainOwner() at the block is an account with no code. The registry's updateDomainOwner(address) succeeds when called by the registry owner (an account with no code) and reverts for other callers. When terms.signature is empty, the default REGISTRATION_FEE and REGISTRATION_MIN apply (lines 195-204, 232).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the domain owner: none, line 239 only uses ECDSA.recover.
- Ruled out: a direct-call alternative for the domain owner: none in this contract.
- Ruled out: register itself is gated by an ERC-1271 consent from the new account, not by this key (lines 182-193).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
