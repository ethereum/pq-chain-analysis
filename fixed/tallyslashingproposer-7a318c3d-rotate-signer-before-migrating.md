---
id: tallyslashingproposer-7a318c3d-rotate-signer-before-migrating
format: 2
title: Aztec slashing votes stop for proposers that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a proposer moves its own account to real code; it can exit and restake first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a318c3daa9f21f8fc8238c65755eb0394fbf189'
  name: TallySlashingProposer
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x7a318c3daa9f21f8fc8238c65755eb0394fbf189#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Exit each attester and stake a new key before moving that attester's account to real code.
evidence_level: source
checks:
- id: c1
  source: '0x7a318c3daa9f21f8fc8238c65755eb0394fbf189'
  file: lib/l1-contracts/src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: Signature verification recovers the signer with ECDSA and compares it to the expected address.
  for:
  - evidence-1
  - what
- id: c2
  source: '0x7a318c3daa9f21f8fc8238c65755eb0394fbf189'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile (secp256k1).
  for:
  - what
- id: vote
  source: '0x7a318c3daa9f21f8fc8238c65755eb0394fbf189'
  file: lib/l1-contracts/src/core/slashing/TallySlashingProposer.sol
  has: require(_sig.verify(proposer, digest), Errors.TallySlashingProposer__InvalidSignature());
  says: vote accepts votes only with the current proposer's signature
  lines:
  - 386
  - 399
  for:
  - evidence-1
  - justification
  - what
- id: inst
  call: '0x7a318c3daa9f21f8fc8238c65755eb0394fbf189'
  fn: INSTANCE()(address)
  is: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  says: the rollup whose proposers vote
  for:
  - action
  - justification
  - what
- id: noatt
  call: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  fn: getActiveAttesterCount()(uint256)
  is: '0'
  says: the rollup has no active attesters at the block
  for:
  - evidence-2
  - what
- id: noprop
  call: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  fn: getCurrentProposer()(address)
  reverts: true
  says: with no committee there is no current proposer to vote
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aztec slashing votes stop for proposers that move to real code. This slashing proposer records
    a round''s slashing votes only when the slot''s current proposer signs them with ECDSA. Its rollup has no active
    attesters and no current proposer at the block, so no vote can be cast today; it is dormant until attesters
    stake again. Exit each attester and stake a new key before moving that attester''s account to real code. INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This slashing proposer records a round's slashing votes only when the slot's current proposer signs them with ECDSA. Its rollup has no active attesters and no current proposer at the block, so no vote can be cast today; it is dormant until attesters stake again.

## Evidence

- [vote](https://etherscan.io/address/0x7a318c3daa9f21f8fc8238c65755eb0394fbf189#code) requires the current proposer's ECDSA signature over the votes and slot.
- [The rollup](https://etherscan.io/address/0x603bb2c05d474794ea97805e8de69bccfb3bca12#code) has zero active attesters at the block.

## Reviewer notes

### Mechanism

vote (TallySlashingProposer.sol line 386) takes the current proposer from the rollup 0x603bb2c0 and requires its signature over the vote digest (line 399); SignatureLib.verify uses ECDSA.recover (line 25). There is no direct-call alternative in vote. Proposers are the rollup's attesters, which their withdrawers can exit. At the block the rollup has no active attesters (getActiveAttesterCount is 0) and getCurrentProposer reverts, so no vote can be cast today; the finding is dormant until attesters stake and a committee forms.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path: vote checks only the signature (lines 386-399).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
