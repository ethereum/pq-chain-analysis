---
id: henlodao-01045aca-signed-shortcut-lost
format: 2
title: Henlo DAO voters lose signed voting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed voting stops only for a voter that moves its account to real code; direct voting stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  name: HenloDao
  code: verified
  code_url: https://etherscan.io/address/0x01045aca5400c3f0e7e7f570de22a7662f867982#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself after moving it to real code; signed ballots stop counting for
  it.
evidence_level: source
checks:
- id: name
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 6
  has: string public constant name = "Henlo DAO";
  says: the contract names itself Henlo DAO in code
  for:
  - what
- id: sig-fn
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 266
  has: function castVoteBySig(uint proposalId, bool support, uint8 v, bytes32 r, bytes32 s) public {
  says: castVoteBySig is public, so anyone can submit a signed ballot
  for:
  - what
- id: sig-recover
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 270
  has: address signatory = ecrecover(digest, v, r, s);
  says: the ballot's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 271
  has: 'require(signatory != address(0), "Henlo DAO::castVoteBySig: invalid signature");'
  says: a recovery that returns zero reverts the signed vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-voter
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 272
  has: return _castVote(signatory, proposalId, support);
  says: the recovered signer is the voter
  for:
  - what
- id: direct
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 263
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the same vote for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 276
  has: 'require(state(proposalId) == ProposalState.Active, "Henlo DAO::_castVote: voting is closed");'
  says: a vote needs an Active proposal
  for:
  - what
- id: weight
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 280
  has: uint96 votes = henlo.getPriorVotes(voter, proposal.startBlock);
  says: a vote weighs the voter's token votes
  for:
  - what
- id: propose
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 144
  has: require(henlo.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: any account above the proposal threshold can open a proposal
  for:
  - what
- id: threshold
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 12
  has: function proposalThreshold() public pure returns (uint) { return 210_000_000_000e9; }
  says: the proposal threshold is a constant 210,000,000,000e9 token units
  for:
  - what
- id: no-1271
  bytecode: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  has: 1626ba7e
  absent: true
  says: the code does not contain the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: count
  call: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  fn: proposalCount()(uint256)
  args: []
  is: 1
  says: one proposal has been made at the block
  for:
  - what
- id: token
  call: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  fn: henlo()(address)
  args: []
  is: '0x960fce8724aa127184b6d13af41a711755236c77'
  says: the governor counts votes of this token
  for:
  - what
- id: supply
  call: '0x960fce8724aa127184b6d13af41a711755236c77'
  fn: totalSupply()(uint256)
  args: []
  is: 210000000000000000000000
  says: the vote token's supply is 210,000,000,000,000e9, a thousand times the proposal threshold
  for:
  - what
- id: details
  call: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  fn: getDetails(uint256)(uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 22900045
  - 22940365
  - 5276491878015643384234
  - 0
  - '0x89f4b436bca39c24e40526753604af3bfed9e4c3'
  says: proposal 1's vote ran from block 22,900,045 to 22,940,365, before the block
  for:
  - what
- id: window
  source: '0x01045aca5400c3f0e7e7f570de22a7662f867982'
  file: src/GovernorAlpha.sol
  line: 247
  has: '} else if (block.number <= proposal.endBlock) {'
  says: a proposal is Active only up to its endBlock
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
- who: r-01045aca, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Henlo DAO, a GovernorAlpha copy: castVoteBySig counts an ECDSA-signed ballot and castVote is
    the direct twin. The path is dormant (its one proposal''s vote has ended) and any holder above the fixed threshold
    can open a new vote. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover (270-271), castVote is the twin (262-264); proposalCount 1, its vote ended, so the path is dormant as stated"
  claims: "6eac12623354d2c061f07ce1f9f78d61c49ba88089099c8cd8c9ffdd7d312c10"
related: []
---

## What happens

Henlo DAO counts votes cast directly or by an ECDSA-signed ballot anyone can submit. A voter whose account takes real code loses the signed ballot (an EIP-7702 delegation keeps it) but still votes directly. Its only proposal's vote has ended; a holder with over 0.1% of the votes can open a new one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x01045aca5400c3f0e7e7f570de22a7662f867982#code) recovers the ballot's signer with ecrecover and reverts on zero; no ERC-1271 path.
- [castVote](https://etherscan.io/address/0x01045aca5400c3f0e7e7f570de22a7662f867982#code) casts the same vote for the caller's own account, with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (lines 266-273) builds an EIP-712 Ballot digest, recovers the signer with ecrecover (line 270), requires it non-zero (line 271) and calls _castVote for that signer (line 272). castVote (lines 262-264) calls the same _castVote for msg.sender. _castVote requires the proposal to be Active (line 276), one vote per voter, and weighs it by the token's getPriorVotes (line 280). A proposal is Active between its startBlock and endBlock (lines 245-247); votingDelay and votingPeriod are constants, so the latest proposal ends last. propose (line 144) opens a vote for any account above the constant proposal threshold (line 12). No owner, pause or upgrade path. At the block proposalCount is 1 and that proposal's vote ended at block 22,940,365, so no vote is open: the signed path is dormant until a holder with more than the threshold (0.1% of the token's 210,000,000,000,000e9 supply) proposes again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and the code lacks its selector.
- Ruled out: a stored signer (PQ-17): the recovered address is the voter itself, and castVote does the same act directly.
- Ruled out: a fault usable today: none seen; hasVoted stops a second use of a ballot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
