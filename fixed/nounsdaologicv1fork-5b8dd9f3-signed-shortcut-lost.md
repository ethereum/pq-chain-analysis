---
id: nounsdaologicv1fork-5b8dd9f3-signed-shortcut-lost
format: 2
title: Fork DAO voters lose signed ballots once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed ballots stop counting for a voter with real code; castVote from the account stays open, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  name: NounsDAOLogicV1Fork
  code: verified
  code_url: https://etherscan.io/address/0xc2fdade21b35c9e84b7cc6155b1a2774f622e573#code
  proxy_of: '0xc2fdade21b35c9e84b7cc6155b1a2774f622e573'
  copies: 4
  family: 161ec77b48b016a5a617741f118e1f8a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself after moving it to real code; ballots signed with its old key
  stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0xc2fdade21b35c9e84b7cc6155b1a2774f622e573'
  file: contracts/governance/fork/newdao/governance/NounsDAOLogicV1Fork.sol
  lines:
  - 604
  - 606
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover and votes for that address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc2fdade21b35c9e84b7cc6155b1a2774f622e573'
  file: contracts/governance/fork/newdao/governance/NounsDAOLogicV1Fork.sol
  lines:
  - 570
  - 571
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the votes of the caller itself, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0xc2fdade21b35c9e84b7cc6155b1a2774f622e573'
  file: contracts/governance/fork/newdao/governance/NounsDAOLogicV1Fork.sol
  line: 628
  has: uint96 votes = nouns.getPriorVotes(voter, proposal.creationBlock);
  says: a vote weighs the voter's token votes at the proposal's creation block
  for:
  - what
- id: token
  call: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  fn: nouns()(address)
  is: '0xd6473f1d7c07dc08983a7f09f59c1a2aba17be41'
  says: the DAO is initialized with a token
  for:
  - what
- id: timelock
  call: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  fn: timelock()(address)
  is: '0x6a4c7cada167a0da8b0323dcc3f0083ac5706817'
  says: the DAO is initialized with a timelock
  for:
  - what
- id: count
  call: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  fn: proposalCount()(uint256)
  is: 6
  says: the DAO has had six proposals at the block
  for:
  - what
- id: last-state
  call: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  fn: state(uint256)(uint8)
  args:
  - 6
  is: 7
  says: the latest proposal, number 6, is in state 7 (Executed)
  for:
  - what
- id: supply
  call: '0x5b8dd9f30425a7e6942c2ecf1d87acafbeab3073'
  fn: adjustedTotalSupply()(uint256)
  is: 4
  says: holders with votes exist, so a new proposal can reopen voting
  for:
  - what
- id: executed-enum
  source: '0xc2fdade21b35c9e84b7cc6155b1a2774f622e573'
  file: contracts/governance/fork/newdao/governance/NounsDAOStorageV1Fork.sol
  line: 116
  has: Executed
  says: state 7 of the proposal states is Executed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b8dd9f3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card must state the dormancy. Suggested wording: no proposal is open at the block
    (the latest, the sixth, was executed), so nothing can be voted on until a holder proposes again; 4 tokens can
    still vote, so the signed ballot comes back with the next proposal. Every other part holds. (the card was edited
    after this answer)'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nouns fork DAO proxy: castVoteBySig is ECDSA only, beside castVote for the caller. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter disagreed: no proposal is open at the
    block (the last of six is executed). Correction by the reader: the card now says voting is idle until a holder
    proposes again, with checks of state(6) and the adjusted supply.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ecrecover, castVote the caller (bysig, direct); the last proposal is executed, so voting is idle at the block (count, last-state, executed-enum)"
  claims: "814727ed1dae3701d596017b44ee4ca5e9ac4d274e9ea5f3e619d626b3824e06"
related: []
---

## What happens

This Nouns fork DAO counts a holder's vote from castVote or from a ballot the holder signed. Its last proposal of six is executed, so no vote is open until a holder proposes again. A holder whose account takes real code loses only the signed ballot.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xc2fdade21b35c9e84b7cc6155b1a2774f622e573#code) recovers the voter with ecrecover; castVote counts the caller's own votes.

## Reviewer notes

### Mechanism

The proxy delegates to NounsDAOLogicV1Fork. castVoteBySig (lines 592-607) builds an EIP-712 digest of proposalId and support, recovers the signatory with ecrecover, requires it to be non-zero and calls castVoteInternal for that address. castVote (lines 570-571) and castVoteWithReason call castVoteInternal for msg.sender. castVoteInternal (lines 616-643) requires the proposal to be Active and the voter not to have voted, then adds the voter's prior votes from the token at the proposal's creation block. Under EIP-8151 ecrecover returns nothing for an account with real code, so its signed ballot reverts at the non-zero check, while a direct call from that account still votes. At the block the latest proposal (6) is executed and none is active, so voting of either kind is idle until a holder proposes again.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for voters with real code: castVoteBySig has none (lines 592-607), so the signed path is simply lost.
- Ruled out: a rated issue: the recovery uses the plain ecrecover builtin with all gas, and a ballot is checked in the same call that counts it, so no other party relies on it later.
- Ruled out: the row's other copies of this code: they are separate addresses and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
