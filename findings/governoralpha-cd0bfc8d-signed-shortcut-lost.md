---
id: governoralpha-cd0bfc8d-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its own account to real code loses the signed vote; voting by a direct call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to vote with castVote from their own account once it runs real code; signed votes stop counting.
evidence_level: source
checks:
- id: sig
  source: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  file: GovernorAlpha.sol
  line: 1312
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover and asks no ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: to-signer
  source: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  file: GovernorAlpha.sol
  line: 1314
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  file: GovernorAlpha.sol
  line: 1305
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the same vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  file: GovernorAlpha.sol
  line: 1318
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: a vote counts only while its proposal is active
  for:
  - evidence-2
- id: count
  call: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  fn: proposalCount()(uint256)
  is: 0
  says: no proposal has been made
  for:
  - evidence-2
  - what
- id: no-id
  call: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  fn: castVote(uint256,bool)()
  args:
  - 1
  - true
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a vote on the first proposal id reverts because none exists
  for:
  - evidence-2
  - what
- id: tl
  call: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  fn: timelock()(address)
  is: '0xe41b020bf5ec5efdf405940076e452868b69c26c'
  says: the timelock this governor queues into
  for:
  - notes
- id: tl-admin
  call: '0xe41b020bf5ec5efdf405940076e452868b69c26c'
  fn: admin()(address)
  is: '0xb818368f5f67178b32ce9eeab6939080d14a44fa'
  says: the timelock's admin is another address, not this governor
  for:
  - what
- id: tl-pending
  call: '0xe41b020bf5ec5efdf405940076e452868b69c26c'
  fn: pendingAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no handover of the timelock to this governor is pending
  for:
  - notes
- id: tl-queue
  call: '0xe41b020bf5ec5efdf405940076e452868b69c26c'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0xe41b020bf5ec5efdf405940076e452868b69c26c'
  - 0
  - setDelay(uint256)
  - 0x
  - 9999999999
  from: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the timelock refuses to queue a call from this governor
  for:
  - what
- id: admin-code
  code: '0xb818368f5f67178b32ce9eeab6939080d14a44fa'
  is: empty
  says: the timelock admin has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0xb818368f5f67178b32ce9eeab6939080d14a44fa'
  is: 1
  says: the timelock admin has sent a transaction
  for:
  - notes
- id: guardian
  call: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  fn: guardian()(address)
  is: '0x3997b74102ef6a05be0bf610d8bd0cf3eb5264fb'
  says: the guardian, who can accept the timelock for this governor
  for:
  - notes
- id: propose
  source: '0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900'
  file: GovernorAlpha.sol
  line: 1193
  has: 'require(clbr.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold(), "GovernorAlpha::propose:
    proposer votes below proposal threshold");'
  says: anyone above the vote threshold can propose
  for:
  - notes
- id: guardian-nonce
  nonce: '0x3997b74102ef6a05be0bf610d8bd0cf3eb5264fb'
  is: 0
  says: the guardian has never sent a transaction, so it is presumed live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cd0bfc8d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "671f8823d63fd7b82d448b75aaea1d286ba09fede04ec361da1fbf2655ad8b7c"
related: []
---

## What happens

This governor counts an ECDSA-signed vote as the vote of the recovered address, beside a direct vote. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working. It has never had a proposal, and its timelock is run by another admin.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900#code) recovers the signer with ECDSA and casts the vote as that address; castVote does the same for the caller.
- [No proposal](https://etherscan.io/address/0xcd0bfc8de9cf8ea8e933bf988da7bd45ddfdf900#readContract) has been made, so a vote now reverts; votes count only in an active proposal.

## Reviewer notes

### Mechanism

castVoteBySig (lines 1308-1315) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover (1312), requires a non-zero address and calls _castVote for it (1314). castVote (1304-1306) calls _castVote for msg.sender. _castVote requires state Active (1318); state requires 0 < proposalId <= proposalCount (1283). proposalCount is 0 at the block, so a vote on proposal 1 reverts with an invalid id. Anyone whose prior votes exceed 1% of the token's supply can propose (1193), so voting can open again; no check shows who holds that much. The timelock 0xe41b020bf5ec5efdf405940076e452868b69c26c has admin 0xb818368f5f67178b32ce9eeab6939080d14a44fa (no code, nonce 1) and no pending admin; queueTransaction from this governor reverts, so a passed proposal cannot be queued unless that admin hands the timelock over and the guardian 0x3997b74102ef6a05be0bf610d8bd0cf3eb5264fb (nonce 0, presumed live) accepts it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: castVoteBySig has no isValidSignature call; ecrecover at line 1312 is the only check.
- Ruled out: A rated issue: the recovery forwards all gas (Solidity ecrecover), and a signed vote is checked in the call that counts it; nobody else relies on a held signature.
- Ruled out: A path closed for good: a holder of more than 1% of the supply in prior votes can propose (line 1193), and the timelock admin is an account without code that has sent a transaction.
- Ruled out: The token's own delegateBySig (line 908) is in the same verified file but runs at the token's address 0x47a60748de6dbd8dce3991adc5751ce0f32279dc, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
