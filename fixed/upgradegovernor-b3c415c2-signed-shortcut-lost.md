---
id: upgradegovernor-b3c415c2-signed-shortcut-lost
format: 2
title: Kroma council voters with real code lose the signed vote, keep castVote
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: the direct vote stays open to every council member.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3c415c2aad428d5570208e1772cb68e7d06a537'
  name: UpgradeGovernor
  code: verified
  code_url: https://etherscan.io/address/0x64f8f4eb207d51f74caf6db644bf710ad86989b3#code
  proxy_of: '0x64f8f4eb207d51f74caf6db644bf710ad86989b3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x665c23a5722b6a237fa6be2b49c0a94504db1edd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have council members who move their accounts to real code vote by calling castVote directly.
evidence_level: source
checks:
- id: bysig
  source: '0x64f8f4eb207d51f74caf6db644bf710ad86989b3'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol
  has: address voter = ECDSAUpgradeable.recover(
  says: the signed vote recovers the voter with ECDSA
  lines:
  - 509
  - 515
  for:
  - evidence-1
  - what
- id: bysig2
  source: '0x64f8f4eb207d51f74caf6db644bf710ad86989b3'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol
  has: address voter = ECDSAUpgradeable.recover(
  says: the extended signed vote does the same
  line: 530
  for:
  - what
- id: direct
  source: '0x64f8f4eb207d51f74caf6db644bf710ad86989b3'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol
  has: address voter = _msgSender();
  says: castVote counts the caller's vote
  lines:
  - 469
  - 471
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token
  call: '0xb3c415c2aad428d5570208e1772cb68e7d06a537'
  fn: token()(address)
  is: '0xe4d08346609055c091d3deecdaad3bf83119b08c'
  says: votes come from the Security Council token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3c415c2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kroma council voters with real code lose the signed vote, keep castVote. Kroma''s upgrade governor
    counts a Security Council token holder''s vote from its own call (castVote) or from its ECDSA signature relayed
    by anyone. A member whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702
    delegation keeps both. Have council members who move their accounts to real code vote by calling castVote directly.
    INFORMATIONAL PQ-19 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Kroma's upgrade governor counts a Security Council token holder's vote from its own call (castVote) or from its ECDSA signature relayed by anyone. A member whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x64f8f4eb207d51f74caf6db644bf710ad86989b3#code) takes the voter from ECDSA recovery; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeable.sol lines 502-516, 521-546) recover the voter with ECDSAUpgradeable.recover and count its vote; castVote (lines 469-472) counts msg.sender's vote. UpgradeGovernor overrides neither. Votes come from the Security Council token 0xe4d0...b08c, which has 10 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: both signed votes use ECDSAUpgradeable.recover only (lines 509, 530).

### Questions

- When was the last VoteCast log (topic 0xb8e138887d0aa13bab447e82de9d5c1777041ecd21ca36ba824ff1e6c07ddda4) from 0xb3c415c2aad428d5570208e1772cb68e7d06a537 before block 26,438,999? Kroma is archived on L2BEAT; the card does not yet say whether the governor is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
