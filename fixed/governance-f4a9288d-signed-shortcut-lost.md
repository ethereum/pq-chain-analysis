---
id: governance-f4a9288d-signed-shortcut-lost
format: 2
title: eusdRSR voters lose signed ballots once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only voters who move their accounts to real code lose signed ballots; voting by a direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  name: Governance
  project: reserve-protocol
  code: verified
  code_url: https://etherscan.io/address/0xf4a9288d5deb0eae987e5926795094bf6f4662f8#code
  copies: 26
  family: 7d53a09cf94a3cee5995764a782d5abd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from the account itself; their signed ballots
  stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 496
  - 510
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA and counts that address's ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-params
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 515
  - 541
  has: EXTENDED_BALLOT_TYPEHASH
  says: the extended signed ballot recovers the voter the same way
  for:
  - notes
- id: direct
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 466
  has: address voter = _msgSender();
  says: castVote counts the caller's own ballot with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 565
  - 586
  has: uint256 weight = _getVotes(account, proposal.voteStart, params);
  says: the ballot is counted for the recovered or calling account
  for:
  - what
- id: votes
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: contracts/plugins/governance/Governance.sol
  line: 171
  has: return token.getPastVotes(account, timepoint);
  says: weight is the vote token's past votes of that account
  for:
  - notes
- id: ecdsa
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin's answer, with all gas
  for:
  - evidence-1
  - what
- id: empty
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that comes back empty reverts the signed ballot
  for:
  - what
- id: no-1271
  selector: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - what
- id: sel-bysig
  selector: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the running code has the signed ballot function
  for:
  - notes
- id: sel-castvote
  selector: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: castVote(uint256,uint8)
  says: the running code has the direct vote function
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
- id: code
  code: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  is: contract
  bytes: 18520
  says: the address runs 18,520 bytes of its own code, not a proxy
  for:
  - notes
- id: gov-name
  call: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: name()(string)
  is: Governor Anastasius
  says: the contract calls itself Governor Anastasius
  for:
  - notes
- id: token
  call: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: token()(address)
  is: '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  says: the vote token is 0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8 at the block
  for:
  - notes
- id: token-name
  call: '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  fn: name()(string)
  is: eusdRSR Token
  says: the vote token calls itself eusdRSR Token
  for:
  - evidence-3
- id: supply
  call: '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  fn: totalSupply()(uint256)
  is: '2156169815889499979371236253'
  says: the vote token's total supply at the block is not zero
  for:
  - evidence-3
- id: timelock
  call: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  fn: timelock()(address)
  is: '0x7bea807798313fe8f557780dbd6b829c1e3ad560'
  says: the Governor's timelock is 0x7bea807798313fe8f557780dbd6b829c1e3ad560
  for:
  - what
- id: proposer
  call: '0x7bea807798313fe8f557780dbd6b829c1e3ad560'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  is: true
  says: the timelock names this Governor its proposer
  for:
  - evidence-2
  - what
- id: executor
  call: '0x7bea807798313fe8f557780dbd6b829c1e3ad560'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  is: true
  says: the timelock names this Governor an executor
  for:
  - evidence-2
- id: canceller
  call: '0x7bea807798313fe8f557780dbd6b829c1e3ad560'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  is: true
  says: the timelock names this Governor a canceller
  for:
  - evidence-2
- id: delay
  call: '0x7bea807798313fe8f557780dbd6b829c1e3ad560'
  fn: getMinDelay()(uint256)
  is: '259200'
  says: the timelock's minimum delay is three days
  for:
  - notes
- id: impl-slot
  storage: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  is: '0'
  says: the Governor holds no ETH at the block
  for:
  - notes
- id: team
  source: '0xf4a9288d5deb0eae987e5926795094bf6f4662f8'
  file: contracts/plugins/governance/Governance.sol
  line: 16
  has: Decentralized Governance for the Reserve Protocol.
  says: the verified source names the Reserve Protocol
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a Reserve Governor: castVoteBySig and castVoteWithReasonAndParamsBySig recover the
    voter with ECDSA and count the ballot for the recovered address, while castVote counts it for the caller, so
    a voter whose account takes real code loses the signed ballot and an EIP-7702 delegation keeps it. A migration
    notice, INFORMATIONAL under PQ-19. The card is about this address alone, not the 25 copies of its code, and
    its project rests on the source comment naming the Reserve Protocol. The tool''s 90-day read counts no transactions,
    so the card does not claim activity. The refuter agreed and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governor.sol 496-510 recovers the voter and counts that address, castVote at 463-466 counts _msgSender(), neither ERC-1271 selector is in the code, and the timelock grants this Governor proposer, executor and canceller, so PQ-19 fits."
  claims: "81c9c62332c76a121e3f857846112a21f55c9e8a347adad601e7a46c33b19a87"
related: []
---

## What happens

This Governor counts a ballot for the address an ECDSA signature recovers, or for the caller of castVote. A voter whose account takes real code loses the signed ballot; a direct vote still works, and an EIP-7702 delegation still signs. It is live: the timelock it governs names it as proposer.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xf4a9288d5deb0eae987e5926795094bf6f4662f8#code) recovers the voter with ECDSA and counts that address's ballot; castVote counts the caller's.
- [The timelock](https://etherscan.io/address/0x7bea807798313fe8f557780dbd6b829c1e3ad560#code) names this Governor its proposer, executor and canceller.
- [The vote token](https://etherscan.io/address/0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8#readContract) is eusdRSR and has a supply at the block.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 496-510) hashes an EIP-712 Ballot over (proposalId, support), recovers the voter with ECDSA.recover (503-508) and calls _castVote for that address (509). castVoteWithReasonAndParamsBySig (515-541) recovers the voter the same way over the extended ballot. castVote and its two reason variants (463-491) call _castVote with _msgSender(). _castVote (565-586) requires the proposal to be Active (573), reads the weight with _getVotes(account, proposal.voteStart) (575) and records the ballot for that account (576); Governance._getVotes returns token.getPastVotes(account, timepoint) (Governance.sol 171). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol 139) and reverts with "ECDSA: invalid signature" when the answer is empty (ECDSA.sol 27). Under EIP-8151 the precompile comes back empty for a voter with real code, so both signed functions revert for that voter while the direct functions still count the caller. The vote token is eusdRSR (0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8) and the timelock (0x7bea807798313fe8f557780dbd6b829c1e3ad560) names this Governor its proposer, executor and canceller.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: An ERC-1271 path for a voter with real code: neither isValidSignature selector is in the runtime code, and both signed ballots recover with ECDSA only (496-541).
- Ruled out: A signature another party relies on later: the ballot is recovered in the call that counts it, so it is not a signature re-checked after others acted on it.
- Ruled out: A closed path: castVoteBySig is public with no gate (496-510), and the timelock names this Governor its proposer, so a proposal it passes is executed.
- Ruled out: A dormant deployment: the dossier's 90-day read counts no call to this address, but the signed ballot stays public and ungated (496-510) and the timelock names this Governor its proposer, so a vote is castable as soon as a proposal is active.
- Ruled out: A fixed gas amount: ECDSA.recover calls the ecrecover builtin with all gas (ECDSA.sol 139), and the dossier lists no replay of this address's transactions.
- Ruled out: A lock on funds or rights: the Governor holds no ETH at the block, and a voter keeps the direct castVote.
- Ruled out: A retired copy: at the block the Governor holds the proposer, executor and canceller roles on its timelock, whose minimum delay is three days.
- Ruled out: An upgrade that could change the vote path: the EIP-1967 implementation and admin slots are empty.
- Ruled out: Other copies: 25 more addresses run this code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
