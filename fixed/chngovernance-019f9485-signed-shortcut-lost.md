---
id: chngovernance-019f9485-signed-shortcut-lost
format: 2
title: XCN stakers whose accounts take real code lose the signed vote
status: confirmed
severity: INFORMATIONAL
justification: A staker loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  name: CHNGovernance
  code: verified
  code_url: https://etherscan.io/address/0x019f9485bc668e890cf3350406186d6d7b8bd2c8#code
  copies: 3
  family: a1080d0c22eb32df552b1066125becdb
  upgradeable: 'no'
  admin: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell XCN stakers that the signed vote stops once their account takes real code; a direct castVote keeps
  working.
evidence_level: source
checks:
- id: by-sig-body
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 175
  has: function castVoteBySig(uint proposalId, bool support, uint8 v, bytes32 r, bytes32 s) public
  says: castVoteBySig is the signed vote
  for:
  - evidence-1
  - what
- id: recover
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 179
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 180
  has: require(signatory != address(0)
  says: a failed recovery is refused
  for:
  - action
  - what
- id: votes-signer
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 181
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast as the recovered address
  for:
  - evidence-1
  - what
- id: cast-vote
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  lines:
  - 171
  - 172
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote votes as the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active-guard
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 185
  has: require(state(proposalId) == ProposalState.Active
  says: a ballot needs a proposal in its active window
  for:
  - what
- id: state-guard
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 150
  has: require(proposalCount >= proposalId && proposalId > 0
  says: state() refuses an id that does not exist
  for:
  - what
- id: power
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 56
  has: return chnTokenStaking.getPriorVotes(poolId, user, blockNumber);
  says: a voter's power is its staked votes at the block
  for:
  - evidence-2
  - what
- id: propose-body
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 60
  has: require(getVotingPower(msg.sender, sub256(block.number, 1)) >= proposalThreshold
  says: an account above the threshold can open a proposal
  for:
  - evidence-3
  - what
- id: only-timelock
  source: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  file: contracts/CHNGovernance.sol
  line: 36
  has: 'require(address(timelock) == msg.sender, "GovernorAlpha: Only Timelock");'
  says: only the timelock can change the threshold
  for:
  - what
- id: name
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: name()(string)
  is: Chain Governor
  says: the EIP-712 domain name is Chain Governor
  for:
  - notes
- id: count
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: proposalCount()(uint256)
  is: 0
  says: no proposal has ever been created
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: proposalThreshold()(uint256)
  is: '100000000000000000000000000'
  says: a proposal needs 100,000,000 staked XCN votes
  for:
  - evidence-3
  - what
- id: timelock
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: timelock()(address)
  is: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  says: the governance's timelock is 0x8e46ae47e6006cb00abd6943136044601dc94c58
  for:
  - admin
  - what
- id: timelock-admin
  call: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  fn: admin()(address)
  is: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  says: the timelock's admin is the guardian account
  for:
  - what
- id: guardian
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: guardian()(address)
  is: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  says: the governance's guardian is the same account
  for:
  - what
- id: guardian-code
  code: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  is: empty
  says: the guardian is an account with no code
  for:
  - what
- id: guardian-nonce
  nonce: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  min: 1
  says: the guardian key has sent transactions, so it is live
  for:
  - what
- id: no-proposal
  call: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1
  - true
  - 28
  - '0xb2478284d6e0c00f2107c644c118f725fb1053c135eff2784d61b7d7abc1fa77'
  - '0x1f22eb9ef3c67f5773c4ba76e4a0d8a3640ea688408377b0d4673d2810b83318'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a valid ballot for proposal 1 reverts because no proposal exists
  for:
  - what
- id: no-1271
  bytecode: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: stake-pool
  call: '0x23445c63feef8d85956dc0f19ade87606d0e19a9'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - '0xa2cd3d43c775978a96bdbf12d733d5a1ed94fb18'
  - '100'
  - '26381347'
  - '1429532724263'
  - '838851916191240733196609177'
  says: pool 0 stakes the XCN token and holds 838,851,916 XCN
  for:
  - what
- id: symbol
  call: '0xa2cd3d43c775978a96bdbf12d733d5a1ed94fb18'
  fn: symbol()(string)
  is: XCN
  says: the staked token's symbol is XCN
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xa2cd3d43c775978a96bdbf12d733d5a1ed94fb18'
  fn: decimals()(uint8)
  is: 18
  says: the staked token has 18 decimals
  for:
  - evidence-3
- id: queue-guard
  source: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  file: CHNTimelock.sol
  line: 253
  has: 'require(msg.sender == admin, "Timelock::queueTransaction: Call must come from admin.");'
  says: only the timelock's admin can queue a transaction
  for:
  - what
- id: exec-guard
  source: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  file: CHNTimelock.sol
  line: 298
  has: 'require(msg.sender == admin, "Timelock::executeTransaction: Call must come from admin.");'
  says: only the timelock's admin can execute one
  for:
  - what
- id: exec-calls
  source: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  file: CHNTimelock.sol
  line: 316
  has: target.call.value(value)(callData)
  says: an executed transaction calls the target with the signature and data
  for:
  - what
- id: queue
  call: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  - 0
  - changeProposalThreshold(uint256)
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1795142400
  from: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  is: '0x2d2aa7b81ddb1f2413ab9ca114d5466156caadfa4161af1408d18c8217baeff5'
  says: the guardian can queue a threshold change on the governance
  for:
  - what
- id: exec
  call: '0x8e46ae47e6006cb00abd6943136044601dc94c58'
  fn: executeTransaction(address,uint256,string,bytes,uint256)(bytes)
  args:
  - '0x019f9485bc668e890cf3350406186d6d7b8bd2c8'
  - 0
  - changeProposalThreshold(uint256)
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1794969479
  from: '0xfde1cb0c3522451705d9c64a74994801fe8af4cd'
  override:
    '0x8e46ae47e6006cb00abd6943136044601dc94c58':
      stateDiff:
        '0xc3e1cfab996ba346f5a61a8e3209458b08450c582089c3574c2f5ae3449cfc6b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with that transaction queued, the timelock executes the governance's threshold change
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-019f9485, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CHNGovernance''s castVoteBySig makes the recovered address the voter, while castVote does the
    same ballot for msg.sender with no signature, and no ERC-1271 path exists: a staker loses only the signed shortcut,
    and only by moving its own account to real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). Dormant
    at the block: proposalCount is 0, and the reopening route is the guardian, the timelock''s admin, queueing changeProposalThreshold.
    Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig makes the recovered address the voter while castVote (171-172) does the same for msg.sender; no 1271; dormant (proposalCount 0) with the guardian able to reopen"
  claims: "f40a4bca5a9ac23868cd75522edbd8511fe3538489098059bf596e678031bc1e"
related: []
---

## What happens

XCN stakers vote with an ECDSA signature or by calling castVote directly. A staker whose account takes real code loses the signed vote; a direct call still works, and an EIP-7702 delegation keeps working. No proposal has ever been created, so the signed vote is dormant; a new proposal opens it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x019f9485bc668e890cf3350406186d6d7b8bd2c8#code) recovers the signer with ECDSA and votes as that address; it never asks the signer's account.
- [castVote](https://etherscan.io/address/0x019f9485bc668e890cf3350406186d6d7b8bd2c8#code) votes as the caller, with no signature.
- [propose](https://etherscan.io/address/0x019f9485bc668e890cf3350406186d6d7b8bd2c8#code) needs 100,000,000 staked XCN votes; no proposal has been created at the block.

## Reviewer notes

### Mechanism

castVoteBySig (CHNGovernance.sol, lines 175-182) builds an EIP-712 ballot for the name Chain Governor, chain id 1 and this address, recovers the signer with ecrecover (line 179), refuses a zero address (line 180) and casts the vote as that signer (line 181). _castVote (lines 184-202) requires the proposal to be Active (line 185), refuses a second ballot from the same signer (line 188), reads the signer's staked votes at the proposal's start block through the staking contract (lines 56 and 189) and writes the receipt. castVote (lines 171-173) does the same for msg.sender. proposalCount is 0 at the block, so state() reverts for every id (line 150) and no ballot can be cast today. propose (line 60) opens a proposal for any account holding the threshold, 100,000,000 staked XCN, and staking pool 0 holds 838,851,916 XCN staked. The timelock's admin is the guardian account, not this contract; it can queue and execute changeProposalThreshold(0) (onlyTimelock, line 36), after which propose accepts any account. The signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for voters with real code: neither isValidSignature selector is in the runtime code, and castVoteBySig has no such branch.
- Ruled out: another signed function left out: the source recovers a signature only in castVoteBySig.
- Ruled out: a proposal that exists: proposalCount is 0 at the block, and a valid ballot for proposal 1 reverts in state() with 'invalid proposal id'.
- Ruled out: a fixed gas amount on the recovery: the call is a plain ecrecover with all gas, so nothing caps the new price.
- Ruled out: a replay: the dossier's family lists none, and no recovery was traced at this address.
- Ruled out: an implementation behind proxies: the EIP-1967 implementation slot is empty, so this address runs its own code.
- Ruled out: the recovered address is not an argument of the call and is not the caller: it becomes the voter itself, and castVote beside it does the same act directly, so this is the voter's own signature with a direct alternative (PQ-19), not a user named in the call (PQ-16 or PQ-21).
- Ruled out: not PQ-15: the signature is checked in the same call that casts the vote; no other party holds it.
- Ruled out: the study counts three addresses with this code and the dossier names none of the others; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
