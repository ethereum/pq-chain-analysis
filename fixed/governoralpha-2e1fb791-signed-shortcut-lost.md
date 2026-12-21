---
id: governoralpha-2e1fb791-signed-shortcut-lost
format: 2
title: ASTRA Governor voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xe8bac57870218ab398140286caca47b5157dd27f#code
  proxy_of: '0xe8bac57870218ab398140286caca47b5157dd27f'
  copies: 2
  family: 0fcda4cdaf9700be1c49a6230ce3b25d
  upgradeable: 'yes'
  admin: '0x53ac291bf3b5b689d0253b1cc16bc03fe646ad74'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: recover
  source: '0xe8bac57870218ab398140286caca47b5157dd27f'
  file: main/version-5/governance.sol
  line: 564
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: siguse
  source: '0xe8bac57870218ab398140286caca47b5157dd27f'
  file: main/version-5/governance.sol
  line: 566
  has: _castVote(signatory, proposalId, support);
  says: the vote is cast for the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe8bac57870218ab398140286caca47b5157dd27f'
  file: main/version-5/governance.sol
  line: 547
  has: _castVote(msg.sender, proposalId, support);
  says: castVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0xe8bac57870218ab398140286caca47b5157dd27f'
  file: main/version-5/governance.sol
  line: 573
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: a vote is counted only while the proposal is Active
  for:
  - what
- id: no1271
  bytecode: '0xe8bac57870218ab398140286caca47b5157dd27f'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0xe8bac57870218ab398140286caca47b5157dd27f'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - what
- id: count
  call: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  fn: proposalCount()(uint256)
  is: 1
  says: one proposal has been created on this proxy
  for:
  - evidence-2
  - what
- id: proposal1
  call: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: the only proposal, id 1, is Defeated at the block
  for:
  - evidence-2
  - what
- id: created
  call: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  fn: proposalCreatedTime(uint256)(uint256)
  args:
  - 1
  is: 18107873
  says: proposal 1 was created at block 18,107,873
  for:
  - notes
- id: token
  code: '0x7e9c15c43f0d6c4a12e6bdff7c7d55d0f80e3e23'
  is: empty
  says: the ASTR governance token has no code at the block
  for:
  - evidence-2
  - what
- id: propose
  call: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  fn: propose(address[],uint256[],string[],bytes[],string,bool)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
  - - 0
  - - foo()
  - - 0x
  - x
  - false
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: propose reverts when called at the block
  for:
  - what
- id: impl-uninit
  call: '0xe8bac57870218ab398140286caca47b5157dd27f'
  fn: timelock()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself is uninitialized
  for:
  - notes
- id: impl-slot
  storage: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe8bac57870218ab398140286caca47b5157dd27f'
  says: the EIP-1967 implementation slot names 0xe8bac578
  for:
  - notes
- id: admin-slot
  storage: '0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x53ac291bf3b5b689d0253b1cc16bc03fe646ad74'
  says: the EIP-1967 admin slot names 0x53ac291b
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
- who: r-2e1fb791, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ASTRA GovernorAlpha proxy at 0x2e1fb79129b3d44881bd56a82bb7cbb7328b6143 counts votes by direct
    castVote or by ECDSA castVoteBySig; a voter whose account takes real code loses only the signed path, so this
    is INFORMATIONAL PQ-19 (liveness). Voting is dormant at the block: proposalCount is 1, proposal 1 is Defeated,
    and the ASTR token has no code so propose reverts; the proxy is upgradeable with a live 2-of-4 Safe admin. Refuter
    agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: castVoteBySig recovers the voter with ecrecover, castVote is the direct path, no ERC-1271 exists, proposal 1 is Defeated and the ASTR token has no code, and the proxy is upgradeable; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "312563234f52e14c5c373aa0bcc2ea81ae7450bef934d1ee6d223a2ae3defc59"
related: []
---

## What happens

ASTRA Governor Alpha counts a vote cast by direct call, or one signed with ECDSA and relayed by anyone. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working. Voting is dormant: its only proposal is defeated and its ASTR governance token has no code.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe8bac57870218ab398140286caca47b5157dd27f#code) recovers the voter with ecrecover; castVote counts the caller's own vote.
- The [ASTR token](https://etherscan.io/address/0x7E9c15C43f0D6C4a12E6bdfF7c7D55D0f80e3E23) it uses has no code; its only proposal is defeated.

## Reviewer notes

### Mechanism

castVoteBySig (main/version-5/governance.sol, lines 560-567) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover on line 564, requires it non-zero and calls _castVote(signatory, proposalId, support) on line 566. castVote (lines 546-548) calls _castVote(msg.sender, proposalId, support), the same act without a signature. _castVote (lines 572-599) requires state(proposalId) == Active (line 573), reads the voter's staking score from the chef contract and records the receipt; no ERC-1271 call exists. State at block 26,438,999: the proxy is initialized (timelock 0xc80B0a04..., ASTR 0x7E9c15C4..., chef 0xDFE672C6...); proposalCount is 1 and state(1) is Defeated (created at block 18,107,873); the ASTR token 0x7E9c... has no code, so propose reverts and voting is dormant. The proxy is upgradeable: EIP-1967 implementation 0xe8bac578..., admin 0x53ac291b..., a contract that delegatecalls 0xd9db270c1b5e3bd161e8c8503c55ceabee709552. The implementation 0xe8bac... itself is uninitialized (timelock() is zero).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with real code: castVoteBySig calls ecrecover directly (line 564) and the implementation has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: another signed function: the verified source's only ecrecover is in castVoteBySig (line 564); it has no permit or delegation-by-signature function.
- Ruled out: a fixed gas amount or a replay: ecrecover is called with all gas on line 564, and the dossier lists no replay or scan lead for this address.
- Ruled out: a retired implementation or clone: this address is the proxy 0x2e1f..., initialized and holding proposal 1 (proposalCount 1, created at block 18,107,873); the implementation 0xe8bac... is uninitialized (timelock() returns zero). The row lists 2 addresses running this code; this card covers the proxy alone.
- Ruled out: path closed for good: the proxy is upgradeable (EIP-1967 admin slot 0x53ac..., a contract), so the card states the dormancy rather than calling it closed.
- Ruled out: a rated issue: no fixed gas and no signature another party acted on; a vote is counted only while a proposal is Active, and none is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
