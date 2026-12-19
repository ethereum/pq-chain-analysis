---
id: oseandao-648e1f29-signed-shortcut-lost
format: 2
title: OSEAN DAO voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code still votes by calling castVote itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x648e1f292ed0efe836ef155490003c584b80f743'
  name: OseanDao
  project: osean-dao
  code: verified
  code_url: https://etherscan.io/address/0x648e1f292ed0efe836ef155490003c584b80f743#code
  copies: 2
  family: b83de6d5ec02cdd534013e4bec680057
  upgradeable: 'no'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have voters who move their accounts to real code vote by calling castVote directly.
evidence_level: source
checks:
- id: bysig
  source: '0x648e1f292ed0efe836ef155490003c584b80f743'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 496
  - 510
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA and counts its vote
  for:
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0x648e1f292ed0efe836ef155490003c584b80f743'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 515
  - 541
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig also counts the ECDSA-recovered voter
  for:
  - what
- id: direct
  source: '0x648e1f292ed0efe836ef155490003c584b80f743'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 466
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: proposalIndex()(uint256)
  is: '3'
  says: three proposals have been made
  for:
  - what
- id: p0
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: state(uint256)(uint8)
  args:
  - '79726265887722003346630493950994028964274688623056591332218033229009033242214'
  is: '3'
  says: proposal 0 is Defeated
  for:
  - what
- id: p1
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: state(uint256)(uint8)
  args:
  - '112417614231336967021941733862341441945970077610608208020566697468609633402205'
  is: '7'
  says: proposal 1 is Executed
  for:
  - what
- id: p2
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: state(uint256)(uint8)
  args:
  - '70146985350584656205714258370949027838722554523088987403784090956060288569054'
  is: '7'
  says: proposal 2 is Executed
  for:
  - what
- id: idx1
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: proposalIdToIndex(uint256)(uint256)
  args:
  - '112417614231336967021941733862341441945970077610608208020566697468609633402205'
  is: '1'
  says: the second proposal made has this id
  for:
  - what
- id: idx2
  call: '0x648e1f292ed0efe836ef155490003c584b80f743'
  fn: proposalIdToIndex(uint256)(uint256)
  args:
  - '70146985350584656205714258370949027838722554523088987403784090956060288569054'
  is: '2'
  says: the third proposal made has this id
  for:
  - what
- id: team
  source: '0x648e1f292ed0efe836ef155490003c584b80f743'
  file: contracts/OseanDao.sol
  line: 10
  has: THIS IS THE OFFICIAL OSEAN DAO GOVERNANCE CONTRACT
  says: the verified source names it OSEAN DAO's governance contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-648e1f29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OSEAN DAO governor: castVoteBySig recovers the voter by ECDSA only, with no ERC-1271 path, while
    castVote counts the caller directly. INFORMATIONAL PQ-19 notice, not LOW. All three proposals are closed and
    a new proposal reopens voting. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ECDSA.recover (Governor.sol:496-510) and castVote from _msgSender (463-466), unoverridden; proposals 0-2 read Defeated/Executed"
  claims: "b100235423bace6743a3f401c91551ecdc9f77dd13529cce1910c415961e23a8"
related: []
---

## What happens

OSEAN DAO's governor counts a vote from the voter's own call (castVote) or from its ECDSA signature relayed by anyone. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both. None of its three proposals is open now.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x648e1f292ed0efe836ef155490003c584b80f743#code) takes the voter from ECDSA.recover; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 496-510) and castVoteWithReasonAndParamsBySig (lines 515-542) recover the voter from an EIP-712 ballot with ECDSA.recover and pass it to _castVote, which counts its token votes while the proposal is Active (lines 565-585). castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 463-491) count msg.sender's vote the same way. OseanDao overrides none of them. At the block proposalIndex is 3: proposal 0 is Defeated (state 3), proposals 1 and 2 are Executed (state 7). Anyone holding the proposal threshold of 10 votes can open a new one, so the vote paths can be used again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the source has no isValidSignature or SignatureChecker; castVoteBySig uses ECDSA.recover only (line 503).
- Ruled out: a closed path: no proposal is active at the block, but propose stays open to any holder of 10 votes (proposalThreshold), so the signed vote is dormant, not closed.
- Ruled out: a rated issue: nothing here holds another party's signature for later, and the recovery is through OpenZeppelin ECDSA with no fixed gas; the one other copy of this code is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
