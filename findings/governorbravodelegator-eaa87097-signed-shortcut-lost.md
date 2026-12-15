---
id: governorbravodelegator-eaa87097-signed-shortcut-lost
format: 2
title: Signed votes stop for voters whose accounts take real code; castVote stays
status: confirmed
severity: INFORMATIONAL
justification: A signed vote has a direct twin, castVote, so a voter loses only the off-chain signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0'
  name: GovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0#code
  copies: 1
  admin: '0x10d60c84c861a9ef56b4a1c15077ee45c0d15bfe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before the account moves to real code.
evidence_level: source
checks:
- id: slot
  storage: '0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0'
  slot: '0x2'
  is: '0x00000000000000000000000020bd72c3ab333399a85da76bcc2784a2a0970a13'
  says: the delegator's implementation slot holds the implementation address
  for:
  - what
- id: impl
  call: '0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0'
  fn: implementation()(address)
  is: '0x20bd72c3Ab333399a85DA76bCC2784A2A0970A13'
  says: implementation() returns the implementation address
  for:
  - notes
- id: sigfn
  source: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  file: contracts/dao/GovernorBravoDelegate.sol
  lines:
  - 398
  - 430
  has: function castVoteBySig(
  says: the whole castVoteBySig body
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  file: contracts/dao/GovernorBravoDelegate.sol
  line: 418
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sigact
  source: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  file: contracts/dao/GovernorBravoDelegate.sol
  line: 427
  has: castVoteInternal(signatory, proposalId, support),
  says: the vote is cast for the recovered address
  for:
  - evidence-1
  - what
- id: direct
  source: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  file: contracts/dao/GovernorBravoDelegate.sol
  line: 364
  has: function castVote(uint256 proposalId, uint8 support) external {
  says: castVote is an external function with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directact
  source: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  file: contracts/dao/GovernorBravoDelegate.sol
  line: 369
  has: castVoteInternal(msg.sender, proposalId, support),
  says: castVote casts the vote for msg.sender
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0x20bd72c3ab333399a85da76bcc2784a2a0970a13'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no isValidSignature function
  for:
  - what
- id: count
  call: '0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0'
  fn: proposalCount()(uint256)
  is: 1
  says: proposalCount reads 1
  for:
  - what
- id: state1
  call: '0xeaa87097991a874eee2c66b8a09c3dc90e45f6f0'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: state(1) reads 3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xeaa87097, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed vote has a direct twin, castVote, so a voter loses only the off-chain
    signature.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (GovernorBravoDelegate.sol:418, 427) recovers with ecrecover and votes for the signer; castVote (364, 369) votes for msg.sender; no isValidSignature selector; every sentence is backed."
  claims: "e091ed18b8c29bc4cfbb118ffbcf3ad00421885f13ce630d767b83e841359d5a"
related: []
---

## What happens

This delegator runs an implementation whose castVoteBySig takes an ECDSA signature and counts the vote for the recovered address. A voter whose account takes real code can no longer vote by signature; castVote from the account still counts its vote. Proposal count reads 1 and state(1) reads 3.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x20bd72c3ab333399a85da76bcc2784a2a0970a13#code) recovers the signer with ecrecover and casts the vote for that address.
- [castVote](https://etherscan.io/address/0x20bd72c3ab333399a85da76bcc2784a2a0970a13#code) casts the vote for msg.sender.

## Reviewer notes

### Mechanism

slot shows the delegator's implementation slot holds the implementation; impl shows implementation() returns it. sigfn is the whole castVoteBySig body, ecrec its recovery line, sigact the line that casts the vote for the recovered address; no1271 shows the implementation's code has no isValidSignature function. direct and directact are castVote's header and the line casting for msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 finds no isValidSignature function in the implementation's code, and sigfn (the whole function) has no such call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
