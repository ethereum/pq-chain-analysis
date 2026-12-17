---
id: governance-3cdd07c1-signed-shortcut-lost
format: 2
title: OUSD Governance voters with real-code accounts lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: A voter loses the signed vote by moving its account to real code; a direct call still counts its
  vote.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  name: Governance
  project: origin-defi
  code: verified
  code_url: https://etherscan.io/address/0x3cdd07c16614059e66344a7b579dab4f9516c0b6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters who move their accounts to real code to vote with castVote from that account, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  file: Governor.sol
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that address's vote
  for:
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  file: Governor.sol
  lines:
  - 465
  - 492
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig does the same with a reason and params
  for:
  - what
- id: direct
  source: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  file: Governor.sol
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-direct
  selector: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  fn: castVote(uint256,uint8)
  says: castVote is in the deployed code
  for:
  - action
- id: no1271
  bytecode: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - justification
  - what
- id: no1271oz
  bytecode: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - what
- id: name
  call: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  fn: name()(string)
  is: OUSD Governance
  says: the contract names itself OUSD Governance on chain
  for:
  - what
- id: token
  call: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  fn: token()(address)
  is: '0x0c4576ca1c365868e162554af8e385dc3e7c66d9'
  says: the governor counts votes of the veOGV token
  for:
  - project
- id: tokenname
  call: '0x0c4576ca1c365868e162554af8e385dc3e7c66d9'
  fn: name()(string)
  is: Vote Escrowed Origin DeFi Governance
  says: the voting token names Origin DeFi on chain
  for:
  - project
- id: queue
  source: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  file: GovernorTimelockControl.sol
  lines:
  - 90
  - 104
  has: _timelock.scheduleBatch(targets, values, calldatas, 0, descriptionHash, delay);
  says: queue schedules a passed proposal on the timelock
  for:
  - what
- id: timelock
  call: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  fn: timelock()(address)
  is: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  says: the governor's timelock
  for:
  - what
- id: noprop
  call: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  is: false
  says: the governor does not hold the timelock's proposer role
  for:
  - what
- id: schedrev
  call: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  data: '0x8f2a0bb000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3cdd07c16614059e66344a7b579dab4f9516c0b6'
  reverts_with: 'AccessControl: account 0x3cdd07c16614059e66344a7b579dab4f9516c0b6 is missing role 0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  says: the timelock refuses to schedule anything this governor sends
  for:
  - what
- id: roleadmin
  call: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  is: '0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5'
  says: the proposer role is granted by holders of the timelock admin role
  for:
  - what
- id: tladmin
  call: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5'
  - '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  is: true
  says: the timelock is its own admin and can grant the proposer role back
  for:
  - what
- id: newprop
  call: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  is: true
  says: another governor holds the timelock's proposer role and can drive it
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
- who: r-3cdd07c11, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OUSD Governance (OpenZeppelin Governor, project origin-defi): castVoteBySig paths are ECDSA only,
    castVote stays open: PQ-19 INFORMATIONAL notice. Dormant: the timelock revoked its proposer role but can grant
    it back. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter by ECDSA (Governor.sol:446-492) beside castVote (413-416); the schedrev call shows the timelock refuses this governor, and the card states votes still run but cannot be queued"
  claims: "a1ce32aebfcb00f3c7acae5f1b7c56be6b2b86f239f0123cd507d6b31c9a1af3"
related: []
---

## What happens

OUSD Governance counts a vote from the voter's own call or from an ECDSA signature naming the voter. A voter whose account takes real code loses the signed vote; a direct call still counts and an EIP-7702 delegation keeps working. Its timelock no longer takes its proposals but could grant that back.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x3cdd07c16614059e66344a7b579dab4f9516c0b6#code) recovers the voter from an ECDSA signature; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

Governance (OpenZeppelin Governor with Bravo compatibility, name OUSD Governance, voting token veOGV) exposes castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol lines 446-492): each recovers the voter with ECDSA.recover over an EIP-712 ballot and passes it to _castVote, which counts that address's votes. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 413-441) count the caller's votes with no signature. Under EIP-8151 a voter whose account has real code no longer recovers, so its signed ballots revert; it keeps the direct calls. queue (GovernorTimelockControl.sol lines 90-104) calls scheduleBatch on timelock 0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f, which at the block refuses this governor (no PROPOSER_ROLE; the attempt reverts with the AccessControl reason). The timelock is its own role admin and Origin DeFi Governance (0x1d3fbd4d...) holds PROPOSER_ROLE, so a proposal there could grant the role back. Votes here can still be cast on any active proposal but cannot be queued at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile through staticcall with all gas.
- Ruled out: a proxy: the tool read empty EIP-1967, EIP-1822, beacon and ZOS slots; no copies of this code at the block in review/data/copies_at_block.tsv.gz or runs.tsv.gz.
- Ruled out: closed for good: the governor lacks the timelock's proposer role, but the timelock (its own role admin, driven by Origin DeFi Governance) can grant it back with grantRole.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
