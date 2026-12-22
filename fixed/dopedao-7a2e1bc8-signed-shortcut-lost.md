---
id: dopedao-7a2e1bc8-signed-shortcut-lost
format: 2
title: 'DopeDAO governor: signed votes stop for voters whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a voter moves its account to real code, and that voter can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  name: DopeDAO
  code: verified
  code_url: https://etherscan.io/address/0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with a direct castVote call; their signed votes stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  lines:
  - 291
  - 305
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  file: '@openzeppelin/contracts@4.3.0/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  lines:
  - 271
  - 274
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-sel
  selector: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: castVoteBySig is in the deployed code
  for:
  - notes
- id: no-permit
  selector: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the governor has no permit function
  for:
  - notes
- id: no-delegatebysig
  selector: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the governor has no delegateBySig function
  for:
  - notes
- id: timelock
  call: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  fn: timelock()(address)
  is: '0xB57Ab8767CAe33bE61fF15167134861865F7D22C'
  says: the governor's timelock
  for:
  - evidence-2
  - what
- id: tl-admin
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  fn: admin()(address)
  is: '0xDBd38F7e739709fe5bFaE6cc8eF67C3820830E0C'
  says: the timelock's admin is another address, not this governor
  for:
  - evidence-2
  - what
- id: tl-pending
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  fn: pendingAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the timelock has no pending admin
  for:
  - notes
- id: other-name
  call: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  fn: name()(string)
  is: DopeDAO
  says: the timelock's admin is a governor named DopeDAO
  for:
  - evidence-2
  - what
- id: other-timelock
  call: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  fn: timelock()(address)
  is: '0xB57Ab8767CAe33bE61fF15167134861865F7D22C'
  says: the other DopeDAO governor uses the same timelock
  for:
  - notes
- id: queue-line
  source: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  file: '@openzeppelin/contracts@4.3.0/governance/extensions/GovernorTimelockCompound.sol'
  lines:
  - 143
  - 166
  has: _timelock.queueTransaction(targets[i], values[i], "", calldatas[i], eta);
  says: queue passes each action to the timelock's queueTransaction
  for:
  - evidence-2
  - what
- id: queue-fails
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  from: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  data: '0x3a66f901000000000000000000000000b57ab8767cae33be61ff15167134861865f7d22c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afe962700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: queueTransaction reverts when this governor calls it
  for:
  - evidence-2
  - what
- id: other-queues
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  from: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  data: '0x3a66f901000000000000000000000000b57ab8767cae33be61ff15167134861865f7d22c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afe962700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x1bc0abeec2414bdd90b3b856a342e8d8af1ea27793f4d516ed606e0c043ec7bc'
  says: the same queueTransaction succeeds when the other DopeDAO governor calls it
  for:
  - evidence-2
- id: set-pending
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  from: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  data: '0x4dd18bf50000000000000000000000007a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  is: 0x
  says: setPendingAdmin(this governor) succeeds when the timelock calls it, as a proposal it executes would
  for:
  - evidence-3
- id: set-pending-guard
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  from: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  data: '0x4dd18bf50000000000000000000000007a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  reverts_with: 'Timelock::setPendingAdmin: Call must come from Timelock.'
  says: only the timelock itself, that is an executed proposal, can set a pending admin
  for:
  - evidence-3
- id: accept
  source: '0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e'
  file: '@openzeppelin/contracts@4.3.0/governance/extensions/GovernorTimelockCompound.sol'
  lines:
  - 219
  - 221
  has: _timelock.acceptAdmin();
  says: anyone can make this governor accept the timelock's admin role once it is pending
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7a2e1bc8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DopeDAO governor: castVoteBySig accepts only the voter''s ECDSA signature (no ERC-1271); castVote
    stays open. Dormant: another DopeDAO governor is the timelock''s admin, which can hand the timelock back. LOW
    to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "2f0335ea199408f90766a863e66f365031a36092bc1534f87d57e96644ec1f85"
related: []
---

## What happens

This governor counts a vote signed with ECDSA or sent by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps the direct call; an EIP-7702 delegation keeps both. Its proposals cannot be queued today: another DopeDAO governor is the timelock's admin.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7a2e1bc839ef2be3ae404e8f7397b70a1521987e#code) recovers the voter with ECDSA; castVote counts the caller's vote with no signature.
- The [timelock](https://etherscan.io/address/0xb57ab8767cae33be61ff15167134861865f7d22c)'s admin is another DopeDAO governor, so queueing from this one reverts.
- A proposal of the [current admin](https://etherscan.io/address/0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c) can make this governor the timelock's pending admin, which it can then accept.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 291-305) recovers the voter with ECDSA.recover (OpenZeppelin 4.3.0, plain ecrecover at ECDSA.sol line 170, no ERC-1271 path) and passes it to _castVote (lines 313-328), which requires an Active proposal (line 320) and counts the voter's past votes from the voting token 0x8707...8723. castVote and castVoteWithReason (lines 271-286) count the caller's vote with no signature. Guards at block 26,438,999: a vote needs an Active proposal; propose needs 50 votes (proposalThreshold). queue (GovernorTimelockCompound.sol lines 143-166) calls the timelock's queueTransaction, which reverts 'Call must come from admin' for this governor: the timelock 0xb57a...d22c has admin 0xdbd3...0e0c, another governor named DopeDAO with the same timelock, and pendingAdmin zero. So a proposal here can be voted on but not queued or executed. Not closed for good: setPendingAdmin succeeds when the timelock calls it (a proposal executed by the current admin governor), and __acceptAdmin (line 219-221) lets this governor accept.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSA.recover only (Governor.sol 298-303).
- Ruled out: other signed paths in this contract: delegateBySig and permit belong to the voting token, not here; their selectors are absent from this code.
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, no fixed amount; a vote is counted in the same call that recovers it, so no other party holds and relies on it.
- Ruled out: path closed for good: the timelock can make this governor its pending admin again through a proposal of its current admin governor, and __acceptAdmin then works.
- Ruled out: the other DopeDAO governor 0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c is a row of its own and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
