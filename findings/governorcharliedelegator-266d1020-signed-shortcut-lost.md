---
id: governorcharliedelegator-266d1020-signed-shortcut-lost
format: 2
title: Interest Protocol governor refuses vote signatures from accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; it can still vote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  name: GovernorCharlieDelegator
  project: interest-protocol
  code: verified
  code_url: https://etherscan.io/address/0x6b91a0ba78acc4a8c7919f96c181a895d5b31563#code
  proxy_of: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  copies: 3
  family: b18fac1ce1998f517394e5bc0f1a6d48
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote or castVoteWithReason; castVoteBySig
  will refuse them.
evidence_level: source
checks:
- id: impl
  storage: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  slot: '0x0'
  is: '0x0000000000000000000000006b91a0ba78acc4a8c7919f96c181a895d5b31563'
  says: slot 0 (implementation) holds 0x6b91a0ba..., the code this address runs
  for:
  - proxy_of
  - upgradeable
  - what
- id: fallback
  source: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  file: contracts/governance/governor/GovernorDelegator.sol
  line: 81
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: every other call is delegated to the implementation stored in slot 0
  for:
  - proxy_of
  - what
- id: set-impl
  source: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  file: contracts/governance/governor/GovernorDelegator.sol
  lines:
  - 45
  - 46
  has: require(msg.sender == address(this), "governance proposal required");
  says: the implementation can be replaced only by the governor itself, through a passed proposal
  for:
  - upgradeable
- id: team
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  line: 11
  has: string public constant name = "Interest Protocol Governor";
  says: the verified source names the contract Interest Protocol Governor
  for:
  - project
  - what
- id: team-gov
  ref: https://github.com/gfx-labs/ip-contracts/blob/8dfe7a16091e186bdcd3158996a56f1c3f585c88/util/addresser.ts#L59
  says: the Interest Protocol team's deploy list names this address the protocol's governor (CharlieDelegator)
  for:
  - project
- id: sig-recover
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  lines:
  - 409
  - 411
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover, reverts on zero and counts that address's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  lines:
  - 375
  - 376
  has: castVoteInternal(_msgSender(), proposalId, support)
  says: castVote counts the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-vote-reason
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  lines:
  - 385
  - 390
  has: castVoteInternal(_msgSender(), proposalId, support), reason)
  says: castVoteWithReason counts the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - what
- id: msg-sender
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  lines:
  - 609
  - 610
  has: return msg.sender;
  says: _msgSender() is the direct caller, with no forwarder
  for:
  - evidence-2
- id: vote-active
  source: '0x6b91a0ba78acc4a8c7919f96c181a895d5b31563'
  file: contracts/governance/governor/GovernorDelegate.sol
  line: 426
  has: require(state(proposalId) == ProposalState.Active, "voting is closed");
  says: a vote counts only while its proposal is Active
  for:
  - what
- id: count
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: proposalCount()(uint256)
  is: '65'
  says: 65 proposals have been made; the latest id is 65
  for:
  - what
- id: state65
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: state(uint256)(uint8)
  args:
  - '65'
  is: '7'
  says: proposal 65 is Executed
  for:
  - what
- id: state64
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: state(uint256)(uint8)
  args:
  - '64'
  is: '2'
  says: proposal 64 is Canceled
  for:
  - what
- id: state63
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: state(uint256)(uint8)
  args:
  - '63'
  is: '7'
  says: proposal 63 is Executed
  for:
  - what
- id: quorum
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: quorumVotes()(uint256)
  is: '2000000000000000000000000'
  says: a proposal needs 2 million votes to pass
  for:
  - notes
- id: threshold
  call: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  fn: proposalThreshold()(uint256)
  is: '200000000000000000000000'
  says: an account with 200,000 votes can open a proposal
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: Interest Protocol''s governor proxy runs GovernorCharlieDelegate
    (verified); castVoteBySig recovers the voter with ECDSA and no ERC-1271, castVote stays direct. proxy_of backed
    by the slot-0 read. Refuter was unsure whether the signed path could reopen; resolved with quorum and proposal-threshold
    checks (set and finite, 65 proposals): idle, not closed. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover (GovernorDelegate 409-411), castVote is direct; slot 0 names the implementation; quorum and threshold set"
  claims: "d92995ed98fbea2560e65da03ed2cfad4bd27705f0dd2d54d47165c0140922ab"
related: []
---

## What happens

Interest Protocol's governor counts votes cast directly or by an ECDSA-signed ballot that anyone can submit. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working, and direct voting stays open. Its three latest proposals are closed at the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x6b91a0ba78acc4a8c7919f96c181a895d5b31563#code) counts the votes of the address ecrecover returns, and reverts when it returns zero.
- [castVote and castVoteWithReason](https://etherscan.io/address/0x6b91a0ba78acc4a8c7919f96c181a895d5b31563#code) count the caller's own votes with no signature.

## Reviewer notes

### Mechanism

This address is a delegator (GovernorDelegator.sol): its fallback (lines 78-96) delegate-calls the implementation stored in slot 0 (line 81), GovernorCharlieDelegate at 0x6b91a0ba.... _setImplementation (lines 45-53) replaces it only when the governor calls itself (line 46), that is through a passed proposal. In GovernorDelegate.sol, castVoteBySig (lines 397-412) builds the EIP-712 digest of Ballot(proposalId, support), recovers the signer with ecrecover (line 409), reverts on zero (line 410) and counts that address's IPT votes through castVoteInternal. castVote (375-377) and castVoteWithReason (385-391) call castVoteInternal with _msgSender(), which returns msg.sender (lines 609-611), with no signature. castVoteInternal (421-445) requires the proposal to be Active (line 426) and records hasVoted (line 441). Under EIP-8151 ecrecover returns nothing for an account with real code, so its signed ballot reverts; an EIP-7702 delegation still recovers. Proposing needs IPT votes above the threshold or a whitelist entry (lines 81-85), so a new vote can be opened. At the block proposalCount is 65; proposals 65, 64 and 63 are Executed, Canceled and Executed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: wrong code: the scaffold read no proxy because slot 0 is not an EIP-1967 slot; the slot-0 read and the fallback line show the governor runs 0x6b91a0ba....
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig (lines 397-412) has none, and the file holds no isValidSignature; castVote is a direct path open to any account.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas forwarded (line 409), and the dossier lists no replay of this address or its family.
- Ruled out: a signature another party relies on later: a ballot is counted once when submitted (hasVoted, lines 430 and 441) and never rechecked.
- Ruled out: an unused address: this proxy holds the governor's state and owns the IPT token proxy 0xd909c586..., which has its own card for permit and delegateBySig, not part of this one.
- Ruled out: a signed path closed for good: the quorum (2 million votes) and the proposal threshold (200,000 votes) are set and finite, and 65 proposals were made, so new votes can open; the path is idle, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
