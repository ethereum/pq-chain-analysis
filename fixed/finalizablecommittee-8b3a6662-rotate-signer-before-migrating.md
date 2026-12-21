---
id: finalizablecommittee-8b3a6662-rotate-signer-before-migrating
format: 2
title: 'Canvas Connect data committee: add a member before one takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; the admin can still add a member, as the committee is
  not finalized.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b3a6662809195453645e37c2005d655f57ca818'
  name: FinalizableCommittee
  code: verified
  code_url: https://etherscan.io/address/0x8b3a6662809195453645e37c2005d655f57ca818#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement member with addCommitteeMemeber before any member moves its account to real code, and
  before finalizing.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b3a6662809195453645e37c2005d655f57ca818'
  file: Committee.sol
  has: address recovered = ecrecover(claimHash, v, r, s);
  says: each signature is recovered with ECDSA
  line: 77
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x8b3a6662809195453645e37c2005d655f57ca818'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  says: the signer must be a member
  line: 80
  for:
  - what
- id: add
  source: '0x8b3a6662809195453645e37c2005d655f57ca818'
  file: FinalizableCommittee.sol
  has: function addCommitteeMemeber(address newMember) external notFinalized onlyAdmin {
  says: an admin adds members until finalized
  lines:
  - 45
  - 51
  for:
  - action
  - evidence-1
  - justification
- id: req
  call: '0x8b3a6662809195453645e37c2005d655f57ca818'
  fn: signaturesRequired()(uint256)
  is: 1
  says: one signature is required
  for:
  - what
- id: fin
  call: '0x8b3a6662809195453645e37c2005d655f57ca818'
  fn: isFinalized()(bool)
  is: 'false'
  says: not finalized
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x8b3a6662809195453645e37c2005d655f57ca818'
  fn: isAdmin(address)(bool)
  is: 'true'
  says: the deployer is an admin
  args:
  - '0x5751a83170bea11fe7cda5d599b04153c021f21a'
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0x5751a83170bea11fe7cda5d599b04153c021f21a'
  is: empty
  says: the admin has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b3a6662, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Canvas Connect data committee: add a member before one takes real code''. This committee confirms
    that StarkEx batch data is available when one member signs with ECDSA. A member whose account takes real code
    no longer counts; an EIP-7702 delegation keeps working. The committee is not finalized, and its admin has no
    code. Add a replacement member with addCommitteeMemeber before any member moves its account to real code, and
    INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This committee confirms that StarkEx batch data is available when one member signs with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The committee is not finalized, and its admin has no code.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x8b3a6662809195453645e37c2005d655f57ca818#code) recovers each signature with ECDSA; the admin adds members until finalize.

## Reviewer notes

### Mechanism

verifyAvailabilityProof (Committee.sol 61-85) recovers signaturesRequired signatures with ecrecover and requires each signer to be in isMember. FinalizableCommittee lets an admin add members and raise the threshold until finalize is called (lines 39-51); members cannot be removed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none in verifyAvailabilityProof.
- Ruled out: removing a member: no function does it; with one signature required, adding a new member keeps the committee working.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
