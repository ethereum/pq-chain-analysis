---
id: voteerc20-1fc6b1d5-signed-shortcut-lost
format: 2
title: 'Dormant daoLVT governor: signed votes stop for voters with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes of voters who move to real code stop; castVote still works, and no LVT votes exist
  today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  name: VoteERC20
  code: verified
  code_url: https://etherscan.io/address/0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d#code
  copies: 12
  family: dfaef4a2f53759db70851cc8a16da7ab
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If voting starts, tell voters to call castVote, not sign votes, once their accounts take real code.
evidence_level: source
checks:
- id: code-here
  code: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  is: contract
  bytes: 44
  says: the address holds 44 bytes of code
  for:
  - notes
- id: clone-target
  bytecode: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  has: 73336cc51bb9cdd5000c61f1a4569070327e39ba745af4
  says: the code delegate-calls every call to 0x336c...ba74, a fixed target
  for:
  - notes
- id: name
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  fn: name()(string)
  is: daoLVT
  says: the governor's name is daoLVT
  for:
  - what
- id: type
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  fn: contractType()(bytes32)
  is: '0x566f746545524332300000000000000000000000000000000000000000000000'
  says: the contract reports its type as VoteERC20
  for:
  - what
- id: sig-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/GovernorUpgradeable.sol
  lines:
  - 502
  - 516
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig recovers the voter with ECDSA from the Ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/GovernorUpgradeable.sol
  lines:
  - 521
  - 548
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteWithReasonAndParamsBySig does the same for the extended ballot
  for:
  - what
- id: direct-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/GovernorUpgradeable.sol
  lines:
  - 469
  - 472
  has: address voter = _msgSender();
  says: castVote casts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero ecrecover result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  data: '0x3bccf4fd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a signed vote whose signature recovers zero reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x336cc51bb9cdd5000c61f1a4569070327e39ba74'
  has: 1626ba7e
  absent: true
  says: the governor code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x336cc51bb9cdd5000c61f1a4569070327e39ba74'
  has: 20c13b0b
  absent: true
  says: the governor code holds no legacy ERC-1271 selector
  for:
  - what
- id: token
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  fn: token()(address)
  is: '0xCCA8D8481cA3039397ecF5c2dA120e0Eec869c54'
  says: votes are counted in the token at 0xcca8...9c54
  for:
  - what
- id: tok-sym
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: symbol()(string)
  is: LVT
  says: the voting token's symbol is LVT
  for:
  - what
- id: tok-type
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: contractType()(bytes32)
  is: '0x44726f7045524332300000000000000000000000000000000000000000000000'
  says: the voting token reports its type as DropERC20
  for:
  - notes
- id: supply
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LVT exists at the block
  for:
  - evidence-2
  - justification
  - what
- id: cc
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: claimCondition()(uint256,uint256)
  is:
  - '0'
  - '0'
  says: the token has no claim condition set
  for:
  - evidence-2
  - what
- id: prop-0
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  fn: proposalIndex()(uint256)
  is: '0'
  says: proposalIndex is 0
  for:
  - what
- id: prop-inc
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: contracts/prebuilts/vote/VoteERC20.sol
  lines:
  - 98
  - 119
  has: proposalIndex += 1;
  says: propose stores each proposal and raises proposalIndex, which nothing lowers
  for:
  - what
- id: threshold-src
  source: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/GovernorUpgradeable.sol
  lines:
  - 283
  - 287
  has: getVotes(proposer, currentTimepoint - 1) >= proposalThreshold(),
  says: a proposer needs votes at or above the threshold
  for:
  - notes
- id: threshold
  call: '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  fn: proposalThreshold()(uint256)
  is: '10'
  says: the proposal threshold is 10 units of votes
  for:
  - notes
- id: adm-count
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the token has one admin
  for:
  - what
- id: adm
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x34b39247935f511DC22E3332eE9aF1C3FBdf105F'
  says: the token's admin is 0x34b3...105f
  for:
  - action
  - evidence-2
  - what
