---
id: securitycounciltoken-e4d08346-signed-shortcut-lost
format: 2
title: Kroma council members with real code lose signed delegation, keep delegate
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: delegate stays open to every member by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4d08346609055c091d3deecdaad3bf83119b08c'
  name: SecurityCouncilToken
  code: verified
  code_url: https://etherscan.io/address/0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c#code
  proxy_of: '0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x665c23a5722b6a237fa6be2b49c0a94504db1edd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have members who move their accounts to real code delegate by calling delegate directly.
evidence_level: source
checks:
- id: bysig
  source: '0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  has: _delegate(signer, delegatee);
  says: the signed delegation moves the recovered signer's votes
  lines:
  - 143
  - 150
  for:
  - evidence-1
  - what
- id: direct
  source: '0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes
  lines:
  - 126
  - 128
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c'
  file: contracts/universal/KromaSoulBoundERC721.sol
  has: _delegate(to, to);
  says: minting delegates the vote to the holder
  line: 109
  for:
  - what
- id: supply
  call: '0xe4d08346609055c091d3deecdaad3bf83119b08c'
  fn: totalSupply()(uint256)
  is: 10
  says: 10 council tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4d08346, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kroma council members with real code lose signed delegation, keep delegate. The Security Council
    token (10 soulbound votes) lets a member delegate by its own call or by an ECDSA signature anyone relays; minting
    delegates each vote to its holder. A member whose account takes real code loses the signed delegation and keeps
    the direct one; an EIP-7702 delegation keeps both. Have members who move their accounts to real code delegate
    by calling delegate directly. INFORMATIONAL PQ-19 (candidate), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
related: []
---

## What happens

The Security Council token (10 soulbound votes) lets a member delegate by its own call or by an ECDSA signature anyone relays; minting delegates each vote to its holder. A member whose account takes real code loses the signed delegation and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x108edc4df0b9b04dce9f6ffbd65dd9895562c14c#code) takes the delegator from ECDSA recovery; delegate takes msg.sender.

## Reviewer notes

### Mechanism

delegateBySig (VotesUpgradeable.sol lines 134-151) recovers the delegator with ECDSAUpgradeable.recover and moves its votes; delegate (lines 126-129) moves msg.sender's votes. safeMint (KromaSoulBoundERC721.sol line 109) delegates each new token's vote to its holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: delegateBySig uses ECDSAUpgradeable.recover only (line 143).

### Questions

- When was the last DelegateChanged log (topic 0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f) from 0xe4d08346609055c091d3deecdaad3bf83119b08c before block 26,438,999, and did any come from delegateBySig rather than minting?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
