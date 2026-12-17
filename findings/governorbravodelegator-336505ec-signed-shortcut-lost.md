---
id: governorbravodelegator-336505ec-signed-shortcut-lost
format: 2
title: Ondo governor vote by signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for such a voter; castVote still works. No proposal is open at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x336505ec1bcc1a020eede459f57581725d23465a'
  name: GovernorBravoDelegator
  project: ondo
  code: verified
  code_url: https://etherscan.io/address/0x336505ec1bcc1a020eede459f57581725d23465a#code
  copies: 3
  family: fb50def7306f04c9b29e7074fd576260
  upgradeable: 'yes'
  admin: '0x2c5898da4df1d45eab2b7b192a361c3b9eb18d9c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before moving it to real code.
evidence_level: source
checks:
- id: name
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: name()(string)
  is: Compound Governor Bravo
  says: the governor answers to the name Compound Governor Bravo
  for:
  - what
- id: impl
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: implementation()(address)
  is: '0x8886344A1b9B840Bed590F2Ef7379DD37e169c8e'
  says: the governor delegates to the implementation 0x8886344a
  for:
  - evidence-1
- id: comp
  call: '0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3'
  fn: symbol()(string)
  is: ONDO
  says: the vote token read by comp() is ONDO
  for:
  - project
  - what
- id: compset
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: comp()(address)
  is: '0xfAbA6f8e4a5E8Ab82F62fe7C39859FA577269BE3'
  says: the governor counts votes of the token 0xfaba6f8e
  for:
  - what
- id: team
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 14
  has: // 1 million Ondo
  says: the verified implementation sets its thresholds in Ondo
  for:
  - project
  - what
- id: ecr
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 426
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 435
  has: castVoteInternal(signatory, proposalId, support)
  says: the signed vote is cast as the recovered address
  for:
  - action
  - evidence-1
  - what
- id: direct
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 376
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote votes as the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reason
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 396
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVoteWithReason votes as the caller
  for:
  - evidence-1
  - what
- id: votes
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  line: 463
  has: comp.getPriorVotes(voter, proposal.startBlock)
  says: the voter's delegated token votes at the proposal start are counted
  for:
  - what
- id: no1271
  selector: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - what
- id: count
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: proposalCount()(uint256)
  is: '10'
  says: the proposal counter is at 10
  for:
  - justification
  - what
- id: s2
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '2'
  is: '7'
  says: proposal 2 is Executed
  for:
  - what
- id: s5
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '5'
  is: '2'
  says: proposal 5 is Canceled
  for:
  - what
- id: s9
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '9'
  is: '7'
  says: proposal 9 is Executed
  for:
  - justification
  - what
- id: s10
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '10'
  is: '7'
  says: proposal 10, the latest, is Executed
  for:
  - justification
  - what
- id: s11
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '11'
  reverts_with: 'GovernorBravo::state: invalid proposal id'
  says: no proposal 11 exists
  for:
  - what
- id: setimpl
  source: '0x336505ec1bcc1a020eede459f57581725d23465a'
  file: contracts/lending/compound/governance/GovernanceBravoDelegator.sol
  line: 56
  has: implementation = implementation_;
  says: _setImplementation replaces the implementation
  for:
  - upgradeable
- id: setimpl-admin
  source: '0x336505ec1bcc1a020eede459f57581725d23465a'
  file: contracts/lending/compound/governance/GovernanceBravoDelegator.sol
  line: 47
  has: msg.sender == admin,
  says: only the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: admin()(address)
  is: '0x2c5898da4DF1d45EAb2B7B192a361C3b9EB18d9c'
  says: the governor's admin is 0x2c5898da, its timelock
  for:
  - upgradeable
- id: tladmin
  call: '0x2c5898da4df1d45eab2b7b192a361c3b9eb18d9c'
  fn: admin()(address)
  is: '0x336505EC1BcC1A020EeDe459f57581725D23465A'
  says: the timelock's admin is this governor
  for:
  - upgradeable
