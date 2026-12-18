---
id: governorcharlie-a905f9f0-signed-shortcut-lost
format: 2
title: Amphora governor refuses vote signatures from accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; it can still vote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  name: GovernorCharlie
  project: amphora-protocol
  code: verified
  code_url: https://etherscan.io/address/0xa905f9f0b525420d4e5214e73d70dffe8438d8c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 451
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote or castVoteWithReason; castVoteBySig
  will refuse them.
evidence_level: source
checks:
- id: sig-recover
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  lines:
  - 493
  - 495
  has: address _signatory = ecrecover(_digest, _v, _r, _s);
  says: castVoteBySig recovers the voter with ecrecover and counts that address's votes
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  line: 494
  has: if (_signatory == address(0)) revert GovernorCharlie_InvalidSignature();
  says: a recovery that returns nothing reverts the signed vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  lines:
  - 465
  - 466
  has: _castVoteInternal(msg.sender, _proposalId, _support)
  says: castVote counts the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-vote-reason
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  lines:
  - 475
  - 476
  has: _castVoteInternal(msg.sender, _proposalId, _support)
  says: castVoteWithReason counts the caller's own votes with no signature
  for:
  - action
- id: team
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  line: 13
  has: string public constant NAME = 'Amphora Protocol Governor';
  says: the verified source names the contract Amphora Protocol Governor
  for:
  - project
  - what
- id: exec-gate
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  line: 327
  has: if (msg.sender != address(this)) revert GovernorCharlie_NotGovernorCharlie();
  says: only the governor itself can run executeTransaction
  for:
  - whose
- id: exec-call
  source: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  file: solidity/contracts/governance/GovernorCharlie.sol
  lines:
  - 330
  - 342
  has: '_target.call{value: _value}(_callData);'
  says: executeTransaction runs only queued proposal actions, so what the governor holds moves only by a passed
    proposal
  for:
  - whose
- id: count
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: proposalCount()(uint256)
  is: '5'
  says: five proposals have been made
  for:
  - what
- id: state1
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: state(uint256)(uint8)
  args:
  - '1'
  is: '2'
  says: proposal 1 is Canceled
  for:
  - what
- id: state2
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: state(uint256)(uint8)
  args:
  - '2'
  is: '7'
  says: proposal 2 is Executed
  for:
  - what
- id: state3
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: state(uint256)(uint8)
  args:
  - '3'
  is: '7'
  says: proposal 3 is Executed
  for:
  - what
- id: state4
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: state(uint256)(uint8)
  args:
  - '4'
  is: '3'
  says: proposal 4 is Defeated
  for:
  - what
- id: state5
  call: '0xa905f9f0b525420d4e5214e73d70dffe8438d8c8'
  fn: state(uint256)(uint8)
  args:
  - '5'
  is: '7'
  says: proposal 5 is Executed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a905f9f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Amphora GovernorCharlie: castVoteBySig counts only ECDSA signatures, no ERC-1271; voters keep
    castVote/castVoteWithReason. PQ-19, INFORMATIONAL (re-rated from LOW); dormant, all five proposals closed, reopenable
    by a holder above threshold. Team from the governor name string. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ecrecover signatory and reverts on zero (GovernorCharlie.sol:493-495); castVote/castVoteWithReason (465, 475) count msg.sender; proposals 1-5 all final on node"
  claims: "8f8203b6ba3573c1bab9ba9027f55d1b453575cb186add17643f378337cac6a2"
related: []
---

## What happens

Amphora's governor counts a vote cast by a direct call or by an ECDSA-signed ballot that anyone can submit. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working, and direct voting stays open. No proposal is open for voting at the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa905f9f0b525420d4e5214e73d70dffe8438d8c8#code) counts the votes of the address ecrecover returns, and reverts when it returns zero.
- [castVote](https://etherscan.io/address/0xa905f9f0b525420d4e5214e73d70dffe8438d8c8#code) counts the caller's own votes with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (lines 483-498) builds the EIP-712 digest of Ballot(proposalId, support), recovers the signer with ecrecover (line 493), reverts with InvalidSignature when it is zero (line 494) and passes the recovered address to _castVoteInternal, which counts that address's AMPH votes at the proposal's start block. Under EIP-8151 ecrecover returns nothing for an account with real code, so its signed ballot reverts. castVote (465-469) and castVoteWithReason (475-479) call the same _castVoteInternal with msg.sender and take no signature. Proposals, queueing and execution use msg.sender only; executeTransaction may only be called by the governor itself (line 327), so what the address holds moves only through passed proposals. At the block proposalCount is 5 and proposals 1 to 5 are Canceled, Executed, Executed, Defeated and Executed; no call reached the address in the 90 days before the block. Proposing needs AMPH votes above the threshold or a whitelist entry (line 166), so a new vote can still be opened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 483-498), but castVote is a direct path open to any account.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas forwarded (line 493), and the dossier lists no replay of this address.
- Ruled out: a signature another party relies on later: a ballot is counted once when submitted (hasVoted, line 514) and never rechecked.
- Ruled out: the AMPH token's own delegation by signature, which is a separate contract and not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
