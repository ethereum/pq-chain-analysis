---
id: elitegovernoralpha-1e3776a7-signed-shortcut-lost
format: 2
title: 'Eliteswap governor: voters whose accounts take real code lose the signed vote'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code still votes by calling castVote itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  name: EliteGovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ELT holders that once their accounts take real code they must vote here by calling castVote themselves.
evidence_level: source
checks:
- id: deployed
  code: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  is: contract
  bytes: 14567
  says: the address holds 14,567 bytes of contract code
  for:
  - notes
- id: impl-slot
  storage: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: name
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: name()(string)
  is: Eliteswap Governor Alpha
  says: the governor names itself Eliteswap Governor Alpha
  for:
  - action
  - what
- id: proposal-count
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: proposalCount()(uint256)
  is: '0'
  says: no proposal has been created at the block
  for:
  - evidence-2
  - what
- id: elt
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: elt()(address)
  is: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  says: the governor's voting token is 0x380291a9a8593b39f123cf39cc1cc47463330b1f
  for:
  - evidence-2
  - evidence-3
  - what
- id: elt-name
  call: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  fn: name()(string)
  is: Elite Swap
  says: the voting token names itself Elite Swap
  for:
  - evidence-3
- id: elt-symbol
  call: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  fn: symbol()(string)
  is: ELT
  says: the voting token's symbol is ELT
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: elt-decimals
  call: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  fn: decimals()(uint8)
  is: 18
  says: the voting token has 18 decimals
  for:
  - notes
- id: elt-supply
  call: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  fn: totalSupply()(uint256)
  is: '9999999999000000000000000000'
  says: the token's total supply is about 10 billion ELT
  for:
  - notes
- id: prior-votes
  call: '0x380291a9a8593b39f123cf39cc1cc47463330b1f'
  fn: getPriorVotes(address,uint256)(uint96)
  args:
  - '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  - '26438998'
  is: '0'
  says: the token answers getPriorVotes at the block
  for:
  - evidence-3
