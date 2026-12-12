---
id: agoragovernor-e35caf04-signed-shortcut-lost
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
  address: '0xe35caf04cd55192c04c93f3b1779a13f503e5942'
  name: AgoraGovernor
  code: verified
  code_url: https://etherscan.io/address/0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4#code
  proxy_of: '0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7a0f7659103cfc42f3eeb265edb0205be9b25490'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with a direct castVote call; their signed votes stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4'
  file: src/lib/openzeppelin/v2/GovernorUpgradeableV2.sol
  lines:
  - 458
  - 468
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4'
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
  source: '0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4'
  file: src/lib/openzeppelin/v2/GovernorUpgradeableV2.sol
  lines:
  - 424
  - 427
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: type-guard
  source: '0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4'
  file: src/AgoraGovernor.sol
  line: 457
  has: bytes(PROPOSAL_TYPES_CONFIGURATOR.proposalTypes(proposalTypeId).name).length == 0
  says: propose reverts when the proposal type has no name
  for:
  - evidence-2
  - what
- id: type0
  call: '0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499'
  data: '0xf48aef330000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: proposal type 0 is unset (empty name, no module) at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0xe35caf04cd55192c04c93f3b1779a13f503e5942'
  fn: admin()(address)
  is: '0xfb50545669cb9cac6f639dc87fd03b325b7cda40'
  says: the governor's admin at the block
  for:
  - evidence-3
- id: admin-sets
  call: '0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499'
  from: '0xfb50545669cb9cac6f639dc87fd03b325b7cda40'
  data: '0x7660725e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000744656661756c7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000744656661756c7400000000000000000000000000000000000000000000000000'
  is: 0x
  says: setProposalType succeeds when the governor admin calls it
  for:
  - evidence-3
- id: type1
  call: '0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499'
  data: '0xf48aef330000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: proposal type 1 is unset at the block
  for:
  - evidence-2
  - what
- id: type255
  call: '0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499'
  data: '0xf48aef3300000000000000000000000000000000000000000000000000000000000000ff'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: proposal type 255 is unset at the block
  for:
  - evidence-2
  - what
- id: supply0
  call: '0x27b0031c64f4231f0aff28e668553d73f48125f3'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: '0'
  says: the voting token's total supply at the block before is 0, so nobody has voting weight
  for:
  - evidence-2
  - what
- id: token
  call: '0xe35caf04cd55192c04c93f3b1779a13f503e5942'
  fn: token()(address)
  is: '0x27b0031c64f4231f0aff28e668553d73f48125f3'
  says: the governor's voting token
  for:
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0xfb50545669cb9cac6f639dc87fd03b325b7cda40'
  is: 0
  says: the governor admin has never sent a transaction
  for:
  - evidence-3
- id: admin-code
  code: '0xfb50545669cb9cac6f639dc87fd03b325b7cda40'
  is: empty
  says: the governor admin is an account without code
  for:
  - evidence-3
- id: timelock
  call: '0xe35caf04cd55192c04c93f3b1779a13f503e5942'
  fn: timelock()(address)
  is: '0x7751f14e211150f54d9add4727f7d6e9a07d4cdb'
  says: the governor's timelock
  for:
  - evidence-3
- id: timelock-sets
  call: '0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499'
  from: '0x7751f14e211150f54d9add4727f7d6e9a07d4cdb'
  data: '0x7660725e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000744656661756c7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000744656661756c7400000000000000000000000000000000000000000000000000'
  is: 0x
  says: setProposalType succeeds when the timelock calls it
  for:
  - evidence-3
- id: manager
  call: '0xe35caf04cd55192c04c93f3b1779a13f503e5942'
  fn: manager()(address)
  is: '0xa622279f76ddbed4f2cc986c09244262dba8f4ba'
  says: the governor's manager
  for:
  - evidence-3
- id: minter
  call: '0x27b0031c64f4231f0aff28e668553d73f48125f3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa622279f76ddbed4f2cc986c09244262dba8f4ba'
  is: 'true'
  says: the governor's manager holds the voting token's MINTER_ROLE
  for:
  - evidence-3
