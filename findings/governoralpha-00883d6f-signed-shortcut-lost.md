---
id: governoralpha-00883d6f-signed-shortcut-lost
format: 2
title: DMC governor voters lose signed voting if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; it can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to vote with castVote, not castVoteBySig, before moving their accounts to real code.
evidence_level: source
checks:
- id: bysig
  source: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  file: GovernorAlpha.sol
  lines:
  - 544
  - 546
  has: return _castVote(signatory, proposalId, support);
  says: castVoteBySig recovers the voter with ECDSA and counts that address's votes
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: castvote
  source: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  file: GovernorAlpha.sol
  lines:
  - 504
  - 507
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote lets a voter vote by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: state-guard
  source: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  file: GovernorAlpha.sol
  line: 483
  has: require(proposalCount >= proposalId && proposalId > 0
  says: a vote needs a proposal id between 1 and proposalCount
  for:
  - what
- id: count
  call: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  fn: proposalCount()(uint256)
  args: []
  is: '0'
  says: no proposal has been made at the block
  for:
  - evidence-2
  - what
- id: propose
  source: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  file: GovernorAlpha.sol
  lines:
  - 322
  - 332
  has: require(DMC.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: any caller with more prior votes than the threshold can open a proposal
  for:
  - evidence-2
- id: guardian
  call: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  fn: guardian()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the guardian has abdicated
  for:
  - notes
- id: timelock-admin
  call: '0x622d32ca5432faa13588d710e3f68edf35ce28b7'
  fn: admin()(address)
  args: []
  is: '0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2'
  says: this governor is the admin of its timelock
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
- who: r-00883d6f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMC GovernorAlpha: castVoteBySig accepts only ECDSA, beside a direct castVote: PQ-19, INFORMATIONAL.
    Dormant at the block (proposalCount 0) but not closed: a holder above the proposal threshold can propose; the
    guardian is renounced and the governor administers the timelock that governs the DMC token. Candidate: whether
    any account holds enough delegated votes needs the token''s delegation logs. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts only the ecrecover signatory with no ERC-1271 (GovernorAlpha.sol:544-546) beside castVote (504-507); proposalCount 0 and propose (322-332) show the path dormant"
  claims: "48e1140ef1ff270b3660d3ef599b3ad68e8e15adf6dcb3d033c8328fc31f6678"
related: []
---

## What happens

This governor counts token votes cast by a direct call or by an ECDSA signature anyone can submit. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps working. No proposal exists yet, so no vote is open.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2#code) counts the votes of the address ECDSA recovers; castVote counts the caller's.
- [The governor](https://etherscan.io/address/0x00883d6f5a78c26aabbc6e1cb0d7eb195347a6c2#code) has no proposal yet; a holder with enough delegated votes can open one.

## Reviewer notes

### Mechanism

castVoteBySig (lines 510-547) builds an EIP-712 digest of (proposalId, support) under the domain 'DMC Governor Alpha', recovers the signer with ecrecover, rejects only the zero address and calls _castVote(signatory, ...). castVote (lines 504-508) calls _castVote(msg.sender, ...). _castVote (lines 549-573) requires the proposal to be Active and counts DMC.getPriorVotes(voter, startBlock). So the signed path is a shortcut beside a direct call for the same act. At block 26,438,999 proposalCount is 0, so state() reverts for every id (line 483) and no vote can be cast either way; propose (lines 322-332) opens a proposal for any caller whose prior votes in the DMC token exceed proposalThreshold. The guardian is the zero address (abdicated), and this governor is the admin of the timelock 0x622d32ca5432faa13588d710e3f68edf35ce28b7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 544-546).
- Ruled out: a fixed gas amount for the recovery: the source calls Solidity's ecrecover (line 544) with no gas constant.
- Ruled out: the path closed for good: proposalCount is 0, but propose (lines 322-332) lets any holder above the vote threshold open a proposal, so the path can reopen.
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no upgrade selector; the address is the governor itself, admin of its timelock.

### Questions

- Does any account hold more than the proposal threshold of delegated votes in the DMC token 0x3620a54ec63b98fb709f91c1f89f77842049afc3 at block 26,438,999, so that a proposal (and a vote) can still be opened? Only the token's vote-delegation logs show who holds votes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
