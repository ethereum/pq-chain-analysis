---
id: governorbravodelegator-0941233c-signed-shortcut-lost
format: 2
title: Olympus governance voters lose signed voting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed votes stop counting for accounts with real code; the same voters can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  name: GovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0xde3f82d378c3b4e3f3f848b8df501914b3317e96#code
  proxy_of: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  copies: 2
  family: d77ea8b9a4fcf06046474f380a402ce5
  upgradeable: 'yes'
  admin: '0x953ea3223d2dd3c1a91e9d6cca1bf7af162c9c39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote or castVoteWithReason; castVoteBySig rejects
  them.
evidence_level: source
checks:
- id: impl
  call: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  fn: implementation()(address)
  is: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  says: the governor delegates to the GovernorBravoDelegate at 0xde3f…7e96
  for:
  - proxy_of
  - upgradeable
  - what
- id: slot2
  storage: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  slot: '0x2'
  is: '0x000000000000000000000000de3f82d378c3b4e3f3f848b8df501914b3317e96'
  says: slot 2 holds the implementation address
  for:
  - proxy_of
- id: fallback
  source: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  file: src/external/governance/GovernorBravoDelegator.sol
  line: 85
  has: implementation.delegatecall(msg.data)
  says: every other call runs the implementation's code
  for:
  - proxy_of
- id: setimpl
  source: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  file: src/external/governance/GovernorBravoDelegator.sol
  lines:
  - 50
  - 58
  has: implementation = implementation_;
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  fn: admin()(address)
  is: '0x953ea3223d2dd3c1a91e9d6cca1bf7af162c9c39'
  says: the admin is the Olympus timelock
  for:
  - upgradeable
- id: name
  call: '0x0941233c964e7d7efeb05d253176e5e634ceffcd'
  fn: name()(string)
  is: Olympus Governor Bravo
  says: the governor names itself Olympus Governor Bravo
  for:
  - what
- id: bysig-recover
  source: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  file: src/external/governance/GovernorBravoDelegate.sol
  line: 561
  has: address signatory = ECDSA.recover(digest, v, r, s);
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  file: src/external/governance/GovernorBravoDelegate.sol
  line: 562
  has: if (signatory == address(0)) revert GovernorBravo_InvalidSignature();
  says: a recovery that returns no address reverts the signed vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-voter
  source: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  file: src/external/governance/GovernorBravoDelegate.sol
  line: 567
  has: castVoteInternal(signatory, proposalId, support),
  says: the signed ballot counts the vote of whoever signed it
  for:
  - what
- id: direct-vote
  source: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  file: src/external/governance/GovernorBravoDelegate.sol
  lines:
  - 515
  - 520
  has: castVoteInternal(msg.sender, proposalId, support),
  says: castVote counts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-reason
  source: '0xde3f82d378c3b4e3f3f848b8df501914b3317e96'
  file: src/external/governance/GovernorBravoDelegate.sol
  lines:
  - 531
  - 540
  has: castVoteInternal(msg.sender, proposalId, support),
  says: castVoteWithReason also counts the caller's vote with no signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0941233c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Olympus Governor Bravo (proxy, implementation 0xde3f...7e96, admin the timelock 0x953e...9c39):
    castVoteBySig recovers the voter''s ECDSA signature with no ERC-1271 path; voters whose accounts take real code
    keep castVote and castVoteWithReason. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only vote by signature beside direct votes, a PQ-19 INFORMATIONAL notice"
  claims: "49a9e665d056a8d6de3c36f8f8a4d56b94ac87dd5b4cebfc1943d0389763f329"
related: []
---

## What happens

Olympus Governor Bravo lets a gOHM voter vote by a direct call or by an ECDSA-signed ballot that anyone can submit. A voter whose account takes real code loses the signed ballot; the direct vote still works, and an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xde3f82d378c3b4e3f3f848b8df501914b3317e96#code) recovers the voter with ECDSA and reverts when no address comes back; castVote counts the caller.

## Reviewer notes

### Mechanism

The address is a GovernorBravoDelegator: its fallback delegate-calls the implementation stored in slot 2, 0xde3f…7e96 (GovernorBravoDelegate). castVoteBySig (lines 549-570) builds the EIP-712 Ballot digest, calls OpenZeppelin 4.8 ECDSA.recover (which reverts when ecrecover returns zero), checks the signatory is not zero and counts the vote of the signatory through castVoteInternal, which takes the signatory's gOHM prior votes. castVote (line 515) and castVoteWithReason (line 531) call castVoteInternal with msg.sender, so the voter's own account can vote directly. Under EIP-8151, ecrecover returns nothing for an account with real code, so its signed ballot reverts; the direct vote is unaffected. The admin is the Olympus timelock 0x953e…9c39, whose admin is this governor, so upgrades go through a governance vote.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 549-570), it only recovers with ECDSA.
- Ruled out: a lock of funds: voting by signature is a shortcut; castVote and castVoteWithReason take no signature and count the caller.
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ECDSA.recover forwards all gas to the precompile and the family has no replays.
- Ruled out: the other address of this code family is the implementation 0xde3f…7e96 itself, which this proxy uses; its own state was not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
