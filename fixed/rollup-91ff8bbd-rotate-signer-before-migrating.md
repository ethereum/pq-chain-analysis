---
id: rollup-91ff8bbd-rotate-signer-before-migrating
format: 2
title: Aztec rollup attesters must exit and restake before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an attester moves its own account to real code; its withdrawer can exit it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  name: Rollup
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34#code
  copies: 1
  admin: '0x1102471eb3378fee427121c9efcea452e4b6b75e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have each attester's withdrawer exit it and stake a new attester key before moving that account to real
  code.
evidence_level: source
checks:
- id: c1
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: SignatureLib.verify recovers the signer with ECDSA.recover.
  for:
  - what
- id: c2
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA uses the ecrecover precompile.
  for:
  - notes
- id: prop
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  has: SignatureLib.verify(signature, proposer,
  says: the proposer must sign the block with ECDSA
  line: 291
  for:
  - evidence-1
  - what
- id: need
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  has: 'needed: (targetCommitteeSize << 1) / 3 + 1,'
  says: two thirds plus one of the committee must attest
  line: 342
  for:
  - what
- id: rec
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  has: stack.reconstructedCommittee[i] = ECDSA.recover(
  says: each attestation is recovered with ECDSA
  line: 373
  for:
  - evidence-1
  - justification
  - what
- id: exit
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/core/libraries/rollup/StakingLib.sol
  has: require(msg.sender == withdrawer, Errors.Staking__NotWithdrawer(withdrawer, msg.sender));
  says: an attester's withdrawer can exit it by a direct call
  line: 509
  for:
  - action
  - evidence-2
  - justification
  - what
- id: att
  call: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  fn: getActiveAttesterCount()(uint256)
  is: '50'
  says: 50 active attesters at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91ff8bbd, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aztec rollup attesters must exit and restake before moving to real code. This Aztec rollup takes
    a block only with its proposer''s ECDSA signature and attestations from two thirds plus one of the committee.
    An attester whose account moves to real code can no longer propose or attest; its withdrawer can still exit
    it. An EIP-7702 delegation keeps working. Have each attester''s withdrawer exit it and stake a new attester
    key before moving that account to real INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry.
    Refuter agreed.'
related: []
---

## What happens

This Aztec rollup takes a block only with its proposer's ECDSA signature and attestations from two thirds plus one of the committee. An attester whose account moves to real code can no longer propose or attest; its withdrawer can still exit it. An EIP-7702 delegation keeps working.

## Evidence

- [ValidatorSelectionLib](https://etherscan.io/address/0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34#code) verifies the proposer's signature and recovers each attestation with ECDSA.
- [StakingLib](https://etherscan.io/address/0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34#code) lets an attester's withdrawer start its exit by a direct call.

## Reviewer notes

### Mechanism

propose verifies the proposer's signature with SignatureLib.verify (ValidatorSelectionLib line 291; ECDSA.recover at SignatureLib line 25), and verifyAttestations recovers each committee attestation with ECDSA.recover (line 373) and needs two thirds plus one (line 342). An attester is its own key: an account with real code no longer recovers, so it can neither propose nor attest. Its withdrawer can start an exit by a direct call (StakingLib line 509). The rollup has 50 active attesters at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path for a proposer: the proposer's signature is required (line 291).
- Ruled out: an ERC-1271 path: attestations are recovered with ECDSA only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
