---
id: committee-f000a3b1-fixed-signer
format: 2
title: Layer2.Finance StarkEx data committee cannot replace a member with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; members are fixed at deployment, so only a new committee
  replaces one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  name: Committee
  code: verified
  code_url: https://etherscan.io/address/0xf000a3b10e1920adc6e7d829828e3357fc5128a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new committee and point the exchange to it before any member moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  file: Committee.sol
  has: address recovered = ecrecover(
  says: each signature is recovered with ECDSA
  line: 84
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  says: the recovered address must be a member
  line: 92
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  file: Committee.sol
  has: isMember[committeeMembers[idx]] = true;
  says: members are set in the constructor
  lines:
  - 34
  - 45
  for:
  - action
  - evidence-1
  - justification
- id: noadd
  selector: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  fn: addCommitteeMemeber(address)
  absent: true
  says: this committee has no function to add a member
  for:
  - action
  - justification
- id: req
  call: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  fn: signaturesRequired()(uint256)
  is: 3
  says: signatures required
  for:
  - what
- id: fact
  call: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  fn: hasRegisteredFact()(bool)
  is: 'true'
  says: whether it has registered a fact
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f000a3b1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Layer2.Finance StarkEx data committee cannot replace a member with real code. This committee confirms
    that StarkEx batch data is available when three of its members sign with ECDSA. A member whose account takes
    real code no longer counts; an EIP-7702 delegation keeps working. It has registered availability facts before
    the block. Deploy a new committee and point the exchange to it before any member moves its account to real code.
    INFORMATIONAL PQ-17 (candidate), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This committee confirms that StarkEx batch data is available when three of its members sign with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. It has registered availability facts before the block.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0xf000a3b10e1920adc6e7d829828e3357fc5128a9#code) recovers each signature with ECDSA and requires a member set at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures over the claim hash with ecrecover and requires each recovered address to be in isMember, sorted ascending; then it registers the fact. isMember is written only in the constructor; the contract has no function to add or remove a member.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: verifyAvailabilityProof has none.
- Ruled out: a member setter: the only external functions are identify and verifyAvailabilityProof besides the fact registry views; addCommitteeMemeber is absent.

### Questions

- Which StarkEx exchange lists this committee as an availability verifier at the block (AvailabilityVerifier events of the exchange)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
