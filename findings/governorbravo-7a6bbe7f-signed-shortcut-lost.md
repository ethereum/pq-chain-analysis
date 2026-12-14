---
id: governorbravo-7a6bbe7f-signed-shortcut-lost
format: 2
title: RAI Governor vote by signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for such a voter; castVote still works. No proposal is open at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  name: GovernorBravo
  code: verified
  code_url: https://etherscan.io/address/0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa57a4e6170930ac547c147cdf26ae4682fa8262e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before moving it to real code.
evidence_level: source
checks:
- id: name
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: name()(string)
  is: RAI Governor
  says: the contract is named RAI Governor
  for:
  - what
- id: ecr
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 430
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 432
  has: castVoteInternal(signatory, proposalId, support)
  says: the signed vote is cast as the recovered address
  for:
  - action
  - evidence-1
  - what
- id: direct
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 409
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote votes as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reason
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 419
  has: castVoteInternal(msg.sender, proposalId, support), reason
  says: castVoteWithReason votes as the caller
  for:
  - evidence-2
  - what
- id: active
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 443
  has: require(state(proposalId) == ProposalState.Active
  says: a vote needs an Active proposal
  for:
  - what
- id: votes
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 448
  has: governanceToken.getPriorVotes(voter, proposal.startBlock)
  says: the voter's own delegated token votes are counted
  for:
  - what
- id: prop
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 253
  has: require(governanceToken.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold
  says: propose is open to any account whose votes exceed the proposal threshold
  for:
  - what
- id: thr
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: proposalThreshold()(uint256)
  is: '3000000000000000000000'
  says: the proposal threshold is 3,000 tokens of votes
  for:
  - what
- id: setthr
  source: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  file: GovernorBravo.sol
  line: 505
  has: require(msg.sender == admin
  says: only the admin can change the proposal threshold
  for:
  - notes
- id: admin
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: admin()(address)
  is: '0xa57A4e6170930ac547C147CdF26aE4682FA8262E'
  says: the admin is 0xa57a4e61
  for:
  - notes
- id: pauseproxy
  call: '0x2cde6a1147b0ee61726b86d83fd548401b1162c7'
  fn: proxy()(address)
  is: '0xa57A4e6170930ac547C147CdF26aE4682FA8262E'
  says: the admin is the proxy of the governor's timelock
  for:
  - notes
- id: tl
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: timelock()(address)
  is: '0x2cDE6A1147B0EE61726b86d83Fd548401B1162c7'
  says: the governor's timelock
  for:
  - notes
- id: no1271
  selector: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the governor has no ERC-1271 call
  for:
  - what
- id: count
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: proposalCount()(uint256)
  is: '62'
  says: 62 proposals exist
  for:
  - justification
  - what
- id: s1
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '1'
  is: '2'
  says: proposal 1 is Canceled
  for:
  - justification
  - what
- id: s2
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '2'
  is: '7'
  says: proposal 2 is Executed
  for:
  - justification
  - what
- id: s3
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '3'
  is: '7'
  says: proposal 3 is Executed
  for:
  - justification
  - what
- id: s4
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '4'
  is: '7'
  says: proposal 4 is Executed
  for:
  - justification
  - what
- id: s5
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '5'
  is: '7'
  says: proposal 5 is Executed
  for:
  - justification
  - what
- id: s6
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '6'
  is: '7'
  says: proposal 6 is Executed
  for:
  - justification
  - what
- id: s7
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '7'
  is: '7'
  says: proposal 7 is Executed
  for:
  - justification
  - what
- id: s8
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '8'
  is: '7'
  says: proposal 8 is Executed
  for:
  - justification
  - what
- id: s9
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '9'
  is: '7'
  says: proposal 9 is Executed
  for:
  - justification
  - what
- id: s10
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '10'
  is: '7'
  says: proposal 10 is Executed
  for:
  - justification
  - what
- id: s11
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '11'
  is: '2'
  says: proposal 11 is Canceled
  for:
  - justification
  - what
- id: s12
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '12'
  is: '2'
  says: proposal 12 is Canceled
  for:
  - justification
  - what
- id: s13
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '13'
  is: '7'
  says: proposal 13 is Executed
  for:
  - justification
  - what
- id: s14
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '14'
  is: '7'
  says: proposal 14 is Executed
  for:
  - justification
  - what
- id: s15
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '15'
  is: '7'
  says: proposal 15 is Executed
  for:
  - justification
  - what
- id: s16
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '16'
  is: '7'
  says: proposal 16 is Executed
  for:
  - justification
  - what
- id: s17
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '17'
  is: '7'
  says: proposal 17 is Executed
  for:
  - justification
  - what
- id: s18
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '18'
  is: '7'
  says: proposal 18 is Executed
  for:
  - justification
  - what
- id: s19
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '19'
  is: '7'
  says: proposal 19 is Executed
  for:
  - justification
  - what
- id: s20
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '20'
  is: '7'
  says: proposal 20 is Executed
  for:
  - justification
  - what
- id: s21
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '21'
  is: '7'
  says: proposal 21 is Executed
  for:
  - justification
  - what
- id: s22
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '22'
  is: '7'
  says: proposal 22 is Executed
  for:
  - justification
  - what
- id: s23
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '23'
  is: '7'
  says: proposal 23 is Executed
  for:
  - justification
  - what
- id: s24
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '24'
  is: '7'
  says: proposal 24 is Executed
  for:
  - justification
  - what
- id: s25
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '25'
  is: '7'
  says: proposal 25 is Executed
  for:
  - justification
  - what
- id: s26
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '26'
  is: '7'
  says: proposal 26 is Executed
  for:
  - justification
  - what
- id: s27
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '27'
  is: '7'
  says: proposal 27 is Executed
  for:
  - justification
  - what
- id: s28
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '28'
  is: '7'
  says: proposal 28 is Executed
  for:
  - justification
  - what
- id: s29
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '29'
  is: '7'
  says: proposal 29 is Executed
  for:
  - justification
  - what
- id: s30
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '30'
  is: '7'
  says: proposal 30 is Executed
  for:
  - justification
  - what
- id: s31
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '31'
  is: '7'
  says: proposal 31 is Executed
  for:
  - justification
  - what
- id: s32
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '32'
  is: '7'
  says: proposal 32 is Executed
  for:
  - justification
  - what
- id: s33
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '33'
  is: '7'
  says: proposal 33 is Executed
  for:
  - justification
  - what
- id: s34
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '34'
  is: '7'
  says: proposal 34 is Executed
  for:
  - justification
  - what
- id: s35
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '35'
  is: '7'
  says: proposal 35 is Executed
  for:
  - justification
  - what
- id: s36
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '36'
  is: '7'
  says: proposal 36 is Executed
  for:
  - justification
  - what
- id: s37
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '37'
  is: '7'
  says: proposal 37 is Executed
  for:
  - justification
  - what
- id: s38
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '38'
  is: '7'
  says: proposal 38 is Executed
  for:
  - justification
  - what
- id: s39
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '39'
  is: '7'
  says: proposal 39 is Executed
  for:
  - justification
  - what
- id: s40
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '40'
  is: '7'
  says: proposal 40 is Executed
  for:
  - justification
  - what
- id: s41
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '41'
  is: '7'
  says: proposal 41 is Executed
  for:
  - justification
  - what
- id: s42
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '42'
  is: '7'
  says: proposal 42 is Executed
  for:
  - justification
  - what
- id: s43
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '43'
  is: '7'
  says: proposal 43 is Executed
  for:
  - justification
  - what
- id: s44
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '44'
  is: '7'
  says: proposal 44 is Executed
  for:
  - justification
  - what
- id: s45
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '45'
  is: '7'
  says: proposal 45 is Executed
  for:
  - justification
  - what
- id: s46
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '46'
  is: '7'
  says: proposal 46 is Executed
  for:
  - justification
  - what
- id: s47
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '47'
  is: '7'
  says: proposal 47 is Executed
  for:
  - justification
  - what
- id: s48
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '48'
  is: '7'
  says: proposal 48 is Executed
  for:
  - justification
  - what
- id: s49
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '49'
  is: '2'
  says: proposal 49 is Canceled
  for:
  - justification
  - what
- id: s50
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '50'
  is: '7'
  says: proposal 50 is Executed
  for:
  - justification
  - what
- id: s51
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '51'
  is: '7'
  says: proposal 51 is Executed
  for:
  - justification
  - what
- id: s52
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '52'
  is: '7'
  says: proposal 52 is Executed
  for:
  - justification
  - what
- id: s53
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '53'
  is: '3'
  says: proposal 53 is Defeated
  for:
  - justification
  - what
- id: s54
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '54'
  is: '7'
  says: proposal 54 is Executed
  for:
  - justification
  - what
- id: s55
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '55'
  is: '2'
  says: proposal 55 is Canceled
  for:
  - justification
  - what
- id: s56
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '56'
  is: '3'
  says: proposal 56 is Defeated
  for:
  - justification
  - what
- id: s57
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '57'
  is: '7'
  says: proposal 57 is Executed
  for:
  - justification
  - what
- id: s58
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '58'
  is: '7'
  says: proposal 58 is Executed
  for:
  - justification
  - what
- id: s59
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '59'
  is: '7'
  says: proposal 59 is Executed
  for:
  - justification
  - what
- id: s60
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '60'
  is: '7'
  says: proposal 60 is Executed
  for:
  - justification
  - what
- id: s61
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '61'
  is: '2'
  says: proposal 61 is Canceled
  for:
  - justification
  - what
- id: s62
  call: '0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8'
  fn: state(uint256)(uint8)
  args:
  - '62'
  is: '7'
  says: proposal 62 is Executed
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a6bbe7f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RAI GovernorBravo: castVoteBySig counts the ecrecover-recovered voter, no ERC-1271; a voter whose
    account takes real code keeps castVote and castVoteWithReason. INFORMATIONAL PQ-19; dormant (all 62 proposals
    finished; a holder of over 3,000 votes can propose again). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig votes as the ecrecover signer (GovernorBravo.sol:430-432), castVote/WithReason as caller (409,419); all 62 proposals closed, propose open above 3,000 (253)"
  claims: "e087b371368bffe524e1e93cd8c9d40cd24dd6e6b5f5aefb89d4d81f9a5b084e"
related: []
---

## What happens

The RAI Governor counts a signed vote for whoever ecrecover returns. A voter whose account takes real code loses that path; an EIP-7702 delegation still recovers, and castVote still works. Dormant: none of its 62 proposals is open; a holder with over 3,000 votes can propose and reopen voting.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8#code) recovers the signer with ecrecover and votes as that address.
- [castVote](https://etherscan.io/address/0x7a6bbe7fdd793cc9ab7e0fc33605fcd2d19371e8#code) and castVoteWithReason vote as the caller.

## Reviewer notes

### Mechanism

castVoteBySig builds an EIP-712 Ballot digest, recovers the signer with ecrecover (line 430) and casts the vote as that address (432) through castVoteInternal, which needs an Active proposal (443) and counts the voter's prior votes on the governance token (448). castVote (409) and castVoteWithReason (419) cast the same vote as the caller. The governor has no ERC-1271 call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: propose (line 253) is open to any account whose votes exceed the threshold of 3,000 tokens; the admin, the proxy of the governor's timelock, can change that threshold (line 505).
- Ruled out: an open vote at the block: proposals 1 to 62 are all Canceled, Defeated or Executed.
- Ruled out: an ERC-1271 path for voters with code: the isValidSignature selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
