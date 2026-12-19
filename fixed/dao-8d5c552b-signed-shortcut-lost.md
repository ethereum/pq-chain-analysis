---
id: dao-8d5c552b-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose signed votes on this governor
status: candidate
severity: INFORMATIONAL
justification: Only the signed vote stops for a voter that moves to real code; a direct vote does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  name: DAO
  code: verified
  code_url: https://etherscan.io/address/0xf04859fe031a351c54e3772ea65c77a3506c5f37#code
  proxy_of: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  copies: 2
  family: 818bf5d2e55457e263bba3193a227d6e
  upgradeable: 'yes'
  admin: '0x0562a70a3148aad4c14e8d4c99b83e4f0b19e0df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts will take real code to vote by a direct call; their signed votes fail here.
evidence_level: source
checks:
- id: bysig-recover
  source: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 509
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signed ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-count
  source: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 515
  has: return _castVote(proposalId, voter, support, "");
  says: the recovered voter's vote is cast and counted
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 469
  - 471
  has: address voter = _msgSender();
  says: castVote casts the same vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature, so recover reverts instead of counting a vote
  for:
  - action
  - what
- id: active-guard
  source: '0xf04859fe031a351c54e3772ea65c77a3506c5f37'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 579
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: a vote, signed or direct, needs an active proposal
  for:
  - evidence-2
  - what
- id: clock-mode
  call: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  fn: CLOCK_MODE()(string)
  args: []
  is: mode=blocknumber&from=default
  says: the governor's clock counts block numbers
  for:
  - evidence-2
  - what
- id: voting-delay
  call: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  fn: votingDelay()(uint256)
  args: []
  is: '7200'
  says: a proposal opens for votes 7,200 blocks after it is made
  for:
  - evidence-2
  - what
- id: voting-period
  call: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  fn: votingPeriod()(uint256)
  args: []
  is: '21600'
  says: a proposal stays open for votes 21,600 blocks
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  fn: proposalThreshold()(uint256)
  args: []
  is: '100000'
  says: a holder with 100,000 votes (token base units) can make a proposal and reopen voting
  for:
  - notes
- id: proposals-01
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26410199
  to: 26411198
  count: 0
  says: no proposal was made in blocks 26,410,199 to 26,411,198
  for:
  - evidence-2
  - what
- id: proposals-02
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26411199
  to: 26412198
  count: 0
  says: no proposal was made in blocks 26,411,199 to 26,412,198
  for:
  - evidence-2
  - what
- id: proposals-03
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26412199
  to: 26413198
  count: 0
  says: no proposal was made in blocks 26,412,199 to 26,413,198
  for:
  - evidence-2
  - what
- id: proposals-04
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26413199
  to: 26414198
  count: 0
  says: no proposal was made in blocks 26,413,199 to 26,414,198
  for:
  - evidence-2
  - what
- id: proposals-05
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26414199
  to: 26415198
  count: 0
  says: no proposal was made in blocks 26,414,199 to 26,415,198
  for:
  - evidence-2
  - what
- id: proposals-06
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26415199
  to: 26416198
  count: 0
  says: no proposal was made in blocks 26,415,199 to 26,416,198
  for:
  - evidence-2
  - what
- id: proposals-07
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26416199
  to: 26417198
  count: 0
  says: no proposal was made in blocks 26,416,199 to 26,417,198
  for:
  - evidence-2
  - what
- id: proposals-08
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26417199
  to: 26418198
  count: 0
  says: no proposal was made in blocks 26,417,199 to 26,418,198
  for:
  - evidence-2
  - what
- id: proposals-09
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26418199
  to: 26419198
  count: 0
  says: no proposal was made in blocks 26,418,199 to 26,419,198
  for:
  - evidence-2
  - what
- id: proposals-10
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26419199
  to: 26420198
  count: 0
  says: no proposal was made in blocks 26,419,199 to 26,420,198
  for:
  - evidence-2
  - what
- id: proposals-11
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26420199
  to: 26421198
  count: 0
  says: no proposal was made in blocks 26,420,199 to 26,421,198
  for:
  - evidence-2
  - what
- id: proposals-12
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26421199
  to: 26422198
  count: 0
  says: no proposal was made in blocks 26,421,199 to 26,422,198
  for:
  - evidence-2
  - what
- id: proposals-13
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26422199
  to: 26423198
  count: 0
  says: no proposal was made in blocks 26,422,199 to 26,423,198
  for:
  - evidence-2
  - what
- id: proposals-14
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26423199
  to: 26424198
  count: 0
  says: no proposal was made in blocks 26,423,199 to 26,424,198
  for:
  - evidence-2
  - what
- id: proposals-15
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26424199
  to: 26425198
  count: 0
  says: no proposal was made in blocks 26,424,199 to 26,425,198
  for:
  - evidence-2
  - what
- id: proposals-16
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26425199
  to: 26426198
  count: 0
  says: no proposal was made in blocks 26,425,199 to 26,426,198
  for:
  - evidence-2
  - what
- id: proposals-17
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26426199
  to: 26427198
  count: 0
  says: no proposal was made in blocks 26,426,199 to 26,427,198
  for:
  - evidence-2
  - what
