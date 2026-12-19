---
id: unicorngovernor-8baed26c-signed-shortcut-lost
format: 2
title: Unicorn governor voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter with real code still votes by calling castVote directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8baed26c83ab539ed22946bb37c32b3711b5fc55'
  name: UnicornGovernor
  code: verified
  code_url: https://etherscan.io/address/0x737c32545cf7b68baabedafd4325cd0527e29c5a#code
  proxy_of: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70e983a8303f73cd7af87e91d528b7074dfade6e'
value:
  usd: 18
  basis: held
activity: {}
impact: liveness
action: Have voters who move their accounts to real code vote by calling castVote directly.
evidence_level: source
checks:
- id: bysig
  source: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/governance/GovernorUpgradeable.sol'
  lines:
  - 452
  - 466
  has: address voter = ECDSAUpgradeable.recover(
  says: the signed vote recovers the voter with ECDSA and counts its vote
  for:
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/governance/GovernorUpgradeable.sol'
  line: 480
  has: address voter = ECDSAUpgradeable.recover(
  says: the extended signed vote does the same
  for:
  - what
- id: direct
  source: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/governance/GovernorUpgradeable.sol'
  lines:
  - 419
  - 422
  has: address voter = _msgSender();
  says: castVote counts the caller's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: propose
  source: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/governance/GovernorUpgradeable.sol'
  line: 258
  has: getVotes(_msgSender(), block.number - 1) >= proposalThreshold()
  says: proposing needs votes at or above the threshold
  for:
  - what
- id: threshold
  call: '0x8baed26c83ab539ed22946bb37c32b3711b5fc55'
  fn: proposalThreshold()(uint256)
  is: '1000000000000000000'
  says: the proposal threshold is one whole token
  for:
  - what
- id: token
  call: '0x8baed26c83ab539ed22946bb37c32b3711b5fc55'
  fn: token()(address)
  is: '0x03c2fe1f10b8f4a96237458e31a7b1a9babc7588'
  says: votes come from 0x03c2fe1f
  for:
  - what
- id: supply
  call: '0x03c2fe1f10b8f4a96237458e31a7b1a9babc7588'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vote token has no supply
  for:
  - what
- id: tokowner
  call: '0x03c2fe1f10b8f4a96237458e31a7b1a9babc7588'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the vote token has no owner
  for:
  - what
- id: mint
  source: '0x03c2fe1f10b8f4a96237458e31a7b1a9babc7588'
  file: contract-617a21cc3c.sol
  line: 45
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: only the token's owner can mint
  for:
  - what
- id: tokinit
  storage: '0x03c2fe1f10b8f4a96237458e31a7b1a9babc7588'
  slot: '0x0'
  is: '0x00000000000000000000000000000000000000000000000000000000000000ff'
  says: the token's initializers are disabled, so no owner can be set
  for:
  - what
- id: upgrade
  source: '0x737c32545cf7b68baabedafd4325cd0527e29c5a'
  file: contract-a5e22c8165.sol
  lines:
  - 29
  - 33
  has: onlyOwner
  says: the governor's owner can upgrade it
  for:
  - what
- id: owner
  call: '0x8baed26c83ab539ed22946bb37c32b3711b5fc55'
  fn: owner()(address)
  is: '0x70e983a8303f73cd7af87e91d528b7074dfade6e'
  says: the governor's owner
  for:
  - what
- id: ownercode
  code: '0x70e983a8303f73cd7af87e91d528b7074dfade6e'
  is: empty
  says: the owner is a plain account
  for:
  - what
- id: ownernonce
  nonce: '0x70e983a8303f73cd7af87e91d528b7074dfade6e'
  min: 1564
  says: the owner account has sent transactions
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
- who: r46-8baed26c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UnicornGovernor proxy (copy in use of 0x737c3254): castVoteBySig is ECDSA-only, castVote direct;
    dormant (vote token has no supply), the live owner can upgrade. PQ-19, INFORMATIONAL. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ECDSA only, castVote direct; vote token has no supply; owner live and can upgrade"
  claims: "f4de822463e79b99dacaef6324ca71308285924e65a40c26befe29945421a2a0"
related: []
---

## What happens

This governor counts a vote from the voter's own call or from its ECDSA signature relayed by anyone. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps both. It is dormant: its vote token has no supply and no owner, so nobody proposes; its owner can upgrade it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x737c32545cf7b68baabedafd4325cd0527e29c5a#code) takes the voter from ECDSA recovery; castVote takes msg.sender.

## Reviewer notes

### Mechanism

The proxy runs UnicornGovernor (OpenZeppelin GovernorUpgradeable 4.7.3). castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeable.sol lines 452-466, 471-498) recover the voter with ECDSAUpgradeable.recover and count its vote; castVote (lines 419-422) counts msg.sender's vote. _castVote requires an Active proposal (line 529); propose requires getVotes of the proposer at or above proposalThreshold, 1e18 here (line 258). The governor's token() is 0x03c2fe1f..., the UnicornToken implementation itself: its initializers are disabled (slot 0 is 0xff), totalSupply is 0 and owner() is zero, and mint is onlyOwner, so no votes exist and nobody can propose at the block. The governor's owner, an EOA with 1,564 transactions, can upgrade it (_authorizeUpgrade is onlyOwner), which could restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: both signed votes use ECDSAUpgradeable.recover only (lines 459, 480).
- Ruled out: path closed for good: the governor's owner is a live EOA and can upgrade the governor, so the card keeps the finding and states the dormancy.
- Ruled out: copies: the implementation 0x737c3254 was removed as never used on its own; no other proxy of it is known to this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