- id: adm-eoa
  code: '0x34b39247935f511dc22e3332ee9af1c3fbdf105f'
  is: empty
  says: 0x34b3...105f is an account with no code
  for:
  - evidence-2
  - what
- id: cc-admin
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  data: '0x74bc7db70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x34b39247935f511DC22E3332eE9aF1C3FBdf105F'
  is: 0x
  says: the admin can set a claim condition at the block
  for:
  - action
  - evidence-2
  - what
- id: cc-other
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  data: '0x74bc7db70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x56c4ef51'
  says: another account cannot (DropUnauthorized)
  for:
  - evidence-2
  - what
- id: eth-0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  is: '0'
  says: the governor holds no ETH
  for:
  - notes
- id: lvt-0
  call: '0xcca8d8481ca3039397ecf5c2da120e0eec869c54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d'
  is: '0'
  says: the governor holds no LVT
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
- who: r-1fc6b1d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VoteERC20 (thirdweb) governor daoLVT at 0x1fc6b1d5, a 44-byte clone that always delegate-calls
    0x336c...ba74. castVoteBySig and castVoteWithReasonAndParamsBySig recover the voter with OZ ECDSA.recover, which
    reverts on a zero recovery. Neither ERC-1271 selector is in the code. castVote counts the caller''s own vote
    without a signature. At block 26,438,999 the clone is dormant: its LVT token (DropERC20 0xcca8...9c54) has totalSupply
    0 and no claim condition, and proposalIndex is 0. The token''s only admin, 0x34b3...105f (no code), can set
    a claim condition (simulated). The governor holds no ETH and no LVT. Rated INFORMATIONAL, impact liveness, PQ-19
    signed-shortcut-lost: a dormant migration notice. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only signed votes beside castVote; zero supply and proposals establish dormancy, and the live token admin can reopen claims. No duplicate is listed."
  claims: "c019b2420bb607e3eb80056b8763213bada6f159134b1522fe9141f6f8590691"
related: []
---

## What happens

The daoLVT governor lets holders of LVT votes vote by ECDSA signature or by castVote. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps working. It is dormant: no LVT exists and no proposal was made; the token's admin can open a claim.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1fc6b1d5977c7ceedcb02a19cd5f0704558bb55d#code) counts the vote of the address ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.
- [LVT](https://etherscan.io/address/0xcca8d8481ca3039397ecf5c2da120e0eec869c54#code) has a supply of 0 and no claim condition; its admin 0x34b3...105f can set one.

## Reviewer notes

### Mechanism

This address is a 44-byte clone that delegate-calls the VoteERC20 code at 0x336c...ba74, a fixed target. castVoteBySig and castVoteWithReasonAndParamsBySig (Governor lines 502-548) recover the voter from an EIP-712 ballot digest with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas and reverts with 'ECDSA: invalid signature' on a zero result (ECDSA lines 139-141, 27). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts; castVote (lines 469-472) counts the caller's own vote with no signature. There is no ERC-1271 branch. Votes are LVT votes from the token at 0xcca8...9c54, a DropERC20. At block 26,438,999 LVT's totalSupply is 0 and claimCondition() returns (0, 0); proposalIndex is 0, and propose (VoteERC20 lines 98-119) raises it on every proposal, so no proposal has been made here. The token's one admin, 0x34b3...105f, an account without code, can set a claim condition (simulated at the block); another account gets DropUnauthorized. The governor holds no ETH and no LVT.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: neither ERC-1271 selector is in the governor code at 0x336c...ba74, and the signed vote functions have no such branch (Governor lines 502-548).
- Ruled out: a closed path for good: the token's admin can set a claim condition at the block, after which LVT can be claimed and proposals made.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and no party holds a signature that the governor checks later.
- Ruled out: other clones of the same code: each has its own token and state and is a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
