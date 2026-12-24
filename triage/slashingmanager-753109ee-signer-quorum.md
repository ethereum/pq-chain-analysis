---
id: slashingmanager-753109ee-signer-quorum
format: 2
title: "Interfold slashing accepts committee votes signed with ECDSA"
status: candidate
severity: MEDIUM
justification: "Forged votes slash an honest operator's stake; governance can put a new slashing manager in place."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  name: "SlashingManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a slashing manager that checks post-quantum votes, and give it the slashing right."
evidence_level: source
checks:
- id: "rec"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "if (ECDSA.recover(digest, signature) != voter) {"
  says: "each vote is recovered with ECDSA"
  line: 184
  for:
  - evidence-1
  - what
- id: "member"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "!context.registry.isCommitteeMemberActive(context.e3Id, voter)"
  says: "the voter must be an active member"
  line: 133
  for:
  - evidence-1
- id: "thr"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/lib/SlashingEvidenceLib.sol"
  has: "if (numVotes < thresholdM) {"
  says: "the votes must reach the threshold"
  line: 70
  for:
  - what
  - justification
  - action
- id: "lanea"
  source: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  file: "project/contracts/slashing/SlashingManager.sol"
  has: "_verifyAttestationEvidence(proof, e3Id, operator);"
  says: "proposeSlash checks the members' votes"
  line: 647
  for:
  - what
- id: "gov"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  fn: "hasRole(bytes32,address)(bool)"
  is: "true"
  says: "the owner holds GOVERNANCE_ROLE"
  args: ["0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1", "0x652a31c669f9ab37f6040f279139a75d04f2679e"]
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x753109ee36dc65cc178875adda30c6433e5beee4"
  fn: "owner()(address)"
  is: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- slashingmanager-753109ee-rotate-signer-before-migrating
---

## What happens

This contract slashes a node operator when enough members of its committee have signed votes against it, checked with ECDSA. A quantum attacker who derives those members' keys can slash an honest operator.

## Evidence

- [SlashingEvidenceLib](https://etherscan.io/address/0x753109ee36dc65cc178875adda30c6433e5beee4#code) checks each voter is an active member and recovers its vote with ECDSA.

## Reviewer notes

### Mechanism

proposeSlashEvidence calls SlashingEvidenceLib.verifyAttestationEvidence (lines 43-113): the number of voters must reach the committee's thresholdM; _verifyVotes (115-140) requires each voter to be an active committee member and calls _verifyVote (165-187), which recovers the vote with ECDSA.recover and requires the voter. Rated MEDIUM (exposure rubric, step 3): a new slashing manager that governance puts in place.

### Checks

- eth_getCode at block 26,700,000: 23,896 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x652a31c669f9ab37f6040f279139a75d04f2679e
- Sourcify for 0x753109ee36dc65cc178875adda30c6433e5beee4: verified, name SlashingManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
