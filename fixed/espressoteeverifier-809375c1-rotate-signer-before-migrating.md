---
id: espressoteeverifier-809375c1-rotate-signer-before-migrating
format: 2
title: 'Espresso TEE verifier: register a new enclave signer before one takes real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a registered enclave signer takes real code; a new one can be registered with registerService.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x809375c1e76653de11adde7e7bb59885af89b896'
  name: EspressoTEEVerifier
  code: verified
  code_url: https://etherscan.io/address/0x946fb276dfd92b50458170473711fd9c8cbf0fb2#code
  proxy_of: '0x946fb276dfd92b50458170473711fd9c8cbf0fb2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x47783cc0820d50324d03c8dee07f8654ab24e573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new enclave signer with registerService before a registered signer's account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x946fb276dfd92b50458170473711fd9c8cbf0fb2'
  file: src/EspressoTEEVerifier.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA
  line: 81
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x946fb276dfd92b50458170473711fd9c8cbf0fb2'
  file: src/EspressoTEEVerifier.sol
  has: if (!$.espressoNitroTEEVerifier.isSignerValid(signer)) {
  says: it must be a registered enclave signer
  line: 83
  for:
  - evidence-1
  - justification
  - what
- id: reg
  source: '0x946fb276dfd92b50458170473711fd9c8cbf0fb2'
  file: src/EspressoTEEVerifier.sol
  has: $.espressoNitroTEEVerifier.registerService(verificationData, data);
  says: registerService registers a new enclave
  lines:
  - 97
  - 103
  for:
  - action
  - evidence-1
  - justification
- id: nitro
  call: '0x809375c1e76653de11adde7e7bb59885af89b896'
  fn: espressoNitroTEEVerifier()(address)
  is: '0xd2fe79f866eb26c9af134158132ad5c7fa119699'
  says: the Nitro verifier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Espresso TEE verifier: batches need a signature from a registered enclave signer (ECDSA); INFORMATIONAL
    PQ-17 notice, candidate. The refuter was unsure: whether the Nitro verifier 0xd2fe accepts a new enclave signer
    through registerService could not be checked (its source is not in the dossier), which the card leaves as an
    open question.'
related: []
---

## What happens

This verifier accepts a message only when its ECDSA signer is an enclave key registered in the Nitro verifier it points to. A registered signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x946fb276dfd92b50458170473711fd9c8cbf0fb2#code) recovers the signer with ECDSA and asks the Nitro verifier isSignerValid; registerService registers new enclaves.

## Reviewer notes

### Mechanism

verify (lines 71-87) recovers the signer of the EIP-712 digest with ECDSA.recover and reverts unless espressoNitroTEEVerifier.isSignerValid(signer). registerService (97-104) forwards an enclave's attestation to that verifier, which registers its signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none.

### Questions

- Which signers are registered in 0xd2fe79f866eb26c9af134158132ad5c7fa119699, and which rollup calls verify here?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
