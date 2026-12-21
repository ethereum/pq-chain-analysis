---
id: governoralpha2-29e2a3af-signed-shortcut-lost
format: 2
title: Strike voters whose accounts take real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote stops for a voter whose account takes real code; calling castVote directly still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  name: GovernorAlpha2
  project: strike
  code: verified
  code_url: https://etherscan.io/address/0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell STRK voters that a signature vote stops once their account takes real code; castVote from their own
  account keeps working.
evidence_level: source
checks:
- id: gname
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 6
  has: string public constant name = "Strike Governor Alpha2";
  says: the governor's own name is Strike Governor Alpha2
  for:
  - project
  - what
- id: bysig
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 257
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 258
  has: 'require(signatory != address(0), "GovernorAlpha::castVoteBySig: invalid signature");'
  says: a recovery that returns no address is rejected
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cast
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 259
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address is passed to _castVote as the voter
  for:
  - evidence-1
  - what
- id: direct
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  lines:
  - 249
  - 251
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 267
  has: uint96 votes = strk.getPriorVotes(voter, proposal.startBlock);
  says: the vote counts the recovered voter's STRK votes at the proposal's start block
  for:
  - what
- id: no1271
  selector: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: proposalCount()(uint256)
  is: 3680
  says: 3,680 proposals have been created
  for:
  - evidence-2
  - what
- id: last
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: state(uint256)(uint8)
  args:
  - 3680
  is: 7
  says: the latest proposal is Executed (state 7)
  for:
  - evidence-2
  - what
- id: p3680
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 3680
  is:
  - 3680
  - '0xc3c4c0aaF09eCe96Af97688198D46Ab5E360Ff94'
  - 1752627647
  - 22896648
  - 22913928
  - 131000000000000000000000
  - 0
  - false
  - true
  says: proposal 3,680 ended at block 22,913,928 and was executed
  for:
  - evidence-2
  - what
- id: enum
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  lines:
  - 92
  - 101
  has: Pending, Active, Canceled, Defeated, Succeeded, Queued, Expired, Executed
  says: the proposal state enum orders Executed at index 7
  for:
  - evidence-2
  - what
- id: period
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 21
  has: function votingPeriod() public pure returns (uint) { return 17280; }
  says: voting lasts a constant 17,280 blocks
  for:
  - evidence-2
  - what
