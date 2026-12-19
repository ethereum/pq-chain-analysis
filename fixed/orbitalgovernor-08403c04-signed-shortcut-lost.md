---
id: orbitalgovernor-08403c04-signed-shortcut-lost
format: 2
title: Orbital Governor voters lose castVoteBySig once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot stops, and only for a voter whose account takes real code; castVote keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  name: OrbitalGovernor
  code: verified
  code_url: https://etherscan.io/address/0x08403c04fd7163e59a71dd237a4ea33d8a9f821b#code
  copies: 2
  family: 2cf8e314d372c0edfafd9b40f795790b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters to cast ballots directly with castVote before moving their accounts to real code; the signed
  ballot stops for them.
evidence_level: source
checks:
- id: code
  code: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  is: contract
  bytes: 14164
  says: the governor's 14,164-byte code runs at this address
  for:
  - notes
- id: gov-decl
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  line: 4457
  has: contract OrbitalGovernor is Governor, GovernorSettings, GovernorCountingSimple, GovernorVotes, GovernorVotesQuorumFraction,
    GovernorTimelockControl {
  says: the verified contract is an OpenZeppelin Governor
  for:
  - what
- id: sig-entry
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  line: 3781
  has: function castVoteBySig(
  says: castVoteBySig is a signed ballot entry point of this governor
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 3788
  - 3794
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from the signature and casts the vote for that address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-ext
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 3809
  - 3826
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig also recovers the voter and casts the vote for that address
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 3748
  - 3750
  has: address voter = _msgSender();
  says: castVote counts the ballot from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-zero
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 2043
  - 2046
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: a zero answer from ecrecover is treated as an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-reverts
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 2055
  - 2064
  has: tryRecover(hash, v, r, s); _throwError(error);
  says: ECDSA.recover throws when the recovery returns an error
  for:
  - what
- id: bad-sig
  call: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  args:
  - 0
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: castVoteBySig reverts when the recovery yields no signer
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
- id: no-1271-legacy
  bytecode: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty output for an account with real code and still recovers a 7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: token
  call: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  fn: token()(address)
  is: '0xf77b59a2fd8ea0ded3ee72a2942c298de8a3e802'
  says: the governor's voting token is 0xF77B59a2Fd8eA0dED3eE72A2942C298De8A3e802
  for:
  - notes
- id: timelock
  call: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  fn: timelock()(address)
  is: '0x2438e7f4dc06e8718b7ce759433f2b5aa002bea4'
  says: the governor's timelock is 0x2438E7f4dC06e8718b7ce759433f2b5AA002BEa4
  for:
  - notes
- id: timelock-code
  code: '0x2438e7f4dc06e8718b7ce759433f2b5aa002bea4'
  is: empty
  says: the timelock address has no code at the block
  for:
  - what
- id: queue
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  line: 4033
  has: _timelock.getMinDelay();
  says: queue reads the minimum delay from the timelock contract
  for:
  - what
- id: token-name
  call: '0xf77b59a2fd8ea0ded3ee72a2942c298de8a3e802'
  fn: name()(string)
  is: Orbital Epic
  says: the voting token is named Orbital Epic
  for:
  - notes
- id: token-symbol
  call: '0xf77b59a2fd8ea0ded3ee72a2942c298de8a3e802'
  fn: symbol()(string)
  is: EPIC
  says: the voting token's symbol is EPIC
  for:
  - notes
- id: supply
  call: '0xf77b59a2fd8ea0ded3ee72a2942c298de8a3e802'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the voting token's supply is 1e27 at the block
  for:
  - notes
- id: threshold
  call: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  fn: proposalThreshold()(uint256)
  is: '1000000000000000000000'
  says: proposing needs 1,000 EPIC in votes
  for:
  - notes
- id: propose
  source: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  file: OrbitalGovernor.sol
  lines:
  - 3580
  - 3589
  has: getVotes(_msgSender(), block.number - 1) >= proposalThreshold()
  says: propose is open to any caller whose votes reach the threshold
  for:
  - notes
- id: getvotes
  call: '0x08403c04fd7163e59a71dd237a4ea33d8a9f821b'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 26438998
  is: '0'
  says: the governor reads voting weight from the token's getPastVotes at the block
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
- who: r-08403c04, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: OrbitalGovernor castVoteBySig/castVoteWithReasonAndParamsBySig recover
    voter with ECDSA and revert on zero, direct castVote stays open; dormant at block (timelock has no code) but
    voting open with token supply 1e27'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; OrbitalGovernor castVoteBySig and castVoteWithReasonAndParamsBySig recover voter with ECDSA and revert on zero recovery, direct castVote stays open; timelock has no code and token supply 1e27."
  claims: "139fee9208bacdb2a645c933edc6e51565248c649f080eb12f95b82fd572ae76"
related: []
---

## What happens

This governor lets a voter vote with an ECDSA signature that names the voter. An account with real code loses the signed ballot; an EIP-7702 delegation still recovers. castVote, a direct call, still counts the same ballot. It is dormant: its timelock has no code, so nothing it passes can be queued.

## Evidence

- [OrbitalGovernor.sol](https://etherscan.io/address/0x08403c04fd7163e59a71dd237a4ea33d8a9f821b#code) recovers the voter from the ballot signature with ECDSA and casts the vote for that address.
- [OrbitalGovernor.sol](https://etherscan.io/address/0x08403c04fd7163e59a71dd237a4ea33d8a9f821b#code) casts a ballot from the caller with no signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing for an account with real code; a 7702 delegation still recovers.

## Reviewer notes

### Mechanism

OrbitalGovernor is an OpenZeppelin Governor. castVoteBySig (OrbitalGovernor.sol lines 3781-3795) hashes the EIP-712 ballot and recovers the voter with ECDSA.recover at line 3788, then calls _castVote for that address; castVoteWithReasonAndParamsBySig (lines 3800-3827) does the same at line 3809. ECDSA.tryRecover (lines 2020-2049) calls the ecrecover precompile at line 2043 and treats address(0) as InvalidSignature; recover (lines 2055-2064) throws on that error, so a ballot whose recovery returns nothing reverts with 'ECDSA: invalid signature'. Under EIP-8151 the precompile returns empty output when the recovered account's raw code is neither empty nor a 7702 delegation indicator, so a voter whose account has real code cannot use the signed ballot. The direct functions castVote (lines 3748-3751), castVoteWithReason (3756-3763) and castVoteWithReasonAndParams (3768-3776) take _msgSender() and call the same _castVote, so a direct call still counts. State at the block: token() is 0xF77B59a2Fd8eA0dED3eE72A2942C298De8A3e802 (Orbital Epic, EPIC, supply 1e27); timelock() is 0x2438E7f4dC06e8718b7ce759433f2b5AA002BEa4, which has no code at the block, so queue() (line 4033, _timelock.getMinDelay()) cannot reach a TimelockController and proposals cannot be queued. proposalThreshold is 1,000 EPIC; propose needs only getVotes(msg.sender) at the previous block (lines 3580-3589).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the voter is the ECDSA recovery (lines 3788-3794), and both ERC-1271 selectors (0x1626ba7e and 0x20c13b0b) are absent from the runtime code.
- Ruled out: a missing direct path: castVote (lines 3748-3751), castVoteWithReason (3756-3763) and castVoteWithReasonAndParams (3768-3776) count the same ballot from _msgSender().
- Ruled out: a closed voting path: propose needs only votes at the previous block (lines 3580-3589), the token has a 1e27 supply and answers getPastVotes, and no pause or owner gate appears on the voting functions.
- Ruled out: an unused implementation: this address runs its own governor state (token() and timelock() answer) and its own 14,164-byte code, not implementation code behind proxies.
- Ruled out: a fault usable today: the signed ballot only casts the signer's own vote and moves no funds.
- Ruled out: the timelock: timelock() is 0x2438E7f4dC06e8718b7ce759433f2b5AA002BEa4, which has no code at the block, so queue() cannot read getMinDelay() and proposals cannot be queued; the voting path does not call it.
- Ruled out: other copies: the header counts 2 addresses running this code; this card is about this address only.
- Ruled out: a replay or a fixed gas amount: the source calls ecrecover at line 2043 with no gas cap, and the dossier has no scan or replay leads for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
