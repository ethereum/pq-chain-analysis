---
id: governance-1d3fbd4d-signed-shortcut-lost
format: 2
title: Origin DeFi voters with real-code accounts lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; it can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  name: Governance
  project: origin-defi
  code: verified
  code_url: https://etherscan.io/address/0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Tell voters who move their accounts to real code to vote with castVote from that account, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 450
  - 456
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that address's vote
  for:
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 471
  - 488
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig does the same with a reason and params
  for:
  - what
- id: direct
  source: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 410
  - 413
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-direct
  selector: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  fn: castVote(uint256,uint8)
  says: castVote is in the deployed code
  for:
  - action
- id: no1271
  bytecode: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - justification
  - what
- id: no1271oz
  bytecode: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - justification
  - what
- id: name
  call: '0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec'
  fn: name()(string)
  is: Origin DeFi Governance
  says: the contract names itself Origin DeFi Governance on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d3fbd4d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Origin DeFi Governance (verified OpenZeppelin Governor): castVoteBySig and castVoteWithReasonAndParamsBySig
    take the voter only from ECDSA.recover, which reverts on a zero recovery; no ERC-1271 selector in either form;
    no fixed gas. castVote stays open by a direct call. Migration notice under PQ-19, INFORMATIONAL (re-rated from
    the study''s LOW). project origin-defi rests on the verified constructor name. The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governor.sol:450-488 castVote*BySig recover the voter with ECDSA; castVote (410-413) counts _msgSender() directly; no 1271 selectors; name() is Origin DeFi Governance."
  claims: "a66339f0dbc86ea44ec46f8d72dad6ac54d921e0d52565a70a6d17fd422e46f5"
related: []
---

## What happens

Origin DeFi Governance counts a vote cast by the voter's own call or by an ECDSA signature that names the voter. A voter whose account takes real code loses the signed vote, with no other signature check; an EIP-7702 delegation keeps working. A direct call still counts.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1d3fbd4d129ddd2372ea85c5fa00b2682081c9ec#code) recovers the voter from an ECDSA signature; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

Governance (OpenZeppelin Governor 4.6 with Bravo compatibility) exposes castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol lines 443-489): each recovers the voter with ECDSA.recover over an EIP-712 ballot and passes it to _castVote, which counts that address's votes. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 410-438) count _msgSender()'s votes without a signature. Under EIP-8151 a voter whose account has real code no longer recovers, so its signed ballots revert; it keeps the direct calls. Nothing is locked; the contract holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile with all gas; the scanner found no fixed gas constant.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgradeTo.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