- id: active
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  lines:
  - 232
  - 235
  has: else if (block.number <= proposal.endBlock) { return ProposalState.Active;
  says: state() returns Active only while the block is within a proposal's voting period
  for:
  - evidence-2
  - what
- id: propose
  source: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  file: GovernorAlpha2.sol
  line: 138
  has: 'require(strk.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold(), "GovernorAlpha::propose:
    proposer votes below proposal threshold");'
  says: any account with more than the proposal threshold in prior votes can open a proposal
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: proposalThreshold()(uint256)
  is: 65188000000000000000000
  says: proposing needs more than 65,188 STRK of prior votes
  for:
  - evidence-3
  - what
- id: strk
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: strk()(address)
  is: '0x74232704659ef37c08995e386A2E26cc27a8d7B1'
  says: voting power comes from the token at 0x7423...d7B1
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x74232704659ef37c08995e386a2e26cc27a8d7b1'
  fn: symbol()(string)
  is: STRK
  says: the voting token's symbol is STRK
  for:
  - action
  - evidence-3
  - what
- id: decimals
  call: '0x74232704659ef37c08995e386a2e26cc27a8d7b1'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals, so the threshold is 65,188 STRK
  for:
  - evidence-3
- id: noproxy
  storage: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: timelock
  call: '0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8'
  fn: timelock()(address)
  is: '0xe789af79D295B0e4fA1C1E8a1B6Fe186c1ae2326'
  says: the governor's timelock is 0xe789...2326
  for:
  - notes
- id: tladmin
  call: '0xe789af79d295b0e4fa1c1e8a1b6fe186c1ae2326'
  fn: admin()(address)
  is: '0xc3c4c0aaF09eCe96Af97688198D46Ab5E360Ff94'
  says: the timelock's admin at the block is 0xc3c4...Ff94, not this governor
  for:
  - notes
- id: tlcode
  code: '0xc3c4c0aaf09ece96af97688198d46ab5e360ff94'
  is: empty
  says: the timelock's admin account has no code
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
- who: r-29e2a3af, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GovernorAlpha2 (Strike Governor Alpha2) at 0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8: castVoteBySig
    recovers the voter with ecrecover (line 257), rejects a zero result (line 258) and casts that signer''s vote
    (line 259); castVote casts the caller''s own vote directly (lines 249-251). No ERC-1271 selector exists and
    the recovery has no fixed gas cap. A voter whose account takes real code loses the signed ballot, while an EIP-7702
    delegation keeps working and direct castVote still works. LOW -> INFORMATIONAL PQ-19, liveness. proposalCount
    is 3,680 and proposal 3,680 is Executed (endBlock 22,913,928), so no vote is open; propose remains open above
    the 65,188 STRK threshold, and a live EOA holding 1,002,273 STRK can delegate and propose. The governor is not
    a proxy and holds 0 ETH and 0 priced tokens. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: castVoteBySig recovers with ecrecover and rejects zero, castVote counts the caller, no ERC-1271 selector exists, and proposal state/threshold facts match the node."
  claims: "2b6d85188c8417e61ab2f3a8fe80fbba30b7bbd4f06c2d09023d59edb4b5576c"
related: []
---

## What happens

Strike's governor counts a vote from the voter's own call or from an ECDSA signature. A voter whose account takes real code loses the signed vote but keeps castVote; an EIP-7702 delegation keeps both. The last proposal is executed and no vote is open at the block; a new proposal can reopen voting.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8#code) recovers the voter with ecrecover and rejects a zero address; castVote counts the caller, and the code has no ERC-1271 function.
- The [contract](https://etherscan.io/address/0x29e2a3af8ec2d537cbd484c6ec430abe1c7fe2d8) has 3,680 proposals; the last is executed and no vote is open at the block.
- The [Strike Token](https://etherscan.io/address/0x74232704659ef37c08995e386A2E26cc27a8d7B1) gives voting power; proposing needs more than 65,188 STRK of prior votes.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorAlpha2.sol lines 253-260) builds the EIP-712 ballot digest, recovers the voter with ecrecover (line 257), rejects a zero address (line 258) and calls _castVote for the recovered address (line 259). castVote (lines 249-251) calls the same _castVote for msg.sender. _castVote (lines 262-280) requires an Active proposal (line 263) and counts the voter's STRK prior votes at the proposal's start block (line 267). Under EIP-8151 an account with real code recovers no address, so its castVoteBySig reverts at line 258; an EIP-7702 delegation still recovers. At block 26,438,999 proposalCount is 3,680 and proposal 3,680 is Executed (state 7; enum lines 92-101) with endBlock 22,913,928; votingPeriod is a constant 17,280 blocks (line 21), so no proposal is open. propose is open to any account with more than 65,188 STRK in prior votes (line 138; proposalThreshold 65188e18, symbol STRK, 18 decimals), so a new proposal can reopen voting. The code has no ERC-1271 function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for voters with code: castVoteBySig calls ecrecover directly (line 257) and the isValidSignature selector is absent.
- Ruled out: A fixed or capped gas amount: ecrecover is a Solidity builtin that forwards all gas; the dossier lists no replay of this address failing under EIP-8151.
- Ruled out: A rated signature-rechecked issue: the signature is checked and the vote counted in the same call; no other party holds the ballot.
- Ruled out: A key shared with other acts: castVoteBySig compares the recovered address with nothing stored; the signer is the voter.
- Ruled out: A direct path for the same act: castVote (lines 249-251) counts msg.sender, so this is the signed-shortcut pattern, not a stored or fixed signer.
- Ruled out: A path closed for good: propose is open to any account above the proposal threshold (line 138), so a new proposal can reopen voting; the latest proposal is executed and no vote is open at the block.
- Ruled out: An unused implementation or proxy: no proxy and upgradeable no (EIP-1967 implementation slot zero), and the address holds the governor's own state (proposalCount 3,680).
- Ruled out: A timelock gate on voting: the timelock 0xe789...2326 has admin 0xc3c4...Ff94 (an account with no code) at the block, but propose and the vote functions do not call the timelock.
- Ruled out: The old LOW rating: a voter loses only the signed path by moving its own account to real code, and castVote stays open, so this is a migration notice rated INFORMATIONAL.
- Ruled out: No other function recovers a signature: castVoteBySig is the only ecrecover in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