- id: s3
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '3'
  is: '7'
  says: proposal 3 is Executed
  for:
  - what
- id: s4
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '4'
  is: '7'
  says: proposal 4 is Executed
  for:
  - what
- id: s6
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '6'
  is: '7'
  says: proposal 6 is Executed
  for:
  - what
- id: s7
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '7'
  is: '7'
  says: proposal 7 is Executed
  for:
  - what
- id: s8
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '8'
  is: '7'
  says: proposal 8 is Executed
  for:
  - what
- id: setimpl-reverts
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: _setImplementation(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'GovernorBravoDelegator::_setImplementation: admin only'
  says: replacing the implementation from an account other than the admin reverts
  for:
  - upgradeable
- id: initial
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: initialProposalId()(uint256)
  is: '1'
  says: proposal ids of this governor start after 1
  for:
  - justification
  - what
- id: s1
  call: '0x336505ec1bcc1a020eede459f57581725d23465a'
  fn: state(uint256)(uint8)
  args:
  - '1'
  reverts_with: 'GovernorBravo::state: invalid proposal id'
  says: proposal 1 is not a proposal of this governor
  for:
  - justification
  - what
- id: propose-gate
  source: '0x8886344a1b9b840bed590f2ef7379dd37e169c8e'
  file: contracts/lending/compound/governance/GovernorBravoDelegate.sol
  lines:
  - 118
  - 122
  has: isWhitelisted(msg.sender),
  says: accounts above the proposal threshold or whitelisted can propose
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-336505ec1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig votes as the ecrecover result (lines 426, 435), castVote/castVoteWithReason vote as caller (376, 396); proposals 2-10 executed or canceled: none open, new ones can be made"
  claims: "7b019a23383af656891ae24af819b1710f4df09094dc7ee93de63e346a5d3428"
related: []
---

## What happens

This Ondo governor counts voters' ONDO votes on proposals, cast directly or by ECDSA signature. A voter whose account takes real code loses the signed vote; castVote still works, and an EIP-7702 delegation keeps working. Proposals 2 to 10 are executed or canceled; none is open at the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x8886344a1b9b840bed590f2ef7379dd37e169c8e#code) votes as the address ecrecover returns; castVote and castVoteWithReason vote as the caller.

## Reviewer notes

### Mechanism

The address is a GovernorBravoDelegator; its fallback delegates to the implementation stored in slot 2 (0x8886344a). castVoteBySig (implementation lines 405-438) builds the EIP-712 digest, recovers the signer with ecrecover (line 426), requires a non-zero result and calls castVoteInternal(signatory, ...) (line 435). castVote (line 376) and castVoteWithReason (line 396) call castVoteInternal(msg.sender, ...). castVoteInternal requires the proposal to be Active (line 453) and counts comp.getPriorVotes(voter, startBlock) (line 463), where comp is the ONDO token. No ERC-1271 path exists. _setImplementation (delegator lines 45-59) is admin only, and a call from another account reverts at the block; the admin is the timelock 0x2c5898da, whose admin is this governor, so a code change goes through a proposal the timelock executes.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: isValidSignature is absent from the implementation and castVoteBySig has none (lines 405-438).
- Ruled out: a closed path: proposals can still be made by accounts above the threshold or whitelisted (lines 118-122); proposalCount is 10 with initialProposalId 1, state(1) reverts as an invalid id, and proposals 2-10 are Executed or Canceled at the block.
- Ruled out: an unused implementation: this address is the proxy itself, with 9 proposals made through it; the dossier lists no proxies pointing here. Two other addresses run the same delegator code (runs table, copies_direct 2); each is its own row.
- Ruled out: a break with nobody migrating: ecrecover is called with all gas, no fixed amount; no replay is listed for this address.
- Ruled out: the ONDO token's own delegateBySig and permit are the token's rows, not this governor's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
