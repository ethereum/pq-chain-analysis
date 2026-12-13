---
id: governance-4cfea4ca-signed-shortcut-lost
format: 2
title: Reserve Protocol voters lose signed ballots once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only voters who move their accounts to real code lose signed ballots; voting by a direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  name: Governance
  project: reserve-protocol
  code: verified
  code_url: https://etherscan.io/address/0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5#code
  copies: 6
  family: faefedbc22ecf48bb589a272b99ab3c9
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
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/vendor/Governor.sol
  lines:
  - 543
  - 557
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA and counts that address's ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-params
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/vendor/Governor.sol
  lines:
  - 562
  - 589
  has: EXTENDED_BALLOT_TYPEHASH
  says: the extended signed ballot recovers the voter the same way
  for:
  - evidence-2
- id: direct
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/vendor/Governor.sol
  lines:
  - 510
  - 512
  has: address voter = _msgSender();
  says: castVote counts the caller's own ballot with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/vendor/Governor.sol
  lines:
  - 612
  - 632
  has: uint256 weight = _getVotes(account, proposal.voteStart, params);
  says: the ballot is counted for the recovered or calling account
  for:
  - what
- id: votes
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/Governance.sol
  line: 171
  has: return token.getPastVotes(account, timepoint);
  says: weight is the vote token's past votes of that account
  for:
  - notes
- id: recover
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin's answer
  for:
  - what
- id: empty
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that comes back empty reverts the signed ballot
  for:
  - action
  - justification
  - what
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
- id: no-1271
  selector: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - notes
- id: token
  call: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: token()(address)
  is: '0x2b85e06e74f68f083fc2db8ca957c4f5227824bb'
  says: the vote token is 0x2b85e06e74f68f083fc2db8ca957c4f5227824bb at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x2b85e06e74f68f083fc2db8ca957c4f5227824bb'
  fn: totalSupply()(uint256)
  is: 0
  says: the vote token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: past-supply
  call: '0x2b85e06e74f68f083fc2db8ca957c4f5227824bb'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 1794969478
  is: 0
  says: no supply was checkpointed for the timepoint before the block
  for:
  - what
- id: stake-live
  call: '0x2b85e06e74f68f083fc2db8ca957c4f5227824bb'
  fn: stake(uint256)(uint256)
  args:
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: 'staking into the vote token is open: the call reaches the RSR transfer'
  for:
  - notes
- id: timelock
  call: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: timelock()(address)
  is: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  says: the governor's timelock is 0x155a6433f2ec8ee90450da94c451fe7d0b145cea
  for:
  - notes
- id: delay
  call: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock's minimum delay is three days
  for:
  - notes
- id: proposer
  call: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  is: true
  says: the governor is a proposer of the timelock
  for:
  - notes
- id: executor
  call: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  is: true
  says: the governor is an executor of the timelock
  for:
  - notes
- id: canceller
  call: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  is: true
  says: the governor is a canceller of the timelock
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  is: 0
  says: the governor holds no ETH at the block
  for:
  - notes
- id: rsr
  call: '0x320623b8e4ff03373931769a31fc52a4e78b5d70'
  fn: balanceOf(address)(uint256)
  args:
  - '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  is: 0
  says: the timelock holds no RSR at the block
  for:
  - notes
- id: rsr-gov
  call: '0x320623b8e4ff03373931769a31fc52a4e78b5d70'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  is: 0
  says: the governor holds no RSR at the block
  for:
  - notes
- id: name
  call: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: name()(string)
  is: Governor Anastasius
  says: the contract calls itself Governor Anastasius
  for:
  - notes
- id: impl-slot
  storage: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: castvote-contract
  call: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - 1
  - 1
  from: '0x155a6433f2ec8ee90450da94c451fe7d0b145cea'
  reverts_with: 'Governor: unknown proposal id'
  says: a caller with real code reaches the vote logic; only the unknown proposal id stops it
  for:
  - notes
- id: threshold
  call: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: proposalThreshold()(uint256)
  is: 0
  says: proposing needs no votes at the block
  for:
  - notes
- id: sel-castvote
  selector: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  fn: castVote(uint256,uint8)
  says: the running code has the direct vote function
  for:
  - notes
