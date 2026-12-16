---
id: uniongovernor-e1b3f07a-signed-shortcut-lost
format: 2
title: Union Governor voters whose accounts take real code lose the signed vote path
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed way of voting, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  name: UnionGovernor
  code: verified
  code_url: https://etherscan.io/address/0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters that the signed vote stops once their account takes real code; a direct castVote call from the
  account keeps working.
evidence_level: source
checks:
- id: sig-recover
  source: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 318
  has: address voter = ECDSA.recover(
  says: the signed vote recovers the voter's address with ECDSA and no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-credits-voter
  source: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 324
  has: return _castVote(proposalId, voter, support, "");
  says: the recovered address is passed as the voting account
  for:
  - evidence-1
  - what
- id: sig-count
  source: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 342
  - 343
  has: uint256 weight = getVotes(account, proposal.voteStart.getDeadline()); _countVote(proposalId, account, support,
    weight);
  says: the vote is counted for that account at its voting weight from the token
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 292
  has: address voter = _msgSender();
  says: the direct vote counts for the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: has-bysig
  selector: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the signed vote path exists in the code that runs
  for:
  - what
- id: no-permit
  selector: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token's permit path is not on this address
  for:
  - notes
- id: token
  call: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  fn: token()(address)
  is: '0x5dfe42eea70a3e6f93ee54ed9c321af07a85535c'
  says: voting weight is read from the token at this address
  for:
  - what
- id: symbol
  call: '0x5dfe42eea70a3e6f93ee54ed9c321af07a85535c'
  fn: symbol()(string)
  is: UNION
  says: the voting token's symbol is UNION
  for:
  - what
- id: proposals
  call: '0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e'
  fn: proposalCount()(uint256)
  is: 18
  says: '18 proposals have been created through the governor: the address is in use'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe1b3f07a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The UNION protocol''s Governor (UnionGovernor): castVoteBySig is its only signed path, recovering
    the voter with bare ECDSA.recover (no ERC-1271 selector in the runtime code, no permit or delegateBySig, and
    the Bravo extension adds none) and crediting that address the vote, while castVote counts for _msgSender, so
    a voter whose account takes real code loses only the signed vote. PQ-19 (signed-shortcut-lost) re-rated LOW
    to INFORMATIONAL as a migration notice. The address is in use at the block despite no call in the 90-day table:
    proposalCount reads 18 and the governor still holds the timelock''s PROPOSER_ROLE, so the notice reaches real
    voters; the UNION token''s own permit and delegateBySig paths are the already-filed uniontoken card. project
    left unset, matching the token card. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: castVoteBySig recovers the voter (Governor.sol:318) and counts for it (324), castVote takes msg.sender (292), no ERC-1271 or second signed path; proposalCount 18 shows use."
  claims: "d3ee06abf824886d866adf4c902f54224859d8fda3c06fea2b7eb736983539dc"
related: []
---

## What happens

UNION token holders vote on proposals by an ECDSA signature or by a direct call. A signature vote is credited to the address the signature recovers. A voter whose account takes real code loses the signed path; the direct call still works, and an EIP-7702 delegation still recovers.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e#code) recovers the voter with ECDSA and counts the vote for the recovered address.
- [castVote](https://etherscan.io/address/0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e#code) counts the vote for the caller and takes no signature.
- The governor's [proposal counter](https://etherscan.io/address/0xe1b3f07a9032f0d3dedf3e96c395a4da74130f6e#code) reads 18 at the block: the address is in use.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 311-325) hashes the ballot with BALLOT_TYPEHASH, recovers the voter with ECDSA.recover on line 318 and passes the recovered address as the voting account on line 324. _castVote (lines 333-348) requires the proposal active, reads that account's prior voting weight from the UNION token and counts the vote for it (lines 342-343). Nothing asks the recovered account: there is no ERC-1271 call and no stored key; whoever signed is the voter. castVote (lines 291-294) and castVoteWithReason (lines 299-306) take the voter from _msgSender(), so the same act stays open by a direct call from the voter's own account. Anyone holding the signature can submit castVoteBySig for the voter, so what a migrated voter loses is the gasless, relayed vote. In this version the compatibility extension defines no second signed vote path, and the runtime code holds no permit or delegateBySig selector: the token's own signed paths belong to the token's finding. Under EIP-8151 the recovery returns no address for an account with real code, so ECDSA.recover reverts with 'ECDSA: invalid signature' and the vote is not counted; an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A second signed vote path: in this version the compatibility extension defines none, and the runtime code holds no permit or delegateBySig selector, so castVoteBySig is the governor's only signed path.
- Ruled out: An ERC-1271 path: the recovered address is used directly as the voter (line 324), and the runtime code holds no isValidSignature selector.
- Ruled out: A closed path: it is not closed. No pause or owner gate guards the signed path, and its only state need is an active proposal (line 340). The row's activity table shows no call in the 90 days to the block, but the proposal counter reads 18, so the address is in use.
- Ruled out: Not in use on its own: the tool's facts read no proxy slots, no delegatecall and no clone pattern, and the address's own proposal counter shows use.
- Ruled out: A rated issue beside the notice: none found. The recovery is a compiler-emitted precompile call with no gas constant, no other party holds a vote signature to re-check later, and the dossier lists no replay for this address, so the card cites none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
