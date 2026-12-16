---
id: governoralpha-2256b25c-signed-shortcut-lost
format: 2
title: Idle voters whose accounts take real code lose signed voting
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed ballot, and only by moving its account to real code; direct voting
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x2256b25cfc8e35c3135664fd03e77595042fe31b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell IDLE voters whose accounts take real code to vote with castVote from the account itself.
evidence_level: source
checks:
- id: name
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: name()(string)
  is: Idle Governor Alpha
  says: the contract's own name says it is Idle's governor
  for:
  - what
- id: idle-token
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: idle()(address)
  is: '0x875773784Af8135eA0ef43b5a374AaD105c5D39e'
  says: the governor counts votes on the token at 0x8757...d39e
  for:
  - what
- id: idle-symbol
  call: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: symbol()(string)
  is: IDLE
  says: that token's symbol is IDLE
  for:
  - what
- id: bysig-whole
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  lines:
  - 262
  - 269
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole castVoteBySig body recovers the signer with ecrecover and has no isValidSignature call
  for:
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 266
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-require
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 267
  has: 'require(signatory != address(0), "GovernorAlpha::castVoteBySig: invalid signature");'
  says: a recovery that returns nothing fails this check and the signed vote reverts
  for:
  - evidence-1
  - what
- id: bysig-act
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 268
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast for the recovered signer
  for:
  - evidence-1
- id: direct-vote
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  lines:
  - 258
  - 260
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the caller's own vote without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count-votes
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 276
  has: uint256 votes = idle.getPriorVotes(voter, proposal.startBlock);
  says: a vote counts the voter's delegated IDLE votes at the proposal's start block
  for:
  - what
- id: active
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 272
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: a vote counts only while the proposal is Active
  for:
  - notes
- id: once
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 275
  has: 'require(receipt.hasVoted == false, "GovernorAlpha::_castVote: voter already voted");'
  says: a voter can vote only once per proposal
  for:
  - notes
- id: no-1271
  bytecode: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-bysig
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the runtime code has castVoteBySig
  for:
  - notes
- id: sel-vote
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: castVote(uint256,bool)
  says: the runtime code has castVote
  for:
  - evidence-2
- id: sel-propose
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: propose(address[],uint256[],string[],bytes[],string)
  says: the runtime code has propose
  for:
  - notes
- id: no-permit
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no permit function
  for:
  - notes
- id: no-dbs
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no delegateBySig function
  for:
  - notes
- id: no-proxy
  storage: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: proposal-count
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: proposalCount()(uint256)
  is: 18
  says: 18 proposals have been created in total
  for:
  - evidence-3
  - what
- id: latest-state
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: state(uint256)(uint8)
  args:
  - 18
  is: 7
  says: proposal 18 is in state 7, Executed
  for:
  - evidence-3
  - what
- id: state-enum
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  lines:
  - 102
  - 111
  has: Executed
  says: the ProposalState enum lists Executed as its eighth value, state 7
  for:
  - evidence-3
  - what
- id: latest-proposal
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 18
  is:
  - 18
  - '0xe8eA8bAE250028a8709A3841E0Ae1a44820d677b'
  - 1642846840
  - 14024043
  - 14041323
  - 801825608906412701739104
  - 0
  - false
  - true
  says: proposal 18 has eta 1642846840, started at block 14024043, ended at 14041323, and is marked executed
  for:
  - what
- id: guardian-zero
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the guardian role is unset
  for:
  - evidence-3
- id: threshold
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: proposalThreshold()(uint256)
  is: 130000000000000000000000
  says: the proposal threshold is 1% of the IDLE supply
  for:
  - what
- id: supply
  call: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: totalSupply()(uint256)
  is: 13000000000000000000000000
  says: the IDLE token has 13,000,000 IDLE in supply at the block
  for:
  - what
- id: propose-open
  source: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  file: /home/bugman/Projects/idle-governance/contracts/GovernorAlpha.sol
  line: 147
  has: idle.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: any account with more prior votes than the threshold can propose
  for:
  - what
- id: holder-votes
  call: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: getPriorVotes(address,uint256)(uint256)
  args:
  - '0xe8eA8bAE250028a8709A3841E0Ae1a44820d677b'
  - 26438998
  is: 766830539995919634158053
  says: the account that proposed proposal 18 has more delegated votes than the proposal threshold
  for:
  - notes
- id: propose-sim
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: propose(address[],uint256[],string[],bytes[],string)(uint256)
  args:
  - - '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  - - 0
  - - ''
  - - 0x
  - test
  from: '0xe8eA8bAE250028a8709A3841E0Ae1a44820d677b'
  is: 19
  says: a proposal can be created at the block by the account that proposed proposal 18
  for:
  - what
