---
id: nitroverifier-207fbb4a-rotate-signer-before-migrating
format: 2
title: 'Fluent Nitro verifier: attest a new enclave key before one takes real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only once an attested key takes real code; none can be attested until the admin sets the program
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  name: NitroVerifier
  code: verified
  code_url: https://etherscan.io/address/0x207fbb4ac5227ab598b8072bdc1e150df687ac5b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the program key with proposeVKeyUpdate and executeVKeyUpdate, then attest enclave keys whose accounts
  stay free of real code.
evidence_level: source
checks:
- id: rec
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: require(verifiedPubkeys[verifier], SignerNotAttested());
  says: the ECDSA signer must be an attested key
  lines:
  - 221
  - 222
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: address verifier = _assertSignerAttested(payload, signature);
  says: verifyBatch checks the signer
  line: 102
  for:
  - evidence-1
  - what
- id: att
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: function verifyAttestation(address expectedPubkey, uint64 attestationTime, bytes calldata proofBytes) external
    onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin attests new keys
  line: 189
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: verifiedPubkeys[expectedPubkey] = true;
  says: an attested key is added
  line: 209
  for:
  - action
  - what
- id: vkey
  call: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  fn: getProgramVKey()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the attestation program key is unset
  for:
  - justification
  - what
- id: propose
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: pendingVKey = newProgramVKey;
  says: the admin proposes a program key
  lines:
  - 112
  - 115
  for:
  - action
- id: delay
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: require(block.timestamp >= pendingVKeyValidAt, TimelockNotExpired());
  says: it takes effect after the delay
  line: 127
  for:
  - action
- id: delayv
  call: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  fn: VKEY_UPDATE_DELAY()(uint256)
  is: 86400
  says: a one-day delay
  for:
  - notes
- id: usevk
  source: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  file: contracts/verifier/NitroVerifier.sol
  has: ISP1Verifier(_attestationVerifier).verifyProof(vkey, abi.encode(expectedPubkey, attestationTime), proofBytes);
  says: attestation proofs are checked against the program key
  line: 207
  for:
  - justification
  - what
- id: pending
  call: '0x207fbb4ac5227ab598b8072bdc1e150df687ac5b'
  fn: pendingVKey()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no key update is pending
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-207fbb4a-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Fluent Nitro verifier: attest a new enclave key before one takes real code''. Fluent''s verifier
    accepts a batch only when its ECDSA signer is an enclave key the admin attested. An attested key whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. The program key is unset and none is pending,
    so no key can be attested yet. Set the program key with proposeVKeyUpdate and executeVKeyUpdate, then attest
    enclave keys whose accounts INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
related: []
---

## What happens

Fluent's verifier accepts a batch only when its ECDSA signer is an enclave key the admin attested. An attested key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The program key is unset and none is pending, so no key can be attested yet.

## Evidence

- [verifyBatch](https://etherscan.io/address/0x207fbb4ac5227ab598b8072bdc1e150df687ac5b#code) recovers the signer with ECDSA and requires it in verifiedPubkeys; verifyAttestation (admin) adds keys.

## Reviewer notes

### Mechanism

verifyBatch (lines 98-105) hashes the batch and calls _assertSignerAttested (220-225), which recovers the signer with ECDSA.recover and requires verifiedPubkeys[signer]. verifyAttestation (189-211, DEFAULT_ADMIN_ROLE) adds a key after an SP1 proof of a Nitro attestation; revokeAttestation removes one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none.

### Questions

- Which accounts hold DEFAULT_ADMIN_ROLE here, and which enclave keys are attested (RoleGranted and AttestationVerified events)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
