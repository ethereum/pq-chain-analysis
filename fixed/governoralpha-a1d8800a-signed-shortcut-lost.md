---
id: governoralpha-a1d8800a-signed-shortcut-lost
format: 2
title: castVoteBySig recovers its voter with ecrecover
status: candidate
severity: INFORMATIONAL
justification: castVoteBySig has a direct vote call, castVote, beside it; a notice, not a loss.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xa1d8800ae2f4794f2910cfcd835831faae69cea0#code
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
- id: name
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: contract GovernorAlpha {
  says: the contract declaration line
  line: 28
  for:
  - name
- id: hdr-sig
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: function castVoteBySig(
  says: castVoteBySig is declared here
  line: 348
  for:
  - evidence-1
  - justification
  - what
- id: sig-body
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole castVoteBySig body recovers the signer with ecrecover
  lines:
  - 348
  - 385
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: return _castVote(signatory, proposalId, support);
  says: castVoteBySig casts the vote for the recovered address
  line: 384
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - notes
- id: hdr-direct
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: function castVote(uint256 proposalId, bool support)
  says: castVote is declared here
  line: 342
  for:
  - evidence-2
  - justification
  - what
- id: direct-act
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the vote for the caller
  line: 345
  for:
  - evidence-2
  - justification
  - what
- id: guard-active
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: _castVote requires the proposal's state to read Active
  line: 394
  for:
  - notes
- id: guard-voted
  source: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  file: contracts/governance/VELOGovernorAlpha.sol
  has: 'require(receipt.hasVoted == false, "GovernorAlpha::_castVote: voter already voted");'
  says: _castVote refuses a voter who already voted
  line: 397
  for:
  - notes
- id: count
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  fn: proposalCount()(uint256)
  is: 4
  says: proposalCount reads 4
  for:
  - what
- id: state-1
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: state(1) reads 3
  for:
  - what
- id: state-2
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 3
  says: state(2) reads 3
  for:
  - what
- id: state-3
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 3
  says: state(3) reads 3
  for:
  - what
- id: state-4
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 3
  says: state(4) reads 3
  for:
  - what
- id: diff-v28
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  data: '0x4634c61f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c7bdc78e51184e7770d2bc1f6a36eda596a2e487e424bfe1f29c62380599404a853d088e143e6eab89a567d218cea45a77e6b781e08715f1a923048aa7b950021'
  reverts_with: voting is closed
  says: a signature from a throwaway key with v 28 recovers a nonzero address and the call reaches the state guard
    of _castVote
  for:
  - notes
- id: diff-v0
  call: '0xa1d8800ae2f4794f2910cfcd835831faae69cea0'
  data: '0x4634c61f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000007bdc78e51184e7770d2bc1f6a36eda596a2e487e424bfe1f29c62380599404a853d088e143e6eab89a567d218cea45a77e6b781e08715f1a923048aa7b950021'
  reverts_with: invalid signature
  says: the same call with v changed to 0 reverts at the zero-address check of castVoteBySig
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
- who: r-0xa1d8800a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig has a direct vote call, castVote, beside it; a notice, not
    a loss. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover (VELOGovernorAlpha.sol:382) and votes for it; castVote (345) is the direct twin; guard reads and proposals 1-4 state 3 stated, new-proposal question left open."
  claims: "1cfc83faaaac3c57035f4fd553b8eecb334e84d66f234d047b0c6dd9050d78ae"
related: []
---

## What happens

castVoteBySig recovers the voter with ecrecover and casts the vote for the recovered address. castVote casts the vote for the caller. Proposals 1 to 4 read state 3 and proposalCount reads 4.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa1d8800ae2f4794f2910cfcd835831faae69cea0#code) recovers the signer with ecrecover and votes for the recovered address.
- [castVote](https://etherscan.io/address/0xa1d8800ae2f4794f2910cfcd835831faae69cea0#code) votes for the caller, the direct call beside the signed one.

## Reviewer notes

### Mechanism

sig-body reads the whole castVoteBySig body: ecrecover, then sig-act votes for the recovered address. direct-act votes for the caller. guard-active and guard-voted are the guards of the shared vote function; state-1 to state-4 and count are the values read. diff-v28 and diff-v0 differ only in v: with v 28 the call reaches the guard of guard-active, with v 0 it stops at the zero-address check. no-1271 shows the ERC-1271 selector absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the ERC-1271 selector is absent from the runtime code; sig-body is the whole function body.

### Questions

- Whether a new proposal can be created, which depends on the votes of whoever calls propose, was not read; the guards on proposals 1 to 4 read state 3.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