- id: timelock
  call: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  fn: timelock()(address)
  is: '0xD6dABBc2b275114a2366555d6C481EF08FDC2556'
  says: the governor queues into the timelock at 0xD6dA...2556
  for:
  - notes
- id: timelock-admin
  call: '0xd6dabbc2b275114a2366555d6c481ef08fdc2556'
  fn: admin()(address)
  is: '0xFb3bD022D5DAcF95eE28a6B07825D4Ff9C5b3814'
  says: the timelock's admin is another address, not the governor
  for:
  - notes
- id: timelock-queue-reverts
  call: '0xd6dabbc2b275114a2366555d6c481ef08fdc2556'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  - 0
  - ''
  - 0x
  - 2000000000
  from: '0x2256b25cfc8e35c3135664fd03e77595042fe31b'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the governor cannot queue a transaction in its timelock at the block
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
- who: r-2256b25c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Idle GovernorAlpha at 0x2256b25cfc8e35c3135664fd03e77595042fe31b: castVoteBySig recovers the
    voter with ecrecover and requires a non-zero result (GovernorAlpha.sol lines 262-269), then casts that address''s
    vote; no ERC-1271 path exists. Direct castVote casts the same ballot from the caller (lines 258-260), so a voter
    whose account takes real code loses only the signed ballot; an EIP-7702 delegation keeps working. LOW -> INFORMATIONAL
    PQ-19, liveness. The governor has 18 proposals (proposal 18 executed), guardian is unset, proposalThreshold
    is 130,000 IDLE, proposing remains open above the threshold, and the contract holds no ETH or IDLE. Not a proxy
    and not upgradeable. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: castVoteBySig recovers with ecrecover and casts the signer's vote, castVote casts the caller's vote directly, no ERC-1271 path exists, and the governor's dormant state and open proposing threshold match the node."
  claims: "bed3cee4c60f849df5950962ea3c307b98c8b4618de224cf8a7fe59fd649dcb3"
related: []
---

## What happens

IDLE holders vote on this Idle governor by signed ballot or direct call. A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation keeps working. Voting is dormant: the latest of 18 proposals is executed, and proposing stays open above the proposal threshold.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2256b25cfc8e35c3135664fd03e77595042fe31b#code) recovers the voter with ecrecover and casts that address's vote; the code never asks the voter's account.
- [castVote](https://etherscan.io/address/0x2256b25cfc8e35c3135664fd03e77595042fe31b#code) casts the caller's own vote without a signature.
- The [governor](https://etherscan.io/address/0x2256b25cfc8e35c3135664fd03e77595042fe31b#code) has 18 proposals; the latest is executed and its guardian is unset.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorAlpha.sol lines 262-269) rebuilds an EIP-712 ballot digest from this chain's id and this address, recovers the signatory with ecrecover (line 266), requires it to be non-zero (line 267) and calls _castVote for that signatory (line 268). castVote (lines 258-260) calls _castVote for msg.sender. _castVote (lines 271-289) requires the proposal to be Active (line 272), refuses a second vote by the same voter (line 275), counts the voter's delegated IDLE votes through idle.getPriorVotes(voter, proposal.startBlock) (line 276) and records the receipt. Under EIP-8151 ecrecover returns nothing for an account with real code, so line 267 fails for such a voter; an EIP-7702 delegation still recovers, and the direct call needs no signature. At the block: 18 proposals exist; proposal 18 (eta 1642846840, 22 January 2022; blocks 14024043-14041323) is executed; the guardian is unset; the timelock's admin is 0xFb3b...3814, not the governor (queueTransaction from the governor reverts with 'Call must come from admin'); propose (line 147) remains open to any account above the 130,000 IDLE threshold, and a simulated propose from 0xe8eA...677b returns proposal 19.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ecrecover only (lines 266-268), the code never calls the signer's account, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function in this code: ecrecover appears once in GovernorAlpha.sol (line 266); the permit and delegateBySig selectors are absent from this runtime code (they belong to the IDLE token at 0x8757...d39e).
- Ruled out: a fixed gas amount: line 266 is Solidity's built-in ecrecover, which forwards all remaining gas; no gas limit is set.
- Ruled out: a signature another party holds and the contract checks later: the ballot is recovered and counted in the same call, and the voter can cast the same vote directly, so this is a notice, not a rated finding.
- Ruled out: a closed path: the latest of 18 proposals is executed and the guardian is unset, but propose (line 147) is permissionless above the threshold and a simulated propose at the block returns proposal 19.
- Ruled out: a proxy or an unused implementation: the tool read no proxy, upgradeable no and copies 1; the address holds the governor's own state (proposalCount 18).
- Ruled out: a wrong-code template match: name() returns 'Idle Governor Alpha', the castVoteBySig, castVote and propose selectors are in the runtime code, and the state matches GovernorAlpha's fields.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
