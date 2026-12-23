---
id: fraxgovernoralpha-3fdb3bd1-signed-shortcut-lost
format: 2
title: Frax voters whose accounts take real code can no longer vote by signature
status: confirmed
severity: INFORMATIONAL
justification: Only voting by signature stops for a voter whose account takes real code; a direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  name: FraxGovernorAlpha
  project: frax-finance
  code: verified
  code_url: https://etherscan.io/address/0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed#code
  copies: 2
  family: 815035b4010f37caec92130ea06aa05e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell veFXS voters to vote with castVote from their own account once their accounts take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: node_modules/openzeppelin-solidity/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover returns the address ecrecover gives, with no ERC-1271 call
  for:
  - justification
  - what
- id: sig-vote
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: src/governor/Governor.sol
  lines:
  - 386
  - 388
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote for the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-vote-fractional
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: src/governor/GovernorCountingFractional.sol
  lines:
  - 252
  - 273
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig counts the vote for the recovered address
  for:
  - what
- id: direct-vote
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: src/governor/Governor.sol
  lines:
  - 362
  - 365
  has: address voter = _msgSender();
  says: castVote counts the vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote-params
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: src/governor/Governor.sol
  lines:
  - 378
  - 381
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParams counts the caller's vote with reason and params, with no signature
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: token
  call: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  fn: token()(address)
  is: '0x6b83c4f3a6729fb7d5e19b720092162df439f567'
  says: voting weight comes from the veFXS voting delegation contract 0x6b83...f567
  for:
  - what
- id: vefxs
  call: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  fn: VE_FXS()(address)
  is: '0xc8418af6358ffdda74e09ca9cc3fe03ca6adc5b0'
  says: the quorum is computed from VE_FXS at 0xc841...c5b0
  for:
  - notes
- id: vefxs-symbol
  call: '0xc8418af6358ffdda74e09ca9cc3fe03ca6adc5b0'
  fn: symbol()(string)
  is: veFXS
  says: VE_FXS is the veFXS token
  for:
  - notes
- id: proposer
  call: '0xa764d3bbf051a1ee72363f4c391bf9bc64c79af7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  is: true
  says: the governor holds PROPOSER_ROLE on its timelock at the block
  for:
  - notes
- id: timelock
  call: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  fn: timelock()(address)
  is: '0xa764d3bbf051a1ee72363f4c391bf9bc64c79af7'
  says: the governor's timelock is 0xa764...9af7
  for:
  - notes
- id: threshold
  call: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  fn: proposalThreshold()(uint256)
  is: '100000000000000000000000'
  says: proposing needs 100,000 veFXS of votes
  for:
  - notes
- id: team
  source: '0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed'
  file: src/FraxGovernorAlpha.sol
  line: 14
  has: '// Frax Finance: https://github.com/FraxFinance'
  says: the verified source names Frax Finance as its author
  for:
  - project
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
- who: r-3fdb3bd1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Frax governor (veFXS): the vote-by-signature functions recover the voter by ECDSA only, with
    no ERC-1271 path; castVote and its variants vote for the caller directly. INFORMATIONAL PQ-19 notice, not LOW.
    The governor still holds PROPOSER_ROLE on its timelock. Team frax-finance from line 14 of the verified source.
    Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig and the fractional BySig path take the voter from ECDSA.recover (ecrecover only, no 1626ba7e); castVote/castVoteWithReasonAndParams take _msgSender into the same _castVote"
  claims: "960451c0f9441d7b9faf9696071b2ac662493f72251807d8163dd8bb658a2ed0"
related: []
---

## What happens

This Frax governor counts veFXS voting power cast by a direct call or by an ECDSA signature that anyone submits. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x3fdb3bd1ab409f0cbb2c4d919b2205ac881b99ed#code) takes the voter from ECDSA.recover; castVote takes the caller.

## Reviewer notes

### Mechanism

FraxGovernorAlpha is a fork of OpenZeppelin Governor with fractional counting, late-quorum extension and a TimelockController executor. castVoteBySig (Governor.sol line 386-387) and castVoteWithReasonAndParamsBySig (GovernorCountingFractional.sol lines 252-286, reached through FraxGovernorBase and FraxGovernorAlpha overrides) take the voter from OpenZeppelin 4.9 ECDSA.recover, which calls ecrecover only (ECDSA.sol line 139); there is no ERC-1271 path. castVote, castVoteWithReason and castVoteWithReasonAndParams (Governor.sol lines 362-381) take the voter from msg.sender and reach the same _castVote. Voting weight comes from token(), the veFXS voting delegation contract 0x6b83...f567; the quorum uses VE_FXS 0xc841...c5b0 (symbol veFXS). Under EIP-8151 a voter whose account has real code recovers nothing, so only the signed path is lost. At the block the governor holds PROPOSER_ROLE on its timelock 0xa764...9af7 (minimum delay 86,400 s), and proposals stay open to anyone with 100,000 veFXS of votes, so the signed path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first check for voters with code: the vote functions use ECDSA.recover only (ECDSA.sol line 139) and the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a proxy: the tool read no proxy and upgradeable no; the governance setters (voting delay blocks, voting delegation, short-circuit numerator) are onlyGovernance and do not touch the signature check.
- Ruled out: a path closed for good: the governor is the timelock's proposer at the block and propose() is open to any holder above the proposal threshold.
- Ruled out: a signature another party already holds and acted on: a vote signature is used once by whoever submits it, and the voter can cast the same vote directly, so this is a notice, not a rated finding.
- Ruled out: delegateBySig or locking on the veFXS contracts: those are other contracts, not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
