---
id: securesgxverifier-41e79eb4-rotate-signer-before-migrating
format: 2
title: Taiko SGX verifier refuses an instance key that takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an enclave instance key moves to real code; new instances can be added or registered
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  name: SecureSgxVerifier
  code: verified
  code_url: https://etherscan.io/address/0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register or add a new instance before any SGX instance key's account takes real code.
evidence_level: source
checks:
- id: c1
  source: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 187
  has: require(instance == ECDSA.recover(signatureHash, signature), SGX_INVALID_PROOF());
  says: verifyProof accepts only if ECDSA recovers the instance address.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the secp256k1 ecrecover precompile.
  for:
  - what
- id: valid
  source: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  has: require(_isInstanceValid(id, instance), SGX_INVALID_INSTANCE());
  line: 179
  says: verifyProof requires a registered, unexpired instance.
  for:
  - evidence-1
  - what
- id: add
  source: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 112
  - 114
  has: onlyOwner
  says: addInstances is owner-only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reg
  source: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 138
  has: function registerInstance(V3Struct.ParsedV3QuoteStruct calldata _attestation)
  says: an enclave can register a new instance by attestation
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: contract
  says: the owner is a contract (Taiko's governance)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41e79eb4, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Taiko SGX verifier refuses an instance key that takes real code. This verifier accepts an SGX
    proof only when ECDSA recovers a registered, unexpired instance address from its signature. If an instance key''s
    account takes real code, its proofs are refused; an EIP-7702 delegation keeps working. The owner adds instances
    and enclaves register new ones by attestation. Register or add a new instance before any SGX instance key''s
    account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This verifier accepts an SGX proof only when ECDSA recovers a registered, unexpired instance address from its signature. If an instance key's account takes real code, its proofs are refused; an EIP-7702 delegation keeps working. The owner adds instances and enclaves register new ones by attestation.

## Evidence

- [verifyProof](https://etherscan.io/address/0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee#code) requires the ECDSA-recovered signer to be a valid instance; addInstances is owner-only.

## Reviewer notes

### Mechanism

verifyProof recovers the proof signer with OpenZeppelin ECDSA and requires it to equal the instance named in the proof (SgxVerifier.sol line 187), which must be registered and unexpired. addInstances is onlyOwner; registerInstance adds an instance whose address comes from an attested enclave report. The owner is a Taiko governance contract. Under EIP-8151 an instance key with real code no longer recovers, so its proofs fail until another instance is used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an instance with code: verifyProof compares the ECDSA recovery only.
- Ruled out: quantum forgery of an instance key: the first-study card on this address.

### Questions

- Whether the Taiko inbox still routes proofs to this verifier at the block: its address is set in the inbox or resolver configuration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: addInstances is onlyOwner (a live Taiko governance contract), already documented; the mechanical pass's probed registerInstance call needs a real DCAP attestation, which a placeholder correctly fails for any caller. Holds.
