---
id: voting-bc26d868-signed-shortcut-lost
format: 2
title: Signed votes recover the voter with ECDSA; a direct vote call exists
status: candidate
severity: INFORMATIONAL
justification: castVoteBySig recovers the voter with ECDSA, and castVote is declared beside it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc26d868c55bb691a1304d5da5a59b0569f50b18'
  name: Voting
  code: verified
  code_url: https://etherscan.io/address/0xa7bfb7036a800914b028df5cd0e4a1b90bde3783#code
  proxy_of: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: sig-head
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: function castVoteBySig(
  says: header of the signed vote function
  line: 446
  for:
  - evidence-1
  - justification
  - what
- id: sig-body
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: ECDSA.recover(
  says: the whole signed vote function recovers the voter with ECDSA
  lines:
  - 446
  - 460
  for:
  - evidence-1
  - justification
  - what
- id: sig-count
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: return _castVote(proposalId, voter, support, "");
  says: the vote is counted for the recovered address
  line: 459
  for:
  - evidence-1
  - what
- id: sigp-head
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: function castVoteWithReasonAndParamsBySig(
  says: header of the second signed vote function
  line: 465
  for:
  - what
- id: sigp-body
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: ECDSA.recover(
  says: the whole second signed function recovers the voter with ECDSA
  lines:
  - 465
  - 492
  for:
  - what
- id: sigp-count
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: return _castVote(proposalId, voter, support, reason, params);
  says: the second signed function counts the vote for the recovered address
  line: 491
  for:
  - what
- id: dir-head
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: function castVote(
  says: header of the direct vote function
  line: 413
  for:
  - evidence-2
  - justification
  - what
- id: dir-who
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: address voter = _msgSender();
  says: the direct function takes the voter from _msgSender
  line: 414
  for:
  - evidence-2
  - what
- id: dir-count
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: return _castVote(proposalId, voter, support, "");
  says: the direct function counts the vote for that voter
  line: 415
  for:
  - evidence-2
  - what
- id: dirp-head
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: function castVoteWithReasonAndParams(
  says: header of the second direct vote function
  line: 433
  for:
  - what
- id: dirp-who
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: address voter = _msgSender();
  says: the second direct function takes the voter from _msgSender
  line: 439
  for:
  - what
- id: dirp-count
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: return _castVote(proposalId, voter, support, reason, params);
  says: the second direct function counts the vote for that voter
  line: 440
  for:
  - what
- id: no-1271
  bytecode: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  has: 1626ba7e
  absent: true
  says: the selector 1626ba7e is absent from the implementation's runtime code
  for:
  - notes
- id: slot
  storage: '0xbc26d868c55bb691a1304d5da5a59b0569f50b18'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a7bfb7036a800914b028df5cd0e4a1b90bde3783'
  says: the proxy holds the implementation address in its EIP-1967 slot
  for:
  - evidence-3
- id: delay
  call: '0xbc26d868c55bb691a1304d5da5a59b0569f50b18'
  fn: votingDelay()(uint256)
  args: []
  is: '7200'
  says: votingDelay() reads 7200 through the proxy
  for:
  - what
- id: period
  call: '0xbc26d868c55bb691a1304d5da5a59b0569f50b18'
  fn: votingPeriod()(uint256)
  args: []
  is: '30000'
  says: votingPeriod() reads 30000 through the proxy
  for:
  - what
- id: name
  call: '0xbc26d868c55bb691a1304d5da5a59b0569f50b18'
  fn: name()(string)
  args: []
  is: FirmVoting
  says: name() reads FirmVoting through the proxy
  for:
  - evidence-3
- id: active
  source: '0xa7bfb7036a800914b028df5cd0e4a1b90bde3783'
  file: lib/zeppelin-solidity/contracts/governance/Governor.sol
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: a vote needs the proposal to be Active
  line: 523
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xbc26d868, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig recovers the voter with ECDSA, and castVote is declared beside
    it. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sig/sigp bodies (lines 446-460, 465-492) recover the voter with ECDSA.recover and count the vote for it; castVote/castVoteWithReasonAndParams take _msgSender and count for it (read in source); proxy slot, name, votingDelay 7200, votingPeriod 30000 read by checks. Both halves (signed and direct twin) are checked. Liveness (a proposal being Active) is stated as an open question on a candidate."
  claims: "08544079f47e3e99240cbe7b2bd17cf89fcee1612274b335c2e98981770460b6"
related: []
---

## What happens

castVoteBySig recovers the voter with ECDSA and counts the vote for that address. castVoteWithReasonAndParamsBySig does the same. castVote and castVoteWithReasonAndParams take the voter from _msgSender. votingDelay() reads 7200 and votingPeriod() reads 30000.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa7bfb7036a800914b028df5cd0e4a1b90bde3783#code) recovers the voter with ECDSA and counts the vote for that address.
- [castVote](https://etherscan.io/address/0xa7bfb7036a800914b028df5cd0e4a1b90bde3783#code) takes the voter from _msgSender and counts the vote for that voter.
- [The proxy](https://etherscan.io/address/0xbc26d868c55bb691a1304d5da5a59b0569f50b18#code) answers name() with FirmVoting and holds the implementation address in its EIP-1967 slot.

## Reviewer notes

### Mechanism

sig-body and sigp-body: whole signed functions recover the voter with ECDSA; sig-count and sigp-count: the recovered address is the vote's account. dir-who and dirp-who: the direct functions use _msgSender. no-1271: selector 1626ba7e is absent. active: the vote needs an Active proposal.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- Whether any proposal is Active at the block is not read here: proposal ids are caller inputs and no read lists them (guard in check active).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
