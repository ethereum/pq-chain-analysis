---
id: governorbravodelegator-8a994c6f-signed-shortcut-lost
format: 2
title: Ampleforth voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  name: GovernorBravoDelegator
  project: ampleforth
  code: verified
  code_url: https://etherscan.io/address/0x444133fe9488cbec995fd28601b3b1ad01b7fb9c#code
  proxy_of: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x223592a191ecfc7fdc38a9256c3bd96e771539a9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: sigvote
  source: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  file: GovernorBravoDelegate.sol
  lines:
  - 247
  - 249
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  file: GovernorBravoDelegate.sol
  lines:
  - 225
  - 226
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  slot: '0x2'
  is: '0x000000000000000000000000444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  says: the delegator's implementation slot points at GovernorBravoDelegate
  for:
  - evidence-1
  - proxy_of
  - what
- id: implcode
  code: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  is: contract
  says: the implementation holds code
  for:
  - proxy_of
- id: name
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  fn: name()(string)
  is: Ampleforth Governor Bravo
  says: the governor names itself Ampleforth Governor Bravo
  for:
  - project
  - what
- id: setimpl
  source: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  file: GovernorBravoDelegator.sol
  lines:
  - 38
  - 43
  has: implementation = implementation_;
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  fn: admin()(address)
  is: '0x223592a191ecfc7fdc38a9256c3bd96e771539a9'
  says: the delegator's admin is set, to the Timelock
  for:
  - upgradeable
- id: tladmin
  call: '0x223592a191ecfc7fdc38a9256c3bd96e771539a9'
  fn: admin()(address)
  is: '0x57981b1eafe4b18ec97f8b10859b40207b364662'
  says: the Timelock's admin is a Safe, not this governor
  for:
  - what
- id: safethr
  call: '0x57981b1eafe4b18ec97f8b10859b40207b364662'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs two signatures
  for:
  - notes
- id: tlqueue
  source: '0x223592a191ecfc7fdc38a9256c3bd96e771539a9'
  file: Timelock.sol
  lines:
  - 62
  - 63
  has: 'require(msg.sender == admin, "Timelock::queueTransaction: Call must come from admin.");'
  says: only the Timelock's admin can queue a transaction
  for:
  - what
- id: count
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  fn: proposalCount()(uint256)
  is: '58'
  says: 58 proposals have been made
  for:
  - what
- id: last
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  fn: state(uint256)(uint8)
  args:
  - '58'
  is: '3'
  says: the latest proposal is in state Defeated
  for:
  - what
- id: prev
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  fn: state(uint256)(uint8)
  args:
  - '57'
  is: '7'
  says: proposal 57 was executed
  for:
  - what
- id: no1271
  bytecode: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: no1271s
  bytecode: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 constant
  for:
  - notes
- id: gqueue
  source: '0x444133fe9488cbec995fd28601b3b1ad01b7fb9c'
  file: GovernorBravoDelegate.sol
  lines:
  - 133
  - 135
  has: timelock.queueTransaction(target, value, signature, data, eta);
  says: the governor's queue goes through Timelock.queueTransaction
  for:
  - what
- id: p57
  call: '0x8a994c6f55be1fd2b4d0dc3b8f8f7d4e3a2da8f1'
  data: '0x328dd9820000000000000000000000000000000000000000000000000000000000000039'
  is: '0x000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000223592a191ecfc7fdc38a9256c3bd96e771539a9000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000244dd18bf500000000000000000000000057981b1eafe4b18ec97f8b10859b40207b36466200000000000000000000000000000000000000000000000000000000'
  says: proposal 57's only action is Timelock.setPendingAdmin(0x57981b1e…, the Safe)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8a994c6f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: omits that executed proposal 57 moved the Timelock''s admin to a 2-of-4 Safe, so this
    governor can no longer queue anything; the card should say the governor is dormant (retired from the Timelock)
    unless the Safe hands control back (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ampleforth GovernorBravo proxy: castVoteBySig recovers the voter with ecrecover, no ERC-1271; castVote
    counts the caller''s own vote directly. PQ-19 migration notice, INFORMATIONAL. Refuter objection what-3 adopted:
    the card now says executed proposal 57 made a Safe the Timelock''s admin, so proposals passed here cannot be
    queued (checks p57, prev, tladmin, tlqueue, gqueue).'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; signed votes with a direct castVote, a PQ-19 notice at INFORMATIONAL, and the Timelock's Safe admin is stated."
  claims: "74d3f18c35261577bdad8829e2128c3e3b7c4011eeb376a46a795de0db48e952"
related: []
---

## What happens

Ampleforth's governor counts a vote the voter sends, or one signed with ECDSA and sent by anyone. A voter whose account takes real code loses the signed vote; a delegation keeps it. No vote is open, and since proposal 57 a Safe is the Timelock's admin, so passed proposals cannot be queued.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x444133fe9488cbec995fd28601b3b1ad01b7fb9c#code) counts the vote of the address ecrecover returns; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

The address is a Compound-style GovernorBravoDelegator: its fallback delegatecalls the implementation stored in slot 2 (0x444133fe..., GovernorBravoDelegate). castVoteBySig (lines 243-250) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover, requires it non-zero and calls castVoteInternal(signatory, ...). castVote (lines 225-227) calls castVoteInternal(msg.sender, ...), the same act without a signature. castVoteInternal requires the proposal Active and counts the voter's prior FORTH votes. _setImplementation (delegator, lines 38-46) is admin only; the admin is the Timelock 0x223592a1.... At the block the Timelock's own admin is a 2-of-4 Safe 1.3.0 (0x57981b1e...), not this governor, and the Timelock's queueTransaction and executeTransaction accept only its admin (Timelock.sol lines 62-63, 82-83), so a proposal passed here cannot be queued until the Timelock's admin is changed back. 58 proposals exist; proposal 58 is Defeated and proposal 57 was executed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 243-250), and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a fixed gas amount: the code is Solidity 0.6.11 and ecrecover is called through the compiler with all gas; the dossier lists no replay.
- Ruled out: unused or wrong code: slot 2 of this address points at 0x444133fe..., whose verified source is GovernorBravoDelegate, and this address answers name() as Ampleforth Governor Bravo.
- Ruled out: a closed path: proposals can still be made and voted on, and the Safe that administers the Timelock is live; the signed path is idle, not closed for good.
- Ruled out: the FORTH token's own signed delegation is another contract and not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
