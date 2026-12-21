---
id: opcgovernor-43edf7e0-signed-shortcut-lost
format: 2
title: Signed votes stop for voters whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed vote recovers an ECDSA address and the ERC-1271 selector is absent; the voter's direct vote
  call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  name: OPCGovernor
  code: verified
  code_url: https://etherscan.io/address/0x43edf7e0e2694cdf278b0463459cc138600ba6bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-src
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: contracts/Governor.sol
  line: 25
  has: contract OPCGovernor is Governor
  says: the contract is declared OPCGovernor
  for:
  - name
- id: name-call
  call: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  fn: name()(string)
  is: OPCGovernor
  says: name() returns OPCGovernor
  for:
  - name
- id: sig-header
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 446
  has: function castVoteBySig(
  says: the signed vote function header
  for:
  - evidence-1
  - justification
  - what
- id: sig-body
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: the whole signed function recovers the voter with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 459
  has: return _castVote(proposalId, voter, support, "");
  says: the recovered voter is passed to _castVote
  for:
  - evidence-1
  - what
- id: twin-header
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 413
  has: function castVote(
  says: the direct vote function header
  for:
  - evidence-2
  - justification
  - what
- id: twin-voter
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 414
  has: address voter = _msgSender();
  says: the direct vote takes the caller as voter
  for:
  - evidence-2
  - what
- id: twin-act
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 415
  has: return _castVote(proposalId, voter, support, "");
  says: the caller is passed to _castVote
  for:
  - evidence-2
  - justification
  - what
- id: active
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 523
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: _castVote requires the Active state
  for:
  - what
- id: no1271
  bytecode: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector bytes are absent from the runtime code
  for:
  - justification
  - what
- id: sig2-header
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 465
  has: function castVoteWithReasonAndParamsBySig(
  says: a second signed vote function header
  for:
  - notes
- id: sig2-body
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 492
  has: address voter = ECDSA.recover(
  says: the whole second signed function recovers the voter with ECDSA.recover
  for:
  - notes
- id: twin2-header
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 433
  has: function castVoteWithReasonAndParams(
  says: its direct twin header
  for:
  - notes
- id: twin2-voter
  source: '0x43edf7e0e2694cdf278b0463459cc138600ba6bf'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 439
  has: address voter = _msgSender();
  says: the direct twin takes the caller as voter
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
- who: r-0x43edf7e0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed vote recovers an ECDSA address and the ERC-1271 selector is absent;
    the voter''s direct vote call is declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (Governor.sol:446-460) recovers the voter with ECDSA.recover; its direct twin castVote (413-415) passes _msgSender() to the same _castVote; 1626ba7e absent from runtime code."
  claims: "bd146f63bff0cb41f59ce5ffccb2ce74b3adc085eeced55b48635ee3a9eb7d66"
related: []
---

## What happens

castVoteBySig recovers the voter from an ECDSA signature and casts that address's vote. castVote casts the caller's vote. The ERC-1271 selector is absent from the runtime code. A cast vote needs its proposal to be in the Active state.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x43edf7e0e2694cdf278b0463459cc138600ba6bf#code) recovers the voter with ECDSA.recover and passes that address to _castVote.
- [castVote](https://etherscan.io/address/0x43edf7e0e2694cdf278b0463459cc138600ba6bf#code) takes the voter from _msgSender() and passes it to _castVote.

## Reviewer notes

### Mechanism

sig-header and sig-body show castVoteBySig recovering its voter with ECDSA.recover; sig-act passes it to _castVote. twin-header, twin-voter and twin-act show castVote passing _msgSender() to the same _castVote. no1271 shows the selector absent. active shows the Active-state requirement in _castVote.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the selector absent from the runtime code.
- Ruled out: A second signed vote function (sig2-header, sig2-body) recovers its voter the same way; its direct twin is twin2-header, twin2-voter. The card names castVoteBySig.

### Questions

- Whether any proposal is in the Active state at the block is a caller input (a proposal id) and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
