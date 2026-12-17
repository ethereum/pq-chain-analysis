---
id: uniongovernor-011e5846-signed-shortcut-lost
format: 2
title: Union Governor voters whose accounts take real code lose signed votes
status: candidate
severity: INFORMATIONAL
justification: A voter whose account takes real code loses only the signed vote; voting by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  name: UnionGovernor
  code: verified
  code_url: https://etherscan.io/address/0x011e5846975c6463a8c6337eecf3cbf64e328884#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to vote with castVote from their own account once it takes real code; signed votes stop counting
  then.
evidence_level: source
checks:
- id: bysig
  source: '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 318
  - 324
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote of the address that ECDSA recovers from the signed ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 291
  - 293
  has: address voter = _msgSender();
  says: castVote counts the vote of the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timelock
  call: '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  fn: timelock()(address)
  args: []
  is: '0xbbd3321f377742c4b3fe458b270c2f271d3294d8'
  says: the governor's timelock at the block
  for:
  - evidence-2
  - what
- id: no-proposer
  call: '0xbbd3321f377742c4b3fe458b270c2f271d3294d8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  is: false
  says: the timelock does not give this governor PROPOSER_ROLE
  for:
  - evidence-2
  - what
- id: queue
  source: '0x011e5846975c6463a8c6337eecf3cbf64e328884'
  file: '@openzeppelin/contracts/governance/extensions/GovernorTimelockControl.sol'
  line: 95
  has: _timelock.scheduleBatch(targets, values, calldatas, 0, descriptionHash, delay);
  says: queueing a passed proposal schedules it on the timelock, which needs the proposer role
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
- who: r-011e5846, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Union Governor: castVoteBySig accepts only ECDSA, beside direct castVote: PQ-19, INFORMATIONAL. Dormant
    at the block: its timelock does not give it the proposer role, so a passed vote cannot be queued; the timelock
    holds its own admin role and could grant it again. Candidate: who holds the proposer role (and whether a newer
    governor replaced this one) needs the timelock''s role logs. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ECDSA.recover (Governor.sol:318) beside castVote's _msgSender() (:292); node: timelock 0xbbd3..94d8 denies this governor PROPOSER_ROLE"
  claims: "de19afc3d07c1e22551acc727db057bc053be4d2e298b64fa0224f18aed1cdd4"
related: []
---

## What happens

Union Governor counts a vote cast by a direct call or a vote signed with ECDSA and sent by anyone. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working. This governor holds no proposer role on its timelock, so a passed vote cannot be queued now.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x011e5846975c6463a8c6337eecf3cbf64e328884#code) takes the voter from an ECDSA recovery; castVote takes the caller.
- Its [timelock](https://etherscan.io/address/0xbbd3321f377742c4b3fe458b270c2f271d3294d8#readContract) does not give this governor the proposer role that queueing needs.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 311-324) hashes Ballot(proposalId, support) under EIP-712 and takes the voter from ECDSA.recover; _castVote (lines 333-350) then counts that address's past votes from the Union Token. castVote and castVoteWithReason (lines 291-306) do the same for the caller. Under EIP-8151 a voter whose account has real code recovers nothing, so ECDSA.recover reverts and only the direct call counts its vote. There is no ERC-1271 path. At the block the governor's timelock is 0xbbd3...94d8, which does not grant this governor PROPOSER_ROLE; queue (GovernorTimelockControl lines 83-100) calls scheduleBatch, which needs it, so a passed proposal cannot be queued. PROPOSER_ROLE is administered by TIMELOCK_ADMIN_ROLE, which the timelock holds itself, so a timelock operation could grant it again. proposalCount is 3; the token is 0x5dfe...535c (Union Token).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (Governor.sol lines 311-324).
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all gas, so no gas amount is fixed here.
- Ruled out: the Union Token's own delegateBySig is a signature path of another address (0x5dfe42eea70a3e6f93ee54ed9c321af07a85535c) and is not part of this card.

### Questions

- Which addresses hold PROPOSER_ROLE on timelock 0xbbd3321f377742c4b3fe458b270c2f271d3294d8 at block 26,438,999 (its RoleGranted and RoleRevoked logs)? It shows whether a newer governor replaced this one, and so whether this address is retired.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
