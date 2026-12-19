---
id: gitcoingovernor-9d4c6356-signed-shortcut-lost
format: 2
title: Gitcoin voters with real code lose the signed vote, keep castVote
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code still votes by calling castVote itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  name: GitcoinGovernor
  code: verified
  code_url: https://etherscan.io/address/0x9d4c63565d5618310271bf3f3c01b2954c1d1639#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell GTC voters that once their accounts take real code they must vote here by calling castVote themselves.
evidence_level: source
checks:
- id: bysig
  source: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  file: lib/flexible-voting/lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 453
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote of the address recovered from the ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: frac
  source: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  file: lib/flexible-voting/src/GovernorCountingFractional.sol
  lines:
  - 290
  - 343
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig also counts the vote of the recovered address
  for:
  - what
- id: direct
  source: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  file: lib/flexible-voting/lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 413
  - 415
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token
  call: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  fn: token()(address)
  is: '0xDe30da39c46104798bB5aA3fe8B9e0e1F348163F'
  says: votes are weighted by the GTC token
  for:
  - what
- id: exec
  tx: '0x50364b5286205edc80253db8fecee5824fba6de49d455ad35ca4be769dcf5fb2'
  to: '0x9d4c63565d5618310271bf3f3c01b2954c1d1639'
  ok: true
  says: a proposal execution sent to this governor succeeded
  for:
  - evidence-2
  - what
- id: newadmin
  logs: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  topic: '0x71614071b88dee5e0b2ae578a9dd7b2ebbe9ae832ba419dc0242cd065a290b6c'
  from: 26127931
  to: 26127931
  has: ef41cbd211076e8b1901e214bf751d404cf06638
  says: in that block the timelock emitted NewAdmin for Gitcoin Governor Charlie
  for:
  - evidence-2
  - what
- id: admin
  call: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  fn: admin()(address)
  is: '0xef41CbD211076E8b1901e214Bf751d404cf06638'
  says: the timelock's admin at the block is Gitcoin Governor Charlie, not this governor
  for:
  - what
- id: charlie
  call: '0xef41cbd211076e8b1901e214bf751d404cf06638'
  fn: name()(string)
  is: Gitcoin Governor Charlie
  says: the new admin is Gitcoin Governor Charlie
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d4c6356, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate with an open question. Refuter agreed it is dormant, not retired
    for good: Charlie''s timelock could set this governor as pending admin and anyone could call __acceptAdmin.
    Afterwards I removed a date from What happens and the unbacked word ''last''.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: castVoteBySig and the params variant count the ECDSA-recovered voter, castVote counts the caller, votes are weighted by GTC, and an executed proposal made Gitcoin Governor Charlie the timelock admin, which it is at the block. It stays a candidate with an open question on later proposals."
  claims: "4f2f714633c69ab8b3e9ead2b5255e9ee72309c198c7dcbb99d54d23831ccaf9"
related: []
---

## What happens

Gitcoin's Governor Bravo counts a vote from the voter's own call or its ECDSA signature sent by anyone. It is retired: a proposal it executed gave the timelock to Gitcoin Governor Charlie. A voter whose account takes real code loses only the signed vote; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x9d4c63565d5618310271bf3f3c01b2954c1d1639#code) takes the voter from ECDSA.recover; castVote takes the caller.
- [This transaction](https://etherscan.io/tx/0x50364b5286205edc80253db8fecee5824fba6de49d455ad35ca4be769dcf5fb2) executed the proposal that made Gitcoin Governor Charlie the timelock's admin.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 446-460) and castVoteWithReasonAndParamsBySig (GitcoinGovernor.sol line 103, routed to GovernorCountingFractional.sol lines 269-344) recover the voter from an EIP-712 ballot with ECDSA.recover, which calls ecrecover only, and count that voter's GTC weight through _castVote. castVote, castVoteWithReason and castVoteWithReasonAndParams (Governor.sol lines 413-438) count the caller's vote the same way. Under EIP-8151 a voter whose account has real code no longer recovers, so only the signed paths are lost. At block 26,438,999 the Compound timelock this governor was built on answers to 0xef41cbd2... (Gitcoin Governor Charlie): transaction 0x50364b52... executed this governor's proposal that called setPendingAdmin(Charlie) and Charlie's __acceptAdmin. Charlie's governance can hand the timelock back (setPendingAdmin, then __acceptAdmin here, GovernorTimelockCompound.sol line 168), so the governor is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: ECDSA.recover calls ecrecover (ECDSA.sol line 152) and no isValidSignature appears in the source.
- Ruled out: a closed path: voting has no guard tied to the timelock, and Charlie's governance could make this governor admin again.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and the dossier lists no replay of this code that fails under EIP-8151.

### Questions

- Did anyone create a proposal on this governor after block 26,127,931 (ProposalCreated, topic 0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0), and is one active at block 26,438,999?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
