---
id: agoragovernor-770eb05e-signed-shortcut-lost
format: 2
title: 'Agora governor: signed votes stop for voters whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a voter moves its account to real code, and that voter can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x770eb05ec1a383cb8cd0735179d3b9aeed17b670'
  name: AgoraGovernor
  code: verified
  code_url: https://etherscan.io/address/0x766cc8522809d9f93dda57e216a75156dc5d4689#code
  proxy_of: '0x766cc8522809d9f93dda57e216a75156dc5d4689'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa8204cad8eefd6b41b5561ad8e02e1346ee0303e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with a direct castVote call; their signed votes stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0x766cc8522809d9f93dda57e216a75156dc5d4689'
  file: src/lib/openzeppelin/v2/GovernorUpgradeableV2.sol
  lines:
  - 457
  - 468
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x766cc8522809d9f93dda57e216a75156dc5d4689'
  file: lib/openzeppelin-contracts-upgradeable-v4/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x766cc8522809d9f93dda57e216a75156dc5d4689'
  file: src/lib/openzeppelin/v2/GovernorUpgradeableV2.sol
  lines:
  - 423
  - 426
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x766cc8522809d9f93dda57e216a75156dc5d4689'
  file: src/AgoraGovernor.sol
  line: 383
  has: weight = _getVotes(account, _proposals[proposalId].voteStart.getDeadline(), "");
  says: a vote's weight is the voter's past votes at the proposal snapshot
  for:
  - evidence-2
  - what
- id: token
  call: '0x770eb05ec1a383cb8cd0735179d3b9aeed17b670'
  fn: token()(address)
  is: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  says: the governor's voting token
  for:
  - evidence-2
  - what
- id: token-symbol
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: name()(string)
  is: Scroll
  says: the voting token is named Scroll
  for:
  - what
- id: supply0
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: totalSupply()(uint256)
  is: '0'
  says: the voting token has no supply at the block
  for:
  - evidence-2
  - what
- id: supply-past
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: '0'
  says: the voting token's past total supply at the block before is 0
  for:
  - evidence-2
  - what
- id: gov-admin
  call: '0x770eb05ec1a383cb8cd0735179d3b9aeed17b670'
  fn: admin()(address)
  is: '0x0bfb12ce2554f2ceee94c79b46ed35a88724b935'
  says: the governor's admin at the block
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x0bfb12ce2554f2ceee94c79b46ed35a88724b935'
  is: 14
  says: the governor admin has sent 14 transactions
  for:
  - evidence-3
- id: admin-code
  code: '0x0bfb12ce2554f2ceee94c79b46ed35a88724b935'
  is: empty
  says: the governor admin is an account without code
  for:
  - evidence-3
- id: admin-role
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0bfb12ce2554f2ceee94c79b46ed35a88724b935'
  is: 'true'
  says: the governor admin holds the voting token's DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
- id: mint-sel
  selector: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  fn: mint(address,uint256)
  says: the voting token's implementation has a mint function
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-770eb05e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Agora governor proxy recovers signed votes with ECDSA only, direct
    castVote open; voting dormant (token supply 0). The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c432d733fc5f447a52a1f8048777d6a1c9fc5c5ce4fa5d93ebe1ef20b3107aa3"
related: []
---

## What happens

This governor counts a vote signed with ECDSA or sent by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps the direct call; an EIP-7702 delegation keeps both. Voting is dormant: its Scroll voting token has no supply, so no vote carries weight.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x766cc8522809d9f93dda57e216a75156dc5d4689#code) recovers the voter with ECDSA; castVote counts the caller's vote with no signature.
- The [voting token](https://etherscan.io/address/0xd26426393d9cce416d36b3310f6d02eeff2796fb) has a total supply of 0, and a vote's weight is the voter's past votes in it.
- The governor [admin](https://etherscan.io/address/0x0bfb12ce2554f2ceee94c79b46ed35a88724b935), an account that has sent transactions, holds the token's admin role, so voting can restart.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeableV2.sol lines 457-500) recover the voter with ECDSAUpgradeable.recover, a plain ecrecover (ECDSAUpgradeable.sol line 152) with no ERC-1271 path, and pass it to _castVote (AgoraGovernor.sol 375-399), which requires an Active proposal and takes the weight from the token's past votes at the proposal snapshot. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 423-453) count the caller's vote with no signature. State at block 26,438,999: token() is the Scroll (SCR) ERC20Votes proxy 0xd264...96fb, whose totalSupply and getPastTotalSupply are 0 (also at blocks 21,000,000 to 26,000,000, sampled every 1,000,000). Proposal types 0 to 3 are set in the configurator 0x045a...64dc, which names this governor; the manager 0x2b2a...4351 can propose without votes (AgoraGovernor.sol 439), others need 50,000,000 SCR of votes. The governor admin 0x0bfb...b935 (no code, nonce 14) holds the token's DEFAULT_ADMIN_ROLE, and the token implementation has a mint selector, so voting weight can appear. Dormant, not closed. Execution goes through the timelock 0x3f90...a9fd.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSAUpgradeable.recover only (lines 463-465, ecrecover at line 152).
- Ruled out: path closed for good: the governor admin, a live account, holds the token's DEFAULT_ADMIN_ROLE and the token code has mint(address,uint256), so supply and voting can restart.
- Ruled out: wrong code: the implementation code hash at the block is 0x8829dabc...0d653, the dossier's.
- Ruled out: unused proxy: the proxy is initialized (token(), manager(), admin() answer, and the configurator's governor() is this address).
- Ruled out: a rated issue: ecrecover is a Solidity builtin that forwards all gas, and no other party holds a vote signature it acted on; a vote is only counted while a proposal is active.

### Questions

- Is any proposal of this governor Active at block 26,438,999? Only its ProposalCreated logs show it; with no token supply, any vote cast now would carry no weight.
- Whose money does the governor's timelock 0x3f90...a9fd control? The governor itself holds nothing priced; what the timelock holds and for whom was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
