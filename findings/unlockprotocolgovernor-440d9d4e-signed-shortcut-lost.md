---
id: unlockprotocolgovernor-440d9d4e-signed-shortcut-lost
format: 2
title: Unlock voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code still votes by calling castVote itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x440d9d4e66d39bb28fb58729cb4d3ead2a595591'
  name: UnlockProtocolGovernor
  project: unlock-protocol
  code: verified
  code_url: https://etherscan.io/address/0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87#code
  proxy_of: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  copies: 2
  family: da6af3404ac56c54e60f955dafb4c6e4
  upgradeable: 'yes'
  admin: '0xa2d9bc1ffc560cc6f21ac09e317a3186ac1b1db8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell Unlock voters that once their accounts take real code they must vote here by calling castVote themselves.
evidence_level: source
checks:
- id: bysig
  source: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 502
  - 516
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig counts the vote of the address recovered from the ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysigx
  source: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 521
  - 548
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteWithReasonAndParamsBySig also counts the vote of the recovered address
  for:
  - what
- id: direct
  source: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 469
  - 472
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable.recover calls ecrecover and asks the signer nothing else
  for:
  - what
- id: initname
  source: '0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  file: contracts/UnlockProtocolGovernor.sol
  line: 29
  has: __Governor_init("Unlock Protocol Governor");
  says: the verified implementation names itself Unlock Protocol Governor
  for:
  - project
  - what
- id: name
  call: '0x440d9d4e66d39bb28fb58729cb4d3ead2a595591'
  fn: name()(string)
  is: Unlock Protocol Governor
  says: the proxy is initialized as Unlock Protocol Governor
  for:
  - what
- id: timelock
  call: '0x440d9d4e66d39bb28fb58729cb4d3ead2a595591'
  fn: timelock()(address)
  is: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  says: the timelock this governor schedules its proposals on
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-440d9d4e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unlock Protocol Governor proxy: signed votes are ECDSA only, beside castVote for the caller;
    initialized at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed votes take the voter from ECDSA.recover, castVote the caller (bysig, direct, ecdsa); initialized (name); team from the init line (initname)"
  claims: "ef75ac4b62e01009b7c4a364c0fb02d2a4e103b60674d37441ba5339bff7f280"
related: []
---

## What happens

Unlock Protocol's governor counts a vote from the voter's own call or from its ECDSA signature sent by anyone. A voter whose account takes real code loses only the signed vote; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87#code) takes the voter from ECDSA.recover; castVote takes the caller.

## Reviewer notes

### Mechanism

The proxy runs UnlockProtocolGovernor (OpenZeppelin Governor 4.9.1 upgradeable with timelock control). castVoteBySig (GovernorUpgradeable.sol lines 502-516) and castVoteWithReasonAndParamsBySig (lines 521-548) recover the voter from an EIP-712 ballot with ECDSAUpgradeable.recover, which calls ecrecover only (ECDSAUpgradeable.sol line 139), and pass that voter to _castVote. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 469-497) pass the caller to the same _castVote, whose only guards are that the proposal is Active and that the voter has not voted yet. At the block the proxy is initialized as Unlock Protocol Governor and schedules on timelock 0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b. Under EIP-8151 a voter whose account has real code no longer recovers, so it loses only the signed paths and keeps the direct ones.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: no isValidSignature or SignatureChecker appears in the implementation's source.
- Ruled out: a rated issue: ECDSAUpgradeable.recover forwards all gas to the precompile, and the dossier lists no replay of this code.
- Ruled out: a locked asset: voting moves no funds, and the direct castVote path stays open to every voter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
