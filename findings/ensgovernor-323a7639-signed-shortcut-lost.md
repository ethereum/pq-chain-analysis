---
id: ensgovernor-323a7639-signed-shortcut-lost
format: 2
title: ENS voters whose accounts take real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter loses only the signed vote, by moving to real code; the direct vote stays
  open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  name: ENSGovernor
  project: ens
  label: 'ENS: Governance'
  code: verified
  code_url: https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 178
impact: liveness
action: Tell voters who move their accounts to real code to vote by calling castVote or castVoteWithReason directly.
evidence_level: source
checks:
- id: bysig
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 298
  - 304
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from ECDSA.recover of the signed ballot and counts that voter's vote
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 271
  - 274
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reason
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 279
  - 286
  has: return _castVote(proposalId, voter, support, reason);
  says: castVoteWithReason counts the caller's own vote with a reason
  for:
  - action
  - justification
- id: zero
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: name
  call: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  fn: name()(string)
  args: []
  is: ENS Governor
  says: the governor names itself ENS Governor on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-323a7639, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENS Governor: castVoteBySig gets the voter only from OpenZeppelin 4.x ECDSA.recover, no ERC-1271;
    voters can still vote directly with castVote or castVoteWithReason. The relayer''s gas-limit failure is this
    address''s sender-gas-limits card. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ECDSA.recover (Governor.sol:298-304, no ERC-1271), castVote/castVoteWithReason count msg.sender (271-286); name() is ENS Governor"
  claims: "b4316fe1a6dde46d8ac6190e6382ff4febe217a38d01e0bfc01e2bf58b60b631"
related: []
---

## What happens

The ENS governor counts a vote from the voter's own call (castVote) or from the voter's ECDSA signature relayed by anyone (castVoteBySig). A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code) takes the voter from ECDSA.recover; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 291-305) recovers the voter from an EIP-712 Ballot(proposalId, support) with ECDSA.recover (OpenZeppelin 4.x, ECDSA only) and counts that voter's weight through _castVote. If ecrecover returns nothing, tryRecover gives address(0) and recover reverts with 'ECDSA: invalid signature' (ECDSA.sol lines 170-173, 23-24), so the signed vote of a voter whose account has real code fails. castVote (lines 271-274) and castVoteWithReason (lines 279-286) count msg.sender's vote with the same _castVote. ENSGovernor overrides none of these.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSA.recover only (line 298) and asks no contract.
- Ruled out: a lost act: the direct castVote and castVoteWithReason count the caller's vote with the same weight, so the act stays open.
- Ruled out: breaks by itself: relayed castVoteBySig transactions replayed under EIP-8151 alone run out of gas at their sender's limit; that is the separate sender-gas-limits card on this address, not this notice.
- Ruled out: delegation of voting power (delegateBySig, permit) is the ENS token's own notice, not this governor's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