- id: direct
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  lines:
  - 244
  - 246
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  lines:
  - 248
  - 255
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: reject-zero
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  line: 253
  has: require(signatory != address(0)
  says: a zero recovery is rejected
  for:
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  line: 262
  has: uint96 votes = elt.getPriorVotes(voter, proposal.startBlock);
  says: the vote weight is the voter's prior ELT votes
  for:
  - evidence-3
  - what
- id: active
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  line: 258
  has: require(state(proposalId) == ProposalState.Active
  says: a vote counts only while the proposal is active
  for:
  - what
- id: propose
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  lines:
  - 132
  - 133
  has: require(elt.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: proposing needs prior votes above the proposal threshold
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: proposalThreshold()(uint256)
  is: '100000000000000000000000000'
  says: the proposal threshold is 100,000,000 ELT
  for:
  - evidence-2
  - what
- id: sel-bysig
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the deployed governor exposes castVoteBySig
  for:
  - evidence-1
  - what
- id: sel-vote
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: castVote(uint256,bool)
  says: the deployed governor exposes castVote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed governor has no ERC-1271 check
  for:
  - what
- id: no1271-legacy
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed governor has no legacy ERC-1271 check
  for:
  - what
- id: no-permit
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor has no permit selector
  for:
  - notes
- id: no-delegate
  selector: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor has no delegateBySig selector
  for:
  - notes
- id: timelock
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: timelock()(address)
  is: '0x3ce6feac2dc11a8799dc2a4b9434c5943e1c69ee'
  says: the governor's timelock is 0x3ce6feac2dc11a8799dc2a4b9434c5943e1c69ee
  for:
  - notes
- id: timelock-admin
  call: '0x3ce6feac2dc11a8799dc2a4b9434c5943e1c69ee'
  fn: admin()(address)
  is: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  says: the timelock's admin at the block is this governor
  for:
  - notes
- id: tl-queue
  source: '0x3ce6feac2dc11a8799dc2a4b9434c5943e1c69ee'
  file: EliteTimelock.sol
  line: 244
  has: require(msg.sender == admin
  says: only the timelock's admin can queue a transaction
  for:
  - notes
- id: tl-exec
  source: '0x3ce6feac2dc11a8799dc2a4b9434c5943e1c69ee'
  file: EliteTimelock.sol
  line: 264
  has: require(msg.sender == admin
  says: only the timelock's admin can execute a transaction
  for:
  - notes
- id: gov-queue
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  line: 185
  has: timelock.queueTransaction(target, value, signature, data, eta);
  says: queue hands each proposal action to the timelock
  for:
  - notes
- id: gov-exec
  source: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  file: EliteGovernorAlpha.sol
  line: 193
  has: timelock.executeTransaction.value(proposal.values[i])
  says: execute runs each proposal action through the timelock
  for:
  - notes
- id: state-reverts
  call: '0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc'
  fn: state(uint256)(uint8)
  args:
  - '1'
  reverts_with: 'EliteGovernorAlpha::state: invalid proposal id'
  says: state of proposal 1 reverts because no proposal exists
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
- who: r-1e3776a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EliteGovernorAlpha at 0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc: castVoteBySig recovers the
    voter with ecrecover and rejects a zero result; castVote casts directly. LOW -> INFORMATIONAL PQ-19, liveness:
    a voter whose account takes real code loses only the signed vote. proposalCount is 0 at block 26,438,999; propose
    is public above the 100,000,000 ELT threshold and the timelock admin is this governor. The refuter agreed with
    no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EliteGovernorAlpha castVoteBySig recovers the voter with ecrecover and rejects zero, while castVote counts the caller directly; no proposal is open at the block; the PQ-19 notice holds."
  claims: "3d25bb8afd089f7274841559705f279dbfc9381178d5c6c63e356355247e29a5"
related: []
---

## What happens

Eliteswap Governor Alpha counts a vote from a direct call or an ECDSA signature. A voter whose account takes real code loses only the signed vote; an EIP-7702 delegation keeps both. No proposal exists at this block, so no vote is open; over 100,000,000 ELT in prior votes lets an account open one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc#code) recovers the voter with ecrecover and rejects a zero result; castVote counts the caller.
- [The governor](https://etherscan.io/address/0x1e3776a7bb9228e997806fa6faf455b0bd4d77cc#readContract) has no proposals at the block; propose needs prior votes above the 100,000,000 ELT threshold.
- [Elite Swap](https://etherscan.io/address/0x380291a9a8593b39f123cf39cc1cc47463330b1f#code) is the ELT voting token the governor reads prior votes from.

## Reviewer notes

### Mechanism

castVote (EliteGovernorAlpha.sol lines 244-246) passes msg.sender to _castVote. castVoteBySig (lines 248-255) builds the EIP-712 ballot digest, recovers signatory with ecrecover (line 252), rejects address(0) (line 253) and passes signatory to the same _castVote, which requires the proposal to be Active (line 258) and counts elt.getPriorVotes(voter, proposal.startBlock) (line 262). Under EIP-8151 ecrecover returns nothing for an account with real code, so signatory is zero and castVoteBySig reverts; an EIP-7702 delegation still recovers, and there is no ERC-1271 branch. At block 26,438,999 proposalCount() is 0, so no proposal exists and no vote is open; propose (lines 132-133) needs elt.getPriorVotes(msg.sender, block.number - 1) above proposalThreshold() = 100,000,000 ELT, and the ELT token has about 10 billion in supply and answers getPriorVotes, so an account with enough prior votes can open a proposal. The timelock's admin() is this governor, and its queueTransaction and executeTransaction accept only the admin (EliteTimelock.sol lines 244 and 264); queue (line 185) and execute (line 193) call them, so a passed proposal can be queued and executed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: the source has no isValidSignature, and both ERC-1271 selectors are absent from the deployed code.
- Ruled out: another signed function in this governor: castVoteBySig is the only ecrecover call in the source; the permit and delegateBySig selectors are absent from the deployed code.
- Ruled out: the path closed for good: no proposal exists at the block, but propose is public and needs prior votes above the 100,000,000 ELT threshold; the ELT token has about 10 billion ELT in supply and answers getPriorVotes, and the timelock's admin is this governor, so a passed proposal can be queued and executed.
- Ruled out: a direct-path failure: castVote passes msg.sender to the same _castVote, so a voter with real code keeps voting by direct call.
- Ruled out: a rated issue: the source calls the ecrecover builtin, which forwards all gas, so no fixed-gas failure; the dossier lists no replay of this code under EIP-8151.
- Ruled out: an unused implementation: this is a standalone 14,567-byte contract, not a proxy (the EIP-1967 implementation slot is empty); name, proposalCount, elt and timelock answer at the block.
- Ruled out: whether a vote is open at the block: proposalCount is 0, so none; the card does not claim any vote is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