- id: team
  source: '0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5'
  file: contracts/plugins/governance/Governance.sol
  line: 16
  has: Decentralized Governance for the Reserve Protocol.
  says: the verified source names the Reserve Protocol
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
- who: r-4cfea4ca, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reserve Governance 0x4cfea4ca (verified, 18,696 bytes): castVoteBySig and castVoteWithReasonAndParamsBySig
    recover the voter with ECDSA and count that address, while castVote and its variants count the caller, and a
    caller with code (the timelock) reaches the vote logic, so the signed ballot is a shortcut beside a direct call
    for the same act. Kept PQ-19, INFORMATIONAL, impact liveness, project reserve-protocol (Governance.sol line
    16): a voter whose account takes real code loses only the signed ballot, and neither ERC-1271 selector is in
    the code. Fix: call castVote directly after migrating. Open questions: whether any proposal was ever created
    here and when the last vote was cast, and what the timelock holds besides ETH and RSR; the card stays a candidate.
    The refuter agreed and sampled eight log windows with no governor events.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for both by-signature entries, the direct castVote variants, _castVote and _getVotes, the ECDSA recovery and its empty-answer revert, both ERC-1271 selectors absent, the token and its zero supply, the timelock roles and the direct vote from a code-bearing caller, the empty EIP-1967 slots, and the project line. PQ-19 INFORMATIONAL follows: the signed ballot is lost by the voter's own migration and the direct vote stays open."
  claims: "432326c327101063e5f971c9ca2b4ea0f07e758b5214d2275a0764f041a783f1"
related: []
---

## What happens

Reserve Protocol's governor counts a ballot for the address an ECDSA signature recovers, or for the caller of castVote. A voter whose account takes real code loses the signed ballot and keeps the direct call; an EIP-7702 delegation still signs. The vote token had no supply at the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5#code) recovers the voter with ECDSA and counts that address's ballot; castVote counts the caller's.
- [castVoteWithReasonAndParamsBySig](https://etherscan.io/address/0x4cfea4cad48e1bda753c9437fc28cf8a4aa6bbe5#code) recovers the voter the same way for ballots that carry a reason and params.
- [The vote token](https://etherscan.io/address/0x2b85e06e74f68f083fc2db8ca957c4f5227824bb#readContract) had issued no supply at the block, so no account held votes.

## Reviewer notes

### Mechanism

castVoteBySig (vendor/Governor.sol, 543-557) hashes an EIP-712 Ballot over (proposalId, support), recovers the voter with ECDSA.recover (550-555) and calls _castVote for that address (556). castVoteWithReasonAndParamsBySig (562-589) does the same over the extended ballot digest (571-586). castVote and its two reason variants (510-537) call _castVote with _msgSender(). _castVote (612-632) requires the proposal to be Active (620), reads weight with _getVotes(account, proposal.voteStart) (622) — Governance._getVotes returns token.getPastVotes(account, timepoint) (Governance.sol 171) — and records the ballot for that account (623). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol 139) and returns InvalidSignature when it comes back empty (140-142); recover reverts with "ECDSA: invalid signature" (ECDSA.sol 27, 151-155). Under EIP-8151 the precompile comes back empty for an account with real code, so both signed functions revert for that voter while the direct functions still count _msgSender(). The vote token (GovernorVotes.token) is 0x2b85e06e74f68f083fc2db8ca957c4f5227824bb, whose supply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path for a voter with real code: neither isValidSignature selector is in the runtime code, and both signed ballots recover with ECDSA only (550-555, 571-586).
- Ruled out: A signature another party relies on later: the ballot is recovered in the call that counts it, so this is not a signature re-checked after others acted on it.
- Ruled out: A closed path: castVoteBySig is public with no gate (543-557); the zero supply only leaves ballots without weight at the block.
- Ruled out: A vote that can never exist: staking on the vote token is open (a stake call reverts only on the caller's balance), so supply can grow.
- Ruled out: A lock on funds or rights: the governor holds no ETH and no RSR at the block, and a voter keeps the direct call.
- Ruled out: A retired copy: at the block the governor holds the proposer, executor and canceller roles on timelock 0x155a6433f2ec8ee90450da94c451fe7d0b145cea, whose minimum delay is three days.
- Ruled out: A fixed gas amount: ECDSA.recover calls the ecrecover builtin with all gas (ECDSA.sol 139), and no replay of this address exists.
- Ruled out: An upgrade that could change the vote path: the EIP-1967 implementation and admin slots are empty.
- Ruled out: Other copies: five more addresses run this code; this card is about this address alone.

### Questions

- Has any proposal ever been created here, and when was the last vote cast? Only the ProposalCreated and VoteCast events list them; a log read is limited to 2,000 blocks.
- What the timelock holds besides ETH and RSR is not read: its token balances need every token received.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
