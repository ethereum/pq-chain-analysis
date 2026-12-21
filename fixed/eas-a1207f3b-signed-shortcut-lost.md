---
id: eas-a1207f3b-signed-shortcut-lost
format: 2
title: EAS attesters with real code lose delegated attestation, keep the direct one
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: attesting and revoking stay open by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587'
  name: EAS
  code: verified
  code_url: https://etherscan.io/address/0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have attesters who move their accounts to real code attest and revoke by calling attest and revoke directly.
evidence_level: source
checks:
- id: att
  source: '0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587'
  file: contracts/EAS.sol
  has: return _attest(request.schema, requests, msg.sender, msg.value, true).uids[0];
  says: attest acts for the caller
  line: 105
  for:
  - action
  - justification
  - what
- id: rev
  source: '0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587'
  file: contracts/EAS.sol
  has: _revoke(request.schema, requests, msg.sender, msg.value, true);
  says: revoke acts for the caller
  line: 258
  for:
  - action
  - justification
  - what
- id: vatt
  source: '0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587'
  file: contracts/EIP712Verifier.sol
  has: if (ECDSA.recover(digest, signature.v, signature.r, signature.s) != request.attester) {
  says: a delegated attestation must recover to the attester
  line: 105
  for:
  - evidence-1
  - what
- id: vrev
  source: '0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587'
  file: contracts/EIP712Verifier.sol
  has: if (ECDSA.recover(digest, signature.v, signature.r, signature.s) != request.revoker) {
  says: a delegated revocation must recover to the revoker
  line: 126
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a1207f3b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EAS attesters with real code lose delegated attestation, keep the direct one. EAS records an attestation
    or revocation from the attester''s own call, or from the attester''s ECDSA signature relayed by anyone. An attester
    whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps both.
    Have attesters who move their accounts to real code attest and revoke by calling attest and revoke directly.
    INFORMATIONAL PQ-19 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

EAS records an attestation or revocation from the attester's own call, or from the attester's ECDSA signature relayed by anyone. An attester whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [_verifyAttest and _verifyRevoke](https://etherscan.io/address/0xa1207f3bba224e2c9c3c6d5af63d0eb1582ce587#code) require the ECDSA-recovered address to equal the attester or revoker.

## Reviewer notes

### Mechanism

attestByDelegation and revokeByDelegation (EAS.sol lines 111, 264) call _verifyAttest and _verifyRevoke (EIP712Verifier.sol lines 105, 126), which compare ECDSA.recover with the named attester or revoker. attest and revoke (EAS.sol lines 101-105, 254-258) act for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for attesters with code: the verifier uses ECDSA.recover only (lines 105, 126).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
