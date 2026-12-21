---
id: nitroverifier-fdb04b67-rotate-signer-before-migrating
format: 2
title: Fluent enclave batch keys must be re-attested before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an attested enclave key's account moves to real code; a new key can be attested.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  name: NitroVerifier
  code: verified
  code_url: https://etherscan.io/address/0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the enclave attester register a fresh attested key with verifyAttestation before an attested key's
  account takes real code.
evidence_level: source
checks:
- id: batch
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: contracts/verifier/NitroVerifier.sol
  has: address verifier = _assertSignerAttested(payload, signature);
  says: a batch is verified by its signature
  lines:
  - 96
  - 97
  for:
  - what
- id: rec
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: contracts/verifier/NitroVerifier.sol
  has: require(verifiedPubkeys[verifier], SignerNotAttested());
  says: the recovered key must be attested
  lines:
  - 193
  - 194
  for:
  - evidence-1
  - justification
  - what
- id: attest
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: contracts/verifier/NitroVerifier.sol
  has: verifiedPubkeys[expectedPubkey] = true;
  says: the attester role adds a key after a proof
  lines:
  - 160
  - 181
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revoke
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: contracts/verifier/NitroVerifier.sol
  has: verifiedPubkeys[pubkey] = false;
  says: the admin removes a key
  lines:
  - 131
  - 133
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fdb04b67, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fluent enclave batch keys must be re-attested before moving to real code. Fluent''s verifier accepts
    a batch only when its signature ECDSA-recovers to an enclave key attested through an SP1 proof of the Nitro
    attestation. If an attested key''s account takes real code, its batches stop verifying until another key is
    attested; an EIP-7702 delegation keeps working. Have the enclave attester register a fresh attested key with
    verifyAttestation before an attested key''s INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

Fluent's verifier accepts a batch only when its signature ECDSA-recovers to an enclave key attested through an SP1 proof of the Nitro attestation. If an attested key's account takes real code, its batches stop verifying until another key is attested; an EIP-7702 delegation keeps working.

## Evidence

- [verifyBatch](https://etherscan.io/address/0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f#code) needs an attested ECDSA key; verifyAttestation adds keys, revokeAttestation removes them.

## Reviewer notes

### Mechanism

verifyBatch (NitroVerifier.sol lines 93-100) hashes the batch and calls _assertSignerAttested (lines 192-197), which recovers with ECDSA.recover and requires verifiedPubkeys[signer]. verifyAttestation (lines 160-183), restricted to ENCLAVE_ATTESTER_ROLE, adds a key after an SP1 proof of a fresh Nitro attestation; revokeAttestation (lines 131-135), restricted to the admin role, removes one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: _assertSignerAttested uses ECDSA.recover only (line 193).

### Questions

- Which keys are attested, and who holds ENCLAVE_ATTESTER_ROLE and DEFAULT_ADMIN_ROLE on 0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f at block 26,438,999? Please read its AttestationVerified, AttestationRevoked and RoleGranted/RoleRevoked logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
