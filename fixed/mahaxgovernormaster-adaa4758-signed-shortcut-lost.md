---
id: mahaxgovernormaster-adaa4758-signed-shortcut-lost
format: 2
title: Vote by signature recovers its voter with ECDSA
status: candidate
severity: INFORMATIONAL
justification: castVoteBySig recovers its voter with ECDSA; the direct castVote is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  name: MAHAXGovernorMaster
  code: verified
  code_url: https://etherscan.io/address/0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2#code
  copies: 3
  family: 0194689f0773f8ad3f36fe13f14d1048
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: contracts/governors/MAHAXGovernorMaster.sol
  line: 15
  has: contract MAHAXGovernorMaster is
  says: the contract declaration line
  for:
  - name
- id: sig-head
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 446
  has: function castVoteBySig(
  says: header of castVoteBySig
  for:
  - justification
  - what
- id: sig-body
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 459
  has: return _castVote(proposalId, voter, support, "");
  says: castVoteBySig casts the vote for the recovered voter
  for:
  - evidence-1
  - what
- id: sig2-head
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 465
  has: function castVoteWithReasonAndParamsBySig(
  says: header of castVoteWithReasonAndParamsBySig
  for:
  - what
- id: sig2-body
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 492
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter with ECDSA
  for:
  - what
- id: sig2-act
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 491
  has: return _castVote(proposalId, voter, support, reason, params);
  says: it casts the vote for the recovered voter
  for:
  - what
- id: direct-head
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 413
  has: function castVote(uint256 proposalId, uint8 support) public virtual override returns (uint256) {
  says: header of castVote
  for:
  - justification
  - what
- id: direct-act
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 414
  has: address voter = _msgSender();
  says: castVote takes the caller as voter
  for:
  - what
- id: direct2-head
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 433
  has: function castVoteWithReasonAndParams(
  says: header of castVoteWithReasonAndParams
  for:
  - what
- id: direct2-act
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 439
  has: address voter = _msgSender();
  says: it takes the caller as voter
  for:
  - what
- id: ecrecover-line
  source: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery line
  for:
  - notes
- id: no1271
  bytecode: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the runtime code
  for:
  - what
- id: delay
  call: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  fn: votingDelay()(uint256)
  is: 28800
  says: voting delay reads 28800
  for:
  - what
- id: period
  call: '0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2'
  fn: votingPeriod()(uint256)
  is: 100800
  says: voting period reads 100800
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xadaa4758, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig recovers its voter with ECDSA; the direct castVote is declared.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governor.sol 446-460/465-492 recover the voter with ECDSA (ecrecover at ECDSA.sol:157) and call _castVote for it; castVote (413) and castVoteWithReasonAndParams (433) use _msgSender(); selector 1626ba7e absent."
  claims: "a42748018f717230e4686dc16ffe8ddcd32dade083e4c30685c3bc9deba868d6"
related: []
---

## What happens

castVoteBySig and castVoteWithReasonAndParamsBySig recover the voter with ECDSA and count the vote for that address. castVote and castVoteWithReasonAndParams count it for the caller. The ERC-1271 selector is absent from the code. Voting delay reads 28800 and voting period 100800.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xadaa4758f532f3e7a6e2c0f08ed66362c3d118c2#code) recovers the voter with ECDSA and counts the vote for the recovered address.

## Reviewer notes

### Mechanism

sig-body and sig2-body: the voter is the ECDSA-recovered address (ecrecover in ecrecover-line). sig-act and sig2-act count the vote for it. direct-act and direct2-act count it for the caller. no1271: selector 1626ba7e is absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 selector in the runtime code: no1271 shows it absent.

### Questions

- Whether any proposal is in the Active state at the block (the proposal id is a caller input; proposal creation events are not read here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