- id: minter-role
  call: '0x27b0031c64f4231f0aff28e668553d73f48125f3'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the token's minter role id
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
- who: r-e35caf04, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/evidence-2: incomplete dormancy; every proposal type 0-255 is unset, the voting token''s
    past total supply is 0 and no proposal is open, so no vote, signed or direct, can be cast at the block. The
    card should say the governor is idle until the admin sets a proposal type (and voting power exists) (the card
    was edited after this answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AgoraGovernor proxy: castVoteBySig checks votes with plain ECDSA, no ERC-1271; voters can still
    call castVote directly. Dormant: proposal types 0, 1 and 255 are unset (all 256 per the notes), so no proposal
    can be created until the governor admin (no code, presumed live) or the timelock sets one, and the voting token''s
    past total supply is 0. PQ-19, INFORMATIONAL (re-rated from LOW), candidate (whether an older proposal is still
    Active is open). Correction: the refuter objected that the card did not state the dormancy; the reader agreed
    and the author added it with checks.'
- who: "reader-64"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter with plain ecrecover (GovernorUpgradeableV2.sol 464) beside castVote by msg.sender (424-427); proposal types unset, supply 0, admin/timelock can reopen"
  claims: "5e0a52d78d55915535e74f54ba380069c75df453cfe2d72e1f8388497372bb13"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: castVoteBySig recovers the voter with plain ecrecover beside a direct castVote, and the governor is dormant as the card states"
  claims: "5e0a52d78d55915535e74f54ba380069c75df453cfe2d72e1f8388497372bb13"
related: []
---

## What happens

This governor counts a vote signed with ECDSA or sent by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps the direct call; an EIP-7702 delegation keeps both. Voting is dormant: no proposal type is set and the voting token has no supply.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2d5d34cdbc5c66d1942bb132e628900d7a74afb4#code) recovers the voter with ECDSA; castVote counts the caller's vote with no signature.
- Proposal types 0, 1 and 255 are unset in the [configurator](https://etherscan.io/address/0x7ca4a290a00a99829cdd6ed9d25d6e77e5544499), so no proposal can be created; the voting token's total supply is 0.
- The governor [admin](https://etherscan.io/address/0xfb50545669cb9cac6f639dc87fd03b325b7cda40), which has never sent a transaction, or the timelock can set a type; the manager holds the token's minter role.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeableV2.sol lines 458-500) recover the voter with ECDSAUpgradeable.recover (OpenZeppelin 4.x, plain ecrecover, line 152 of ECDSAUpgradeable.sol, no ERC-1271 path) and pass it to _castVote (AgoraGovernor.sol 381-406), which requires an Active proposal (line 387), reads the voter's past votes from the token and counts them. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 424-453) count the caller's vote with no signature. Guards at block 26,438,999: a vote needs an Active proposal; propose and proposeWithModule revert unless the configurator's proposal type has a name (AgoraGovernor.sol 457, 533). The configurator 0x7ca4...4499 names this governor as GOVERNOR(); proposalTypes(i) is unset for every i in 0..255 (read one by one). setProposalType (0x7660725e) succeeds from the governor admin 0xfb50...da40 (an EOA, nonce 0, presumed live) and from the timelock 0x7751...4cdb, and reverts NotAdminOrTimelock for the manager. Proposal threshold is 0, so once a type is set anyone may propose. The voting token is the Protocol Guild Membership ERC-721 (0x27b0...25f3); getPastTotalSupply(26,438,998) is 0, so no voter has weight. The governor manager 0xa622...f4ba holds the token's MINTER_ROLE and DEFAULT_ADMIN_ROLE; other holders need RoleGranted logs. Dormant, not closed: the admin or timelock can set a type and the manager can mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSAUpgradeable.recover only (lines 464-466).
- Ruled out: path closed for good: setProposalType succeeds from the governor admin (no code, nonce 0, presumed live) and from the timelock at the block, and the manager holds the token's minter role, so voting can restart.
- Ruled out: unused proxy: the proxy is initialized (token() is 0x27b0...25f3, GOVERNOR() of its configurator is this address); the implementation row was removed as not in use.
- Ruled out: a rated issue: no fixed gas amount for the recovery and no signature that another party holds and relies on; a vote can only be cast while a proposal is active.

### Questions

- Is any proposal of this governor Active at block 26,438,999? No proposal type is set now, but an older proposal opened under a since-cleared type could still be open; only its ProposalCreated logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
