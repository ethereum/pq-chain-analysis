---
id: conjuregovernoralpha-47730bc2-signed-shortcut-lost
format: 2
title: Votes by signature stop for voters whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: castVoteBySig recovers the voter with ecrecover and the code has no ERC-1271 selector; castVote is
  the direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  name: ConjureGovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x47730bc2b52b9611ab9819776f41e6189d849acc#code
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
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  line: 8
  has: contract ConjureGovernorAlpha {
  says: the contract is named ConjureGovernorAlpha
  for:
  - name
- id: sig-header
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  line: 426
  has: function castVoteBySig(
  says: castVoteBySig is declared here
  for:
  - justification
  - what
- id: sig-body
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  lines:
  - 426
  - 453
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole castVoteBySig body recovers the signatory with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  line: 452
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address is the voter whose vote is cast
  for:
  - evidence-1
  - justification
  - what
- id: twin-header
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  line: 422
  has: function castVote(
  says: castVote is declared here
  for:
  - justification
  - what
- id: twin-body
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  lines:
  - 422
  - 424
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the vote for the caller
  for:
  - evidence-2
  - justification
  - what
- id: guards
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  lines:
  - 455
  - 483
  has: state(proposalId) == ProposalState.Active
  says: the internal vote function requires the proposal state to be Active and the voter not to have voted
  for:
  - notes
- id: no1271
  bytecode: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  has: 1626ba7e
  absent: true
  says: the contract's code does not contain the ERC-1271 selector
  for:
  - justification
- id: count
  call: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  fn: proposalCount()(uint256)
  is: '0'
  says: proposalCount reads 0
  for:
  - what
- id: state-line
  source: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  file: contracts/ConjureGovernorAlpha.sol
  line: 394
  has: proposalCount >= proposalId && proposalId > 0,
  says: state requires proposalCount to be at least the proposal id
  for:
  - what
- id: diff-valid
  call: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '27'
  - '0xe1e666d2f9630761e876f16cf25521b12e0ed788ccc42a227b8b4dbd72ed17c5'
  - '0x65c5af9964ecb3a56c7343b85fbf9a667f1b42d606c134fdc52302c2d4f5200f'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a valid signature for proposal 1 gets past the signature line and reverts at the proposal-id line
  for:
  - what
- id: diff-bad
  call: '0x47730bc2b52b9611ab9819776f41e6189d849acc'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  - '0x65c5af9964ecb3a56c7343b85fbf9a667f1b42d606c134fdc52302c2d4f5200f'
  reverts_with: 'GovernorAlpha::castVoteBySig: invalid signature'
  says: the same call with a changed r reverts at the signature line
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
- who: r-0x47730bc2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig recovers the voter with ecrecover and the code has no ERC-1271
    selector; castVote is the direct call. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (sol:426-452) recovers with ecrecover and votes for signatory, no 1271 selector; castVote (422-424) votes msg.sender; proposalCount 0 and the two reverts state the path's state."
  claims: "33408cd099f682a6b58b4ff8f38fb7e979ce1aa6e1e3fc5d2b78d8613dbd5b32"
related: []
---

## What happens

castVoteBySig recovers the voter with ecrecover and casts that account's vote. castVote casts the vote for the caller. proposalCount reads 0, and castVoteBySig with a valid signature for proposal 1 reverts with the invalid proposal id message.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x47730bc2b52b9611ab9819776f41e6189d849acc#code) recovers the signer with ecrecover and casts that account's vote.
- [castVote](https://etherscan.io/address/0x47730bc2b52b9611ab9819776f41e6189d849acc#code) casts the vote for msg.sender.

## Reviewer notes

### Mechanism

sig-body: castVoteBySig computes a digest, recovers an address with ecrecover and sig-act passes that address to the internal vote function. twin-body: castVote passes msg.sender to the same function. guards shows the internal function's vote-state and already-voted lines. no1271: the contract's code does not contain the ERC-1271 selector. count/state-line/diff-valid/diff-bad: no proposal exists at the block, so castVoteBySig reaches the proposal-id line and reverts there for a valid signature, and reverts at its own signature line for a bad one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 shows the code does not contain the ERC-1271 selector, so no ERC-1271 path for signers with code was found.
- Ruled out: diff-valid and diff-bad differ in the r value only: a valid signature gets past the signature line, a bad one does not.

### Questions

- Whether any account holds enough votes to create a proposal, so that a vote could be cast, is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
