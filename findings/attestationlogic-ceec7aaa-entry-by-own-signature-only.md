---
id: attestationlogic-ceec7aaa-entry-by-own-signature-only
format: 2
title: Subjects whose accounts take real code cannot be attested here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a subject moves its account to real code; the attester sends the call and cannot make
  the subject vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  name: AttestationLogic
  code: verified
  code_url: https://etherscan.io/address/0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell subjects to finish attestations before moving their accounts to real code, or accept ERC-1271 for the
  subject signature.
evidence_level: source
checks:
- id: attest-call
  source: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  file: AttestationLogic.sol
  line: 1005
  has: validateSubjectSig(
  says: attestForUser calls validateSubjectSig before recording the attestation
  for:
  - what
- id: attester
  source: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  file: AttestationLogic.sol
  lines:
  - 932
  - 934
  has: msg.sender,
  says: attest passes its sender to attestForUser as the attester
  for:
  - justification
  - what
- id: validate
  source: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  file: AttestationLogic.sol
  lines:
  - 1111
  - 1118
  has: require(_subject == recoverSigner(_signatureDigest, _subjectSig));
  says: validateSubjectSig requires the recovered signer to equal the subject
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  file: AttestationLogic.sol
  lines:
  - 475
  - 476
  has: address signer = ECRecovery.recover(_hash, _sig);
  says: recoverSigner delegates to ECRecovery.recover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  file: AttestationLogic.sol
  line: 49
  has: return ecrecover(hash, v, r, s);
  says: ECRecovery calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ceec7aaa, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AttestationLogic (verified source): attestForUser calls validateSubjectSig, which requires the recovered
    signer to equal the subject named in the call; no direct call attests a subject. The attester sends, so the
    subject cannot vouch. PQ-21 INFORMATIONAL, liveness, unfixed third-party. Author and refuter agreed; no reader
    correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "fe1a95110429296c0e45954720f77406c8706ac759126b17a6567eff550319f0"
- who: "CPerezz:lead-01a252b1.NoVouchFix4221, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: attestForUser requires the subject's recovered signature (validate, recover, ecrecover); attest() passes msg.sender as the attester (attester), so the subject never sends: no-vouch holds, no other card covers this address"
  claims: "a69ce6e90936cd708f6d34c6590d902c2dfce7d2b8f14b5b68304bbb94b5f0c1"
related: []
---

## What happens

AttestationLogic's attestForUser requires the subject's ECDSA signature over the request, checked in the same call that records the attestation. The attester sends it, so a subject whose account takes real code cannot be attested: its account cannot vouch there. A 7702 delegation still works.

## Evidence

- [validateSubjectSig](https://etherscan.io/address/0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318#code) requires the recovered signer to equal the subject named in the call.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

attestForUser (AttestationLogic.sol 994-1020) calls validateSubjectSig (1111-1120), which hashes the data and request nonce and requires _subject == recoverSigner(digest, _subjectSig) (1118), then burns the digest. recoverSigner (475-480) calls ECRecovery.recover, which calls ecrecover (49). No function records an attestation without the subject signature; the attester sends the transaction. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: no function lets a subject be attested without its signature
- Ruled out: Re-checked signature (PQ-15): the subject signature is checked in the same call that records the attestation
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECRecovery uses the ecrecover builtin with all gas

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed third-party -> no-vouch, after parithosh's second reading on #4221 (the lead's interim rule, #209 15:00)
