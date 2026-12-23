---
id: committee-8a8e80e0-fixed-signer
format: 2
title: dYdX StarkEx data committee cannot replace a member with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; members are fixed at deployment, so only a new committee
  replaces one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  name: Committee
  code: verified
  code_url: https://etherscan.io/address/0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1#code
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
  source: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  file: Committee.sol
  has: address recovered = ecrecover(
  says: each signature is recovered with ECDSA
  line: 80
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  says: the recovered address must be a member
  line: 88
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  file: Committee.sol
  has: isMember[committeeMembers[idx]] = true;
  says: members are set in the constructor
  lines:
  - 32
  - 41
  for:
  - action
  - evidence-1
  - justification
- id: noadd
  selector: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  fn: addCommitteeMemeber(address)
  absent: true
  says: no function adds a member
  for:
  - action
  - justification
- id: req
  call: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  fn: signaturesRequired()(uint256)
  is: 1
  says: signatures required
  for:
  - what
- id: fact
  call: '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  fn: hasRegisteredFact()(bool)
  is: 'false'
  says: whether it has registered a fact
  for:
  - what
- id: uses
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: isAvailabilityVerifier(address)(bool)
  is: 'true'
  says: the dYdX exchange uses this committee
  args:
  - '0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1'
  for:
  - action
  - what
- id: frozen
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: isFrozen()(bool)
  is: 'true'
  says: that exchange is frozen
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a8e80e0-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: dYdX StarkEx data committee cannot replace a member with real code. This committee confirms that
    StarkEx batch data is available when one of its members signs with ECDSA. A member whose account takes real
    code no longer counts; an EIP-7702 delegation keeps working. The dYdX exchange that uses it is frozen, and it
    has never registered a fact: dormant and unused. Deploy a new committee and point the exchange to it before
    any member moves its account to real code. INFORMATIONAL PQ-17 (confirmed), moved from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

This committee confirms that StarkEx batch data is available when one of its members signs with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The dYdX exchange that uses it is frozen, and it has never registered a fact: dormant and unused.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1#code) recovers each signature with ECDSA and requires a member set at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures over the claim hash with ecrecover and requires each recovered address to be in isMember, sorted ascending; then it registers the fact. isMember is written only in the constructor; the contract has no function to add or remove a member.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: verifyAvailabilityProof has none.
- Ruled out: a member setter: addCommitteeMemeber is absent from the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
