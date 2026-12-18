---
id: nftmarketplacegovernor-564fb612-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose signed votes on this governor
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a voter moves its account to real code; that voter can still vote by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x564fb612139d7615489e2940b7b7b1be706d8725'
  name: NftMarketplaceGovernor
  code: verified
  code_url: https://etherscan.io/address/0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79#code
  proxy_of: '0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac39869cdab12cff26b8b9d5f61208b3f9e4d15c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote from their own address, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 452
  - 466
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 419
  - 422
  has: address voter = _msgSender();
  says: castVote counts the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 171
  - 174
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns nothing is an invalid signature, and recover reverts
  for:
  - justification
  - what
- id: token
  call: '0x564fb612139d7615489e2940b7b7b1be706d8725'
  fn: token()(address)
  args: []
  is: '0xc68718f7ee830ab27b992ab713307e995497ab37'
  says: the proxy is initialized and counts votes of this token
  for:
  - what
- id: timelock
  call: '0x564fb612139d7615489e2940b7b7b1be706d8725'
  fn: timelock()(address)
  args: []
  is: '0x5de898ac9654e540ed1abfd05898507ce14fe001'
  says: proposals execute through this timelock
  for:
  - notes
- id: admin-owner
  call: '0xac39869cdab12cff26b8b9d5f61208b3f9e4d15c'
  fn: owner()(address)
  args: []
  is: '0x5de898ac9654e540ed1abfd05898507ce14fe001'
  says: the timelock owns the proxy's admin contract, so governance can upgrade the governor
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
- who: r-564fb612, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NftMarketplaceGovernor (proxy of 0x00ed3ae7): castVoteBySig takes the voter only from ECDSA recovery,
    beside a direct castVote: PQ-19, INFORMATIONAL. Initialized; its votes token has 1,000,000 tokens of past supply;
    its timelock can upgrade the governor. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter with ECDSA only (GovernorUpgradeable.sol:452-466) and castVote counts msg.sender's votes (419-422); no isValidSignature in source; token, timelock, admin owner read ok"
  claims: "f4d54ac632eea63b07e2258ec4a6ed26856375a07f2e1e54a1f16af70fb6ef59"
related: []
---

## What happens

This governor counts token votes on proposals, and accepts a vote by an ECDSA signature or by a direct call. A voter whose account takes real code gets no signer back, so its signed vote is refused; an EIP-7702 delegation keeps working. Its direct call still counts the same votes.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79#code) recovers the voter with ECDSA and counts its votes.
- [castVote](https://etherscan.io/address/0x00ed3ae7618d7be53a29441c5bbd9ac0358a3e79#code) counts the caller's votes with no signature.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (GovernorUpgradeable, lines 452-499) recover the voter from an EIP-712 ballot with ECDSAUpgradeable.recover and pass it to _castVote, which counts the voter's token votes at the proposal's snapshot. tryRecover (ECDSAUpgradeable line 171-174) returns address(0) when ecrecover returns nothing, and recover then reverts, so under EIP-8151 a voter whose account has real code cannot vote by signature. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 419-447) call _castVote with msg.sender and need no signature. The proxy is initialized at the block: name() answers NftMarketplaceGovernor, token() is 0xc68718f7ee830ab27b992ab713307e995497ab37 and timelock() is 0x5de898ac9654e540ed1abfd05898507ce14fe001, which also owns the proxy's admin contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the governor's source has no isValidSignature call; the signed paths recover with ECDSA only.
- Ruled out: an uninitialized proxy: name(), token() and timelock() answer at the block.
- Ruled out: a fault with nobody migrating: the recovery forwards all gas through the ECDSA library, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
