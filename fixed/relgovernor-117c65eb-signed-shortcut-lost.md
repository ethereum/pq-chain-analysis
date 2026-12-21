---
id: relgovernor-117c65eb-signed-shortcut-lost
format: 2
title: 'Dormant RelGovernor: signed votes stop for voters whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Only signed votes of voters who move to real code stop; castVote still counts their votes.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  name: RelGovernor
  code: verified
  code_url: https://etherscan.io/address/0x117c65eb5bb6f10b5de93ef258c72c1f44705aca#code
  copies: 2
  family: b75a7f5e129692cd884401079cd72fb2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If voting restarts, tell voters to call castVote, not sign votes, once their accounts take real code.
evidence_level: source
checks:
- id: name-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: contracts/Governor.sol
  line: 24
  has: Governor("RelGovernor")
  says: the governor is constructed with the name RelGovernor
  for:
  - what
- id: sig-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 291
  - 305
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA from the Ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 271
  - 274
  has: address voter = _msgSender();
  says: castVote casts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: a zero ecrecover result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: active-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 320
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: a vote, signed or direct, counts only while its proposal is active
  for:
  - what
- id: votes-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotes.sol'
  line: 25
  has: return token.getPastVotes(account, blockNumber);
  says: a voter's weight is read from the token's getPastVotes
  for:
  - what
- id: threshold-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorProposalThreshold.sol'
  lines:
  - 22
  - 25
  has: getVotes(msg.sender, block.number - 1) >= proposalThreshold(),
  says: propose needs the proposer to hold proposalThreshold votes
  for:
  - evidence-2
  - what
- id: setter-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: contracts/Governor.sol
  lines:
  - 52
  - 54
  has: function setProposalThreshold(uint256 proposalThreshold_) public onlyGovernance {
  says: the proposal threshold changes only through governance
  for:
  - evidence-2
  - what
- id: executor-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorTimelockControl.sol'
  lines:
  - 137
  - 139
  has: return address(_timelock);
  says: governance acts through the timelock
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  fn: proposalThreshold()(uint256)
  is: '20000000000000000000000'
  says: the proposal threshold is 20,000 votes at the block
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  has: 1626ba7e
  absent: true
  says: the governor's code holds no ERC-1271 selector
  for:
  - what
- id: no1271-shift
  bytecode: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit
  for:
  - what
- id: no1271-legacy
  bytecode: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: quorum
  call: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  fn: quorum(uint256)(uint256)
  args:
  - '26438998'
  is: '4000000000000000000'
  says: the quorum at block 26,438,998 is 4 votes
  for:
  - evidence-2
  - what
- id: quorum-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotesQuorumFraction.sol'
  line: 31
  has: return (token.getPastTotalSupply(blockNumber) * quorumNumerator()) / quorumDenominator();
  says: the quorum is the token's past total supply times the numerator over the denominator
  for:
  - evidence-2
  - what
- id: denom-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotesQuorumFraction.sol'
  lines:
  - 26
  - 28
  has: return 100;
  says: the quorum denominator is 100
  for:
  - evidence-2
  - what
- id: numerator
  call: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  fn: quorumNumerator()(uint256)
  is: '4'
  says: the quorum is 4% of past supply, so the token's total votes at block 26,438,998 were 100 plus at most 24
    wei
  for:
  - evidence-2
  - what
- id: timelock
  call: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  fn: timelock()(address)
  is: '0x936ea843f34d800b55ebb509a6b07880aeb30416'
  says: the governor's timelock is 0x936e...0416
  for:
  - evidence-2
  - what
- id: onlygov-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 47
  has: 'require(_msgSender() == _executor(), "Governor: onlyGovernance");'
  says: onlyGovernance checks only that the caller is the executor
  for:
  - evidence-2
  - what
- id: qsetter-src
  source: '0x117c65eb5bb6f10b5de93ef258c72c1f44705aca'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotesQuorumFraction.sol'
  line: 34
  has: function updateQuorumNumerator(uint256 newQuorumNumerator) external virtual onlyGovernance {
  says: the quorum numerator changes through onlyGovernance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RelGovernor: castVoteBySig ECDSA-only beside castVote; dormant as far as reads show (threshold
    20,000 votes, about 100 exist, the timelock can change it). PQ-19 migration notice, INFORMATIONAL (was LOW),
    a candidate with three open questions. Refuters unsure only on those open questions.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ECDSA-recovered voter, castVote direct; threshold 20000e18, quorum 4e18 at numerator 4 read; open points kept as questions"
  claims: "67099b9a1f6afccf49fa32be8a655204c2983b205b6dd6c448ae007213526a3b"
related: []
---

## What happens

RelGovernor counts token votes cast by ECDSA signature or by castVote. A voter whose account takes real code loses the signed vote, keeps castVote; an EIP-7702 delegation keeps working. Dormant: proposing takes 20,000 votes; about 100 exist. The timelock could lower it; who can make it act is open.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x117c65eb5bb6f10b5de93ef258c72c1f44705aca#code) counts the vote of whoever ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.
- [propose](https://etherscan.io/address/0x117c65eb5bb6f10b5de93ef258c72c1f44705aca#code) needs 20,000 votes; a 4-vote quorum at 4% puts all votes at 100 plus at most 24 wei. The timelock sets both.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 291-305) recovers the voter from the EIP-712 Ballot digest with ECDSA.recover, which calls ecrecover with all gas and reverts with 'ECDSA: invalid signature' on a zero result (ECDSA.sol lines 170-172, 24). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts; castVote and castVoteWithReason (lines 271-286) count the caller's own vote with no signature. There is no ERC-1271 branch. _castVote (lines 313-328) requires the proposal to be Active, reads the weight from the token's getPastVotes (GovernorVotes line 25) and _countVote refuses a second vote (GovernorCountingSimple line 92). There is no pause; propose (GovernorProposalThreshold lines 22-25) opens a vote only for a proposer holding proposalThreshold votes, 20,000 at the block. quorum(26438998) returns 4 votes with quorumNumerator 4 over 100 (QuorumFraction lines 26-31), so the token's past total supply was 100 votes plus at most 24 wei, and nobody can open a proposal. The threshold, voting delay and period, quorum and timelock change through onlyGovernance (Governor line 47), which checks only that the caller is the executor, the timelock 0x936e...0416 (GovernorTimelockControl line 138); whoever can schedule and execute on that timelock can lower the threshold or the quorum without a vote here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (Governor.sol lines 291-305), and the governor's code holds neither ERC-1271 selector.
- Ruled out: a failure with nobody migrating: ECDSA.recover forwards all gas, and no party holds a signature the governor checks later.
- Ruled out: a path closed for good: the timelock 0x936e...0416 can change the threshold and quorum; who holds its roles is not read.

### Questions

- Is a proposal opened earlier still active at block 26,438,999? The governor has no getter for its latest proposal, and logs were not read.
- Who can schedule and execute on the timelock 0x936ea843f34d800b55ebb509a6b07880aeb30416 (its proposer and executor roles), and so restart voting by lowering the threshold?
- Can the voting token's supply grow past 20,000 votes (a mint), and who can do it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
