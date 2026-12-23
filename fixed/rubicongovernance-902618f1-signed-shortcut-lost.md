---
id: rubicongovernance-902618f1-signed-shortcut-lost
format: 2
title: RubiconGovernance signed votes stop for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed way, and only by moving its account to real code; submitVote still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  name: RubiconGovernance
  code: verified
  code_url: https://etherscan.io/address/0x902618f10bf52cfdc19e89de5fb6c107c0ccc935#code
  copies: 2
  family: c595c407471820703185d39ac064c14c
  upgradeable: 'no'
  admin: '0x86df6e29ee8494c389dffdfb7ce2ce2a62b41bb4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to call submitVote directly once their account takes real code; the signed vote stops working
  for them.
evidence_level: source
checks:
- id: code-here
  code: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  is: contract
  bytes: 13900
  says: the address runs its own 13,900 bytes of governance code
  for:
  - notes
- id: name-line
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  line: 26
  has: contract RubiconGovernance is Ownable, IRubiconGovernance {
  says: the verified source names the contract RubiconGovernance
  for:
  - name
- id: bysig-fn
  selector: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  fn: submitVoteBySignature(uint256,bool,uint8,bytes32,bytes32)
  says: the deployed code has the signed-vote entry point
  for:
  - what
- id: bysig-body
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  line: 265
  has: function submitVoteBySignature(
  says: the signed vote is defined here
  for:
  - what
- id: recover
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  line: 288
  has: address signer = ecrecover(digest, v, r, s);
  says: the signed vote recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  line: 289
  has: require(signer != address(0), "INVALID_SIGNATURE");
  says: the recovered signer must be non-zero, so a code account's failed recovery reverts
  for:
  - action
  - justification
  - what
- id: counts
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  lines:
  - 519
  - 520
  has: getVotingPowerAt(voter, proposal.startBlock)
  says: the recovered signer's own voting power is counted
  for:
  - evidence-1
  - what
- id: direct-fn
  selector: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  fn: submitVote(uint256,bool)
  says: the deployed code has a direct vote
  for:
  - what
- id: direct-body
  source: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  file: contracts/governance/governance/RubiconGovernance.sol
  line: 253
  has: function submitVote(uint256 proposalId, bool support) external override {
  says: submitVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x902618f10bf52cfdc19e89de5fb6c107c0ccc935'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-902618f1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RubiconGovernance (AaveGovernanceV2 fork): submitVoteBySignature (RubiconGovernance.sol line 265)
    builds the EIP-712 digest from DOMAIN_TYPEHASH, NAME, the chain id and the contract address, recovers the signer
    with ecrecover (line 288) and requires a non-zero signer (line 289), then counts that signer''s voting power
    (lines 519-520); submitVote (line 253) casts msg.sender''s own vote. PQ-19, INFORMATIONAL (the row was LOW):
    a voter whose account takes real code loses the signed vote, submitVote keeps working, so nothing is locked.
    The refuter agreed with no objection; it noted the two function-body checks cite the declaration lines, which
    it read itself.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "263c2486a08c4369f1d8e2612b8832209c6870abf8cde9835a95203bb623f717"
related: []
---

## What happens

RubiconGovernance lets a voter vote by ECDSA signature or by a direct call. The signed vote recovers the signer with ecrecover and counts that signer's voting power. A voter whose account takes real code loses the signed vote; submitVote keeps working.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0x902618f10bf52cfdc19e89de5fb6c107c0ccc935#code) recovers the signer with ecrecover and counts that signer's votes.
- [submitVote](https://etherscan.io/address/0x902618f10bf52cfdc19e89de5fb6c107c0ccc935#code) casts the caller's own vote with no signature.

## Reviewer notes

### Mechanism

submitVoteBySignature (RubiconGovernance.sol line 265) builds the EIP-712 digest from DOMAIN_TYPEHASH, NAME, the chain id and the contract address, recovers the signer with ecrecover (line 288) and requires a non-zero signer (line 289), then _submitVote counts that signer's voting power (lines 519-520). submitVote (line 253) casts msg.sender's own vote with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the recovered address is used as the voter, not compared with a stored key.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A signature another party holds and the contract checks later: the signature is spent in the same call, and a second vote from the same voter reverts (line 517).
- Ruled out: Another signed function: no other function in the source recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
