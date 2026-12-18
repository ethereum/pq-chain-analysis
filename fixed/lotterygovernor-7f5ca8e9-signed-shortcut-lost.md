---
id: lotterygovernor-7f5ca8e9-signed-shortcut-lost
format: 2
title: EthernaLotto voters whose accounts take real code lose signed votes
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes of accounts with real code stop; they can still vote by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  name: LotteryGovernor
  code: verified
  code_url: https://etherscan.io/address/0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7#code
  copies: 2
  family: a51edf03cadb80f05923532312746150
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts move to real code to vote by calling castVote themselves, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter recovered with ECDSA from the signed ballot and casts its vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-params
  source: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 491
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig casts the vote of the ECDSA-recovered voter
  for:
  - what
- id: recover-zero
  source: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature, which reverts
  for:
  - justification
  - what
- id: direct
  source: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote takes the caller as the voter, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gov-name
  call: '0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7'
  fn: name()(string)
  is: EthernaLotto
  says: the governor's name at the block is EthernaLotto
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
- who: r-7f5ca8e9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthernaLotto governor: castVoteBySig accepts only the voter''s ECDSA signature (no ERC-1271);
    castVote stays open; it still proposes to the timelock. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "beb3428dcbeb9dcffa79316f234a8de0770fa6cf6b5e19cfdf04e9b9567130e4"
related: []
---

## What happens

This EthernaLotto governor counts a vote cast by a direct call, or one signed with ECDSA and sent by anyone. A voter whose account takes real code can no longer vote by signature; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7f5ca8e9664d66fc7c11d26c7d9b750988d5c8a7#code) recovers the voter with ECDSA; castVote takes the caller as the voter.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 446-460) and castVoteWithReasonAndParamsBySig (465-492) recover the voter from an EIP-712 ballot with ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol 152-154, 27). Under EIP-8151 a voter with real code recovers to nothing, so the signed vote reverts. castVote, castVoteWithReason and castVoteWithReasonAndParams (413-441) take _msgSender() as the voter and reach the same _castVote, whose guards are the proposal being Active (line 523) and the voter not having voted (GovernorCountingSimple line 94). The governor has no pause. At the block: name EthernaLotto, token 0x47c0...bf6e (ELOT), timelock 0x1c46...f654 holding PROPOSER_ROLE for this governor, voting delay 0, period 100 blocks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig and castVoteWithReasonAndParamsBySig call ECDSA.recover only (Governor.sol 453, 474).
- Ruled out: a rated issue: the recovery forwards all gas through the ECDSA library, and a signed vote is acted on at once, not rechecked later.
- Ruled out: the token's own permit and delegateBySig run in the token contract 0x47c0f5b9ffdcc1b295a9b722e19686490c1cbf6e, not here; that is another row.
- Ruled out: whose money: the governor holds no ETH or priced tokens at the block and I did not list other tokens it may hold, so whose stays empty.
- Ruled out: activity: the dossier counts no calls in 90 days; I could not list proposals without logs, so the card does not say whether a vote is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
