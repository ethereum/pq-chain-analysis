---
id: attestationlogic-ceec7aaa-entry-by-own-signature-only
format: 2
title: Subjects whose accounts take real code cannot be attested here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for subjects with real code; a subject can send its own attestation, so its wallet vouches first.'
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
- id: "subject-sends"
  call: "0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318"
  data: "0x9f744745000000000000000000000000bc30dbcd10be5b091ca9ae53c91ca35f998ef82700000000000000000000000040b469b080c4b034091448d0e59880d823b2fc1800000000000000000000000040b469b080c4b034091448d0e59880d823b2fc1800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120e042fef27bb48149a1c30a150ab54e38bcff9e4016314fe5eb6cbf5ad6e06ca15e4778192ddc2014580178201a05a33446469b36da576376354e13e1188e0ead00000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000412f8da707b08b3993c44836494ca3782409de4883c7892d66b44eb100894d504909a25c1a67a6ecbe28b15c62e6c748e2639a20351f35eb13dab9d4d631e6887f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e61a07d5fd24100e55b8b37c4972c0c2b328a260e7ccc655c8c093895ac7b0d95652b64697be2d4e3f90e1c8f7cf187bf4c499bb096f5f133a7474a83ee7a4c61b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004160b4f2cb6e162562ba075eee264d17f8462f3872297d9514c88d560c7c7542507d07f930fa3fa96fe6e1de9495bacd75ff1f0ddf2887b7298b1460e634e947711c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbc30dbcd10be5b091ca9ae53c91ca35f998ef827"
  at: 7985812
  is: "0x"
  says: "the last real attestation passes when its subject sends it, one block before it was sent"
  for:
  - what
  - justification
- id: "attester-signs"
  source: "0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318"
  file: "AttestationLogic.sol"
  line: 969
  has: "validateAttestForSig(_subject, _attester,"
  says: "attestFor checks the attester's signature and nothing about its caller"
  for:
  - what
  - justification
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: anyone may send attestFor with the attester's signature, so the subject sends its own attestation and its wallet vouches first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. attestFor has no caller gate and a real attestation passes when its subject sends it (subject-sends), so the subject's own wallet runs first and vouches: covered."
  claims: "45f3a549e27573989e84f76845475053166587d93e971ab7abb8944d3b1c53fc"
related: []
---

## What happens

AttestationLogic requires the subject's ECDSA signature over the request, checked in the call that records the attestation. attestFor takes that call from anyone who holds the attester's signature, so a subject whose account takes real code can send it itself: its wallet runs first and vouches.

## Evidence

- [validateSubjectSig](https://etherscan.io/address/0xceec7aaa57e3a77c73a9954b9b7d5b32ab688318#code) requires the recovered signer to equal the subject named in the call.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

attestForUser (AttestationLogic.sol 994-1020) calls validateSubjectSig (1111-1120), which hashes the data and request nonce and requires _subject == recoverSigner(digest, _subjectSig) (1118), then burns the digest. recoverSigner (475-480) calls ECRecovery.recover, which calls ecrecover (49). No function records an attestation without the subject signature; attest (923-946) takes its sender as the attester; attestFor (957-985) names the attester, checks its signature and has no caller gate, so anyone may send it, the subject included. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: no function lets a subject be attested without its signature
- Ruled out: Re-checked signature (PQ-15): the subject signature is checked in the same call that records the attestation
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECRecovery uses the ecrecover builtin with all gas
- Use (XATU): every attestation sent to this address, more than 400,000, came through attestFor from one account; the last was in block 7,985,813. Its real call also passes from its subject one block earlier.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed third-party -> no-vouch, after parithosh's second reading on #4221 (the lead's interim rule, #209 15:00)
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: anyone may send attestFor with the attester's signature, so the subject sends its own attestation and its wallet vouches first.
