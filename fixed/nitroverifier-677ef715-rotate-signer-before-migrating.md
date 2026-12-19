---
id: nitroverifier-677ef715-rotate-signer-before-migrating
format: 2
title: 'Fluent Nitro verifier: attest a new enclave key before one takes real code'
status: candidate
severity: INFORMATIONAL
justification: Dormant until the admin sets the program key; then breaks only once an attested key takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  name: NitroVerifier
  code: verified
  code_url: https://etherscan.io/address/0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd#code
  copies: 2
  family: 3efe18a994f2cf5f01577a67d37500aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the program key with updateProgramVKey, then attest a fresh enclave key before an attested key's account
  takes real code.
evidence_level: source
checks:
- id: batch
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  lines:
  - 96
  - 97
  has: address verifier = _assertSignerAttested(payload, signature);
  says: verifyBatch checks the batch signature
  for:
  - evidence-1
  - what
- id: rec
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  lines:
  - 193
  - 194
  has: require(verifiedPubkeys[verifier], SignerNotAttested());
  says: the ECDSA-recovered signer must be an attested key
  for:
  - evidence-1
  - justification
  - what
- id: attest
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  lines:
  - 160
  - 181
  has: verifiedPubkeys[expectedPubkey] = true;
  says: verifyAttestation adds a key after an SP1 proof
  for:
  - action
  - evidence-1
- id: usevk
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  line: 179
  has: ISP1Verifier(_attestationVerifier).verifyProof(vkey, abi.encode(expectedPubkey, attestationTime), proofBytes);
  says: attestation proofs are checked against the program key
  for:
  - what
- id: setvk
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  lines:
  - 110
  - 113
  has: _programVKey = newProgramVKey;
  says: the admin sets the program key
  for:
  - action
  - what
- id: vkey
  call: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  fn: getProgramVKey()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the program key is unset
  for:
  - action
  - justification
  - what
- id: vk-nonzero
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  line: 111
  has: require(newProgramVKey != bytes32(0), ZeroVKey());
  says: the setter refuses a zero key, so a zero key means it was never set
  for:
  - justification
  - what
- id: vk-gate
  source: '0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd'
  file: contracts/verifier/NitroVerifier.sol
  lines:
  - 57
  - 58
  has: will fail until that first call.
  says: attestations fail until the admin first sets the program key
  for:
  - justification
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
- who: r-677ef715, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and justification: the program key was never set (setter rejects zero; the contract says
    verifyAttestation fails until set), so no enclave key can be attested and verifyBatch accepts nothing today;
    the card should state this dormancy and that the live admin can start it, not imply attested keys exist (the
    card was edited after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fluent''s NitroVerifier (verified): a batch counts only when ECDSA recovers an attested enclave
    key, with no ERC-1271 path. Its program key was never set (the setter refuses zero, and attestations fail until
    it is set), so the verifier is dormant until the admin sets it. A PQ-17 migration notice, INFORMATIONAL (was
    LOW); a candidate while who holds the admin role is open. Correction after the refuter''s objection: the card
    now says the verifier is dormant and no key can be attested yet, instead of implying attested keys exist; I
    added the two source checks that show it and shortened What happens.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyBatch requires an ECDSA.recover signer in verifiedPubkeys (NitroVerifier.sol:193-194); program key reads zero and DEFAULT_ADMIN_ROLE is held by a live EOA, so the admin can start it"
  claims: "f2ff54c0fedc67ab8b8cc543b49dee4a76483e00250390f6f80f0f7701498dd4"
related: []
---

## What happens

Fluent's verifier accepts a batch only when its ECDSA signer is an enclave key attested through an SP1 proof. An attested key whose account takes real code would stop counting. Its program key was never set, so no key can be attested yet; the admin can start it.

## Evidence

- [verifyBatch](https://etherscan.io/address/0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd#code) recovers the signer with ECDSA and requires it in verifiedPubkeys; verifyAttestation adds keys.

## Reviewer notes

### Mechanism

verifyBatch (NitroVerifier.sol lines 93-100) hashes the batch and calls _assertSignerAttested (192-197), which recovers the signer with ECDSA.recover and requires verifiedPubkeys[signer]. verifyAttestation (160-183, ENCLAVE_ATTESTER_ROLE) checks an SP1 proof against _programVKey and adds the key (line 181). updateProgramVKey (110-115, DEFAULT_ADMIN_ROLE) sets the program key; getProgramVKey returns zero at block 26,438,999, so attestation proofs are checked against a zero key until the admin sets one. revokeAttestation (131-135, admin) removes a key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with real code: _assertSignerAttested uses ECDSA.recover only (line 193).
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slots and no DELEGATECALL; the contract is not upgradeable.
- Ruled out: the same code at 0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f has its own card; this card is about this address alone.

### Questions

- Which enclave keys are attested at 0x677ef7152a6c620d37fbf57d4882ec2bc53e2ccd at block 26,438,999 (AttestationVerified and AttestationRevoked logs), given that the program key reads zero?
- Who holds DEFAULT_ADMIN_ROLE and ENCLAVE_ATTESTER_ROLE here (RoleGranted and RoleRevoked logs), and is the admin live?
- Does any contract call verifyBatch on this address, and whose funds depend on it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
