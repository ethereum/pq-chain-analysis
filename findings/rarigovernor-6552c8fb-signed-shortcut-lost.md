---
id: rarigovernor-6552c8fb-signed-shortcut-lost
format: 2
title: Rarible voters whose accounts take real code lose signed ballots
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot is lost; the voter still votes by a direct call, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6552c8fb228f7776fc0e4056aa217c139d4bada1'
  name: RariGovernor
  project: rarible
  code: verified
  code_url: https://etherscan.io/address/0x859e1c00ed6d4b4e649c7a38918e982653b2edca#code
  proxy_of: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  copies: 2
  family: 38720952a2650d3f68a8a29faa542201
  upgradeable: 'yes'
  admin: '0xdc8baa86f136f8b0851f090a4dffdc7b5f46688d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Vote with castVote from your own account once it takes real code; ballots it signs then stop counting.
evidence_level: source
checks:
- id: name
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: contracts/RariGovernor.sol
  line: 12
  has: contract RariGovernor is GovernorUpgradeable
  says: the code behind the proxy is the verified contract RariGovernor
  for:
  - name
- id: bysig-recover
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 459
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig takes the voter from ECDSA recovery of the signed ballot
  for:
  - evidence-1
  - justification
  - what
- id: bysig-cast
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 465
  has: return _castVote(proposalId, voter, support, "");
  says: the recovered voter's vote is counted
  for:
  - evidence-1
  - what
- id: zero-reverts
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 171
  - 174
  has: if (signer == address(0)) {
  says: an empty recovery is an error, so recover reverts
  for:
  - action
  - justification
  - what
- id: direct
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 419
  - 421
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: weight
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/governance/extensions/GovernorVotesUpgradeable.sol'
  line: 36
  has: return token.getPastVotes(account, blockNumber);
  says: a vote weighs the voter's own token votes
  for:
  - whose
- id: active-guard
  source: '0x859e1c00ed6d4b4e649c7a38918e982653b2edca'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  line: 529
  has: require(state(proposalId) == ProposalState.Active
  says: a vote counts only while its proposal is Active
  for:
  - what
- id: open
  call: '0x6552c8fb228f7776fc0e4056aa217c139d4bada1'
  fn: state(uint256)(uint8)
  args:
  - '0x2a80569e60f6889941546c15521215210a983dd1265c6865bc83797a1ba8d460'
  is: 1
  says: this proposal is Active at the block
  for:
  - what
- id: token
  call: '0x6552c8fb228f7776fc0e4056aa217c139d4bada1'
  fn: token()(address)
  is: '0x096bd9a7a2e703670088c05035e23c7a9f428496'
  says: the governor's votes come from this token
  for:
  - project
  - what
- id: token-name
  call: '0x096bd9a7a2e703670088c05035e23c7a9f428496'
  fn: name()(string)
  is: Rarible Vote-Escrow
  says: the vote token names Rarible on chain
  for:
  - project
  - what
- id: tx-signed
  tx: '0xbf8703d81d242b34ec17ffc05d458699afd07c8796f959bdb033e3d7f941506c'
  to: '0x6552c8fb228f7776fc0e4056aa217c139d4bada1'
  ok: true
  says: a castVoteBySig call (selector 0x3bccf4fd) succeeded here
  for:
  - evidence-2
- id: tx-direct
  tx: '0xcdc2c880758f78c567f6b5c9779072ce49df7e3aa89ee927a4566fcf12283a31'
  to: '0x6552c8fb228f7776fc0e4056aa217c139d4bada1'
  ok: true
  says: a castVote call (selector 0x56781388) succeeded here
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6552c8fb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RariGovernor proxy: castVoteBySig counts only the ECDSA-recovered voter; castVote stays direct.
    Live (a proposal is Active). PQ-19 INFORMATIONAL; project rarible from the vote token''s name. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified RariGovernor: castVoteBySig counts only the ECDSA-recovered voter, castVote counts the caller; no 1271; an Active proposal makes it live; project backed by the vote token name call. PQ-19 INFORMATIONAL."
  claims: "4da543e9cd9884b6aa2ccc1b6e3b6386716186df6f146388b6b6c5ccd6e148aa"
related: []
---

## What happens

Rarible's governor counts veRARI votes cast directly or by an ECDSA-signed ballot that anyone can submit. A voter whose account takes real code loses the signed ballot and keeps the direct vote; an EIP-7702 delegation keeps both. A proposal is open for votes at this block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x859e1c00ed6d4b4e649c7a38918e982653b2edca#code) takes the voter from ECDSA recovery; castVote takes it from the caller.
- A [signed ballot](https://etherscan.io/tx/0xbf8703d81d242b34ec17ffc05d458699afd07c8796f959bdb033e3d7f941506c) and a [direct vote](https://etherscan.io/tx/0xcdc2c880758f78c567f6b5c9779072ce49df7e3aa89ee927a4566fcf12283a31) both succeeded here.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of RariGovernor (OpenZeppelin Governor with Bravo compatibility, votes from the veRARI token, timelock control). castVoteBySig and castVoteWithReasonAndParamsBySig recover the voter with ECDSAUpgradeable.recover over an EIP-712 ballot and pass it to _castVote, which requires the proposal to be Active and weighs the vote by token.getPastVotes(voter). ECDSA recover reverts when ecrecover returns the zero address, so under EIP-8151 a ballot signed by an account with real code reverts. castVote, castVoteWithReason and castVoteWithReasonAndParams take the voter from msg.sender and stay open. Proposal 0x2a80...d460 is Active at the block (deadline block 26,465,272), so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the governor's sources have none (no isValidSignature).
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: a lock: the same vote stays open by castVote from the voter's own account, and the governor holds no funds.
- Ruled out: the veRARI token's own signed delegation is a separate contract and is not judged here.
- Ruled out: a copy: the dossier lists no other address in use beside this one; the card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
