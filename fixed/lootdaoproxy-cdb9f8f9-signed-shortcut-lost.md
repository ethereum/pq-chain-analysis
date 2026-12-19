---
id: lootdaoproxy-cdb9f8f9-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose signed voting; direct voting stays
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed vote breaks; the same vote can be cast by a direct call from the token
  owner.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdb9f8f9be143b7c72480185459ab9720462a786'
  name: LootDAOProxy
  code: verified
  code_url: https://etherscan.io/address/0x32f0722259280952cac042141d928bed92bf9840#code
  proxy_of: '0x32f0722259280952cac042141d928bed92bf9840'
  copies: 1
  admin: '0x8cfdf9e9f7ea8c0871025318407a6f1fbc5d5a18'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Vote with castVote from the account that holds the Loot, before moving that account to real code; signed
  votes will stop working.
evidence_level: source
checks:
- id: sig
  source: '0x32f0722259280952cac042141d928bed92bf9840'
  file: contracts/LootDAOLogicV1.sol
  line: 517
  has: signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x32f0722259280952cac042141d928bed92bf9840'
  file: contracts/LootDAOLogicV1.sol
  line: 455
  has: castVoteInternal(msg.sender, proposalId, tokenIds, support),
  says: castVote votes as the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  source: '0x32f0722259280952cac042141d928bed92bf9840'
  file: contracts/LootDAOLogicV1.sol
  line: 556
  has: loot.ownerOf(tokenIds[i]) == voter,
  says: each token voted with must be owned by the voter
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegate
  source: '0xcdb9f8f9be143b7c72480185459ab9720462a786'
  file: contracts/LootDAOProxy.sol
  line: 88
  has: implementation.delegatecall(msg.data);
  says: the proxy forwards calls to its implementation
  for:
  - proxy_of
  - what
- id: impl
  call: '0xcdb9f8f9be143b7c72480185459ab9720462a786'
  fn: implementation()(address)
  is: '0x32f0722259280952CaC042141D928BeD92Bf9840'
  says: the implementation at the block
  for:
  - proxy_of
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdb9f8f9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: castVoteBySig recovers the voter with ecrecover only; castVote
    stays a direct call; the proxy''s implementation is stated with source and call checks.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter by ecrecover only (LootDAOLogicV1.sol:517); castVote (455) votes as msg.sender with the same ownerOf check (556); proxy delegatecall and implementation() confirmed."
  claims: "4665325358a278c080de26b645cab3a6b8c30a1d9de8135ee75e5b9abbee6252"
related: []
---

## What happens

This governance contract runs its implementation by delegatecall and counts a vote by signature, recovering the voter with ecrecover. A holder whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working, and castVote from the account still works.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x32f0722259280952cac042141d928bed92bf9840#code) recovers the voter with ecrecover and rejects the zero address.
- [castVote](https://etherscan.io/address/0x32f0722259280952cac042141d928bed92bf9840#code) votes as the caller; each token must be owned by the voter.

## Reviewer notes

### Mechanism

castVoteBySig (LootDAOLogicV1.sol, lines 487-531) rebuilds the EIP-712 digest, recovers the signer with ecrecover (line 517) and calls castVoteInternal as that signer. castVoteInternal requires loot.ownerOf(token) == voter (line 556). castVote (445-458) calls the same function with msg.sender, so a holder can always vote by calling directly. The proxy forwards every call to the address in its implementation slot (LootDAOProxy.sol line 88).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: castVoteBySig only uses ecrecover (lines 487-531).
- Ruled out: The direct vote path castVote exists, so nothing is locked; the loss is only the off-chain signed vote.
- Ruled out: No holdings are claimed: this card does not say what the contract holds or who controls its implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
