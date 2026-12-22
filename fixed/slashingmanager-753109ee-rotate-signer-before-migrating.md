---
id: slashingmanager-753109ee-rotate-signer-before-migrating
format: 2
title: 'Interfold slashing: committee members with real code cannot vote'
status: candidate
severity: INFORMATIONAL
justification: Breaks only once members take real code; votes from the others still count up to the committee threshold.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  name: SlashingManager
  code: verified
  code_url: https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code
  copies: 1
  admin: '0x652a31c669f9ab37f6040f279139a75d04f2679e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask committee members to keep node accounts free of real code; a slasher governance appoints can still slash
  by evidence without votes.
evidence_level: source
checks:
- id: rec
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/lib/SlashingEvidenceLib.sol
  has: if (ECDSA.recover(digest, signature) != voter) {
  says: each vote is recovered with ECDSA
  line: 184
  for:
  - action
  - evidence-1
  - justification
  - what
- id: member
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/lib/SlashingEvidenceLib.sol
  has: '!context.registry.isCommitteeMemberActive(context.e3Id, voter)'
  says: the voter must be an active member
  line: 133
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/lib/SlashingEvidenceLib.sol
  has: if (numVotes < thresholdM) {
  says: the votes must reach the threshold
  line: 70
  for:
  - justification
  - what
- id: none
  call: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  fn: totalProposals()(uint256)
  is: 0
  says: no slash proposal yet
  for:
  - what
- id: lanea
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/slashing/SlashingManager.sol
  has: _verifyAttestationEvidence(proof, e3Id, operator);
  says: proposeSlash checks the members' votes
  line: 647
  for:
  - justification
  - what
- id: laneb
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/slashing/SlashingManager.sol
  has: ) external onlySlasher returns (uint256 proposalId) {
  says: proposeSlashEvidence needs only SLASHER_ROLE, no votes
  lines:
  - 715
  - 720
  for:
  - action
- id: addsl
  source: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  file: project/contracts/slashing/SlashingManager.sol
  has: _grantRole(SLASHER_ROLE, slasher);
  says: governance grants SLASHER_ROLE
  lines:
  - 572
  - 574
  for:
  - action
- id: gov
  call: '0x753109ee36dc65cc178875adda30c6433e5beee4'
  fn: hasRole(bytes32,address)(bool)
  is: 'true'
  says: the owner holds GOVERNANCE_ROLE
  args:
  - '0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1'
  - '0x652a31c669f9ab37f6040f279139a75d04f2679e'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-753109ee-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Interfold slashing: committee members with real code cannot vote''. A slash by committee attestation
    (proposeSlash) needs ECDSA-signed votes from at least the committee threshold of active members. A member whose
    account takes real code cannot vote; an EIP-7702 delegation keeps working. No slash proposal exists at the block.
    Ask committee members to keep node accounts free of real code; a slasher governance appoints can still slash
    INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

A slash by committee attestation (proposeSlash) needs ECDSA-signed votes from at least the committee threshold of active members. A member whose account takes real code cannot vote; an EIP-7702 delegation keeps working. No slash proposal exists at the block.

## Evidence

- [SlashingEvidenceLib](https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code) checks each voter is an active member and recovers its vote with ECDSA.

## Reviewer notes

### Mechanism

proposeSlashEvidence calls SlashingEvidenceLib.verifyAttestationEvidence (lines 43-113): the number of voters must reach the committee's thresholdM; _verifyVotes (115-140) requires each voter to be an active committee member and calls _verifyVote (165-187), which recovers the vote with ECDSA.recover and requires the voter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: none.

### Questions

- How does a ciphernode operator replace its node address in the registry 0xc927a5b2d8f68697bc28c0670df05178c93df2d7, and does a new committee pick it up?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