- id: proposals-18
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26427199
  to: 26428198
  count: 0
  says: no proposal was made in blocks 26,427,199 to 26,428,198
  for:
  - evidence-2
  - what
- id: proposals-19
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26428199
  to: 26429198
  count: 0
  says: no proposal was made in blocks 26,428,199 to 26,429,198
  for:
  - evidence-2
  - what
- id: proposals-20
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26429199
  to: 26430198
  count: 0
  says: no proposal was made in blocks 26,429,199 to 26,430,198
  for:
  - evidence-2
  - what
- id: proposals-21
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26430199
  to: 26431198
  count: 0
  says: no proposal was made in blocks 26,430,199 to 26,431,198
  for:
  - evidence-2
  - what
- id: proposals-22
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431199
  to: 26432198
  count: 0
  says: no proposal was made in blocks 26,431,199 to 26,432,198
  for:
  - evidence-2
  - what
- id: proposals-23
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26432199
  to: 26433198
  count: 0
  says: no proposal was made in blocks 26,432,199 to 26,433,198
  for:
  - evidence-2
  - what
- id: proposals-24
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433199
  to: 26434198
  count: 0
  says: no proposal was made in blocks 26,433,199 to 26,434,198
  for:
  - evidence-2
  - what
- id: proposals-25
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26434199
  to: 26435198
  count: 0
  says: no proposal was made in blocks 26,434,199 to 26,435,198
  for:
  - evidence-2
  - what
- id: proposals-26
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435199
  to: 26436198
  count: 0
  says: no proposal was made in blocks 26,435,199 to 26,436,198
  for:
  - evidence-2
  - what
- id: proposals-27
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26436199
  to: 26437198
  count: 0
  says: no proposal was made in blocks 26,436,199 to 26,437,198
  for:
  - evidence-2
  - what
- id: proposals-28
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437199
  to: 26438198
  count: 0
  says: no proposal was made in blocks 26,437,199 to 26,438,198
  for:
  - evidence-2
  - what
- id: proposals-29
  logs: '0x8d5c552bb20117090593148e6bbe021337ff72f8'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26438199
  to: 26438999
  count: 0
  says: no proposal was made in blocks 26,438,199 to 26,438,999
  for:
  - evidence-2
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
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): this Governor proxy counts castVoteBySig
    for the address ECDSA recovers, beside the direct castVote. No proposal was made in the 28,800 blocks of the
    current voting delay and period; whether an older proposal made under longer settings is still open is an open
    question, so the card stays a candidate. The first card check rejected the unscoped dormant claim, now scoped;
    the refuter was unsure only on that open question; the second card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter by ECDSA (GovernorUpgradeable.sol 509-515), castVote counts msg.sender (469-471), zero recovery reverts (ECDSA 140-141); window reads and 29 log checks pass"
  claims: "4e6d1e014502f74db613075f245c1b6c3c1e45cabbdfb1ea0ab80dbfa665b44e"
related: []
---

## What happens

This governor counts votes cast directly or by an ECDSA signature anyone submits. A voter whose account takes real code loses the signed vote; the direct vote works, and an EIP-7702 delegation still signs. No proposal was made in the last 28,800 blocks, the current voting delay plus period.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xf04859fe031a351c54e3772ea65c77a3506c5f37#code) recovers the voter with ECDSA and counts that address's votes; castVote counts the caller's.
- [The governor](https://etherscan.io/address/0x8d5c552bb20117090593148e6bbe021337ff72f8#code) accepts a vote only while a proposal is active; none was made in the 28,800 blocks before the block.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation is the DAO governor (OpenZeppelin upgradeable Governor with settings, simple counting, token votes, quorum fraction and timelock control). castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeable.sol 502-548) recover the voter from an EIP-712 ballot with ECDSA and pass that address to _castVote, which requires the proposal to be Active (line 579) and counts the voter's past votes at the snapshot. castVote, castVoteWithReason and castVoteWithReasonAndParams (469-497) do the same for msg.sender. Under EIP-8151 a voter with real code recovers to zero, and ECDSA.recover reverts with 'ECDSA: invalid signature' (ECDSAUpgradeable.sol 140-141, 27), so the signed vote fails and nothing is miscounted. The signature is checked when the vote is submitted, so signing before migrating does not help. The clock counts blocks; votingDelay is 7,200 and votingPeriod 21,600, so a proposal is pending or active only if made in the last 28,800 blocks. ProposalCreated logs from 26,410,199 to 26,438,999, read in 1,000-block windows, hold none. An older proposal made under longer settings, before a governance change, was not ruled out. A holder with proposalThreshold (100,000 base units) of votes can propose; no check reads whether any holder has that many. The settings change only through governance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig (lines 509-515) calls ECDSA recover only and has no isValidSignature call.
- Ruled out: a stored signer key: the recovered address is the voter itself, not a stored key, so this is not a key-rotation notice.
- Ruled out: a wrong vote counted under EIP-8151: a zero recovery reverts in ECDSA.recover (lines 140-141, 27).

### Questions

- Whether any proposal made before block 26,410,199 under longer voting settings is still open: no check reads the history of the voting settings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
