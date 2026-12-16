---
id: govern-e273e202-signed-shortcut-lost
format: 2
title: 'Governor: signed votes stop for voters whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a voter moves its account to real code, and that voter can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  name: Govern
  code: verified
  code_url: https://etherscan.io/address/0x2858607d824b2a44a0fdaef81114b73a567eb90e#code
  proxy_of: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb1ce952f303caadc416072892862984c32a8da14'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts will take real code to vote with a direct castVote call; their signed votes stop
  counting.
evidence_level: source
checks:
- id: bysig
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 452
  - 466
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: extended
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 471
  - 498
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter the same way
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) {
  says: a recovery that returns no address reverts as an invalid signature
  for:
  - notes
- id: direct
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 419
  - 422
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 signature check
  for:
  - notes
- id: weight
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: contracts/Govern.sol
  lines:
  - 107
  - 113
  has: return VotesUpgradeable(voteToken).getPastVotes(account, blockNumber);
  says: a vote's weight is the voter's past votes in the vote token
  for:
  - evidence-2
- id: token
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: voteToken()(address)
  is: '0x1e11a59612e1c58bc70f36badd86865bacd31363'
  says: the governor's voting token at the block
  for:
  - evidence-2
  - what
- id: token-symbol
  call: '0x1e11a59612e1c58bc70f36badd86865bacd31363'
  fn: symbol()(string)
  is: JAVT
  says: the voting token's symbol is JAVT
  for:
  - evidence-2
  - what
- id: token-past
  call: '0x1e11a59612e1c58bc70f36badd86865bacd31363'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: '18000000000000000000000'
  says: the voting token's past total supply at the block before is 18,000 JAVT
  for:
  - evidence-2
  - what
- id: token-supply
  call: '0x1e11a59612e1c58bc70f36badd86865bacd31363'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: the voting token's total supply is 10,000,000 JAVT
  for:
  - notes
- id: minter-excluded
  source: '0x825da39c630fe4d2f4a603e5eb12905049fe7353'
  file: contracts/MemberToken.sol
  line: 58
  has: return super.getPastTotalSupply(blockNumber) - super.getPastVotes(minter, blockNumber);
  says: the vote token's past total supply subtracts the minter's voting weight
  for:
  - evidence-2
  - what
- id: name
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: name()(string)
  is: General
  says: the proxy is initialized with the governor name General
  for:
  - evidence-3
- id: proposals
  logs: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437000
  to: 26438999
  count: 0
  says: no proposal was created in the 2,000 blocks to the block
  for:
  - evidence-3
- id: period
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: votingPeriod()(uint256)
  is: '24'
  says: a vote lasts 24 blocks
  for:
  - evidence-3
- id: delay
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: votingDelay()(uint256)
  is: '0'
  says: voting starts in the block a proposal is created
  for:
  - evidence-3
- id: threshold
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: proposalThreshold()(uint256)
  is: '0'
  says: any account can propose, needing no votes
  for:
  - notes
- id: window
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 271
  - 272
  has: uint64 snapshot = block.number.toUint64() + votingDelay().toUint64();
  says: a proposal's voting window starts at creation plus the delay and lasts the voting period
  for:
  - evidence-3
- id: active
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 168
  - 176
  has: return ProposalState.Active;
  says: a proposal is active while its snapshot is past and its deadline not passed
  for:
  - evidence-3
- id: impl-slot
  storage: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002858607d824b2a44a0fdaef81114b73a567eb90e'
  says: the proxy points at the verified Govern implementation
  for:
  - notes
- id: owner
  call: '0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10'
  fn: owner()(address)
  is: '0xb1ce952f303caadc416072892862984c32a8da14'
  says: the governor's owner at the block
  for:
  - notes
- id: owner-code
  code: '0xb1ce952f303caadc416072892862984c32a8da14'
  is: contract
  says: the governor's owner is a contract at the block
  for:
  - notes
- id: upgrade-auth
  source: '0x2858607d824b2a44a0fdaef81114b73a567eb90e'
  file: contracts/Govern.sol
  line: 194
  has: function _authorizeUpgrade(address) internal view override onlyOwner {}
  says: only the owner can upgrade the implementation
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
- who: r-e273e202, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Govern proxy at 0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10 (EIP-1967 implementation 0x2858607d824b2a44a0fdaef81114b73a567eb90e)
    counts ECDSA-signed votes via castVoteBySig and castVoteWithReasonAndParamsBySig using ECDSAUpgradeable.recover,
    beside a direct castVote call; no ERC-1271 branch exists. A voter whose account takes real code loses only the
    signed path, so this is INFORMATIONAL PQ-19 (liveness). The proxy is initialized (name General); JAVT has 18,000
    voting supply; voting period 24 blocks; no proposal was created in the 2,000 blocks to the block; the owner
    is a contract that can upgrade the implementation. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: both signed vote functions recover with ECDSA and no ERC-1271 path exists, castVote is the direct path, the proxy is initialized, JAVT voting supply is 18,000 and no proposal is active; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "8ca2e6277723d2736c48c43ed0b3b65b6ac5124cf1008e9fe9ec9d0ad2da416f"
related: []
---

## What happens

This governor counts votes signed with ECDSA or sent by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps the direct call; an EIP-7702 delegation keeps both. Its vote token JAVT has 18,000 tokens in voting supply.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2858607d824b2a44a0fdaef81114b73a567eb90e#code) and castVoteWithReasonAndParamsBySig recover the voter with ECDSA; castVote counts the caller's vote with no signature.
- The [vote token](https://etherscan.io/address/0x1E11A59612e1C58BC70F36BADd86865bacD31363) JAVT has a voting supply of 18,000 tokens, and a vote's weight is the voter's past votes.
- The [governor proxy](https://etherscan.io/address/0xe273e2023f5b608fe5dd7e9f4b849e970dbb1e10) is initialized, named General, and no proposal was created in the 2,000 blocks to the block.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorUpgradeable.sol, lines 452-466) and castVoteWithReasonAndParamsBySig (lines 471-498) recover the voter with ECDSAUpgradeable.recover from the EIP-712 ballot hash and pass that address to _castVote, which requires an active proposal and weights the vote by the token's getPastVotes at the proposal snapshot (Govern.sol, lines 107-113). ECDSAUpgradeable.recover calls ecrecover directly with all gas (ECDSAUpgradeable.sol, line 157) and reverts when it returns the zero address (lines 157-160); it has no ERC-1271 branch. castVote (lines 419-422) takes the caller as voter with no signature, so a voter whose account takes real code still votes by calling castVote. State at block 26,438,999: the proxy is initialized with name General, owner 0xB1CE952f303cAAdc416072892862984C32a8da14 and vote token JAVT 0x1E11A59612e1C58BC70F36BADd86865bacD31363. The token's getPastTotalSupply at block 26,438,998 is 18,000 JAVT because MemberToken subtracts the minter's votes, while totalSupply is 10,000,000 JAVT. Voting period is 24 blocks with no delay and no proposal threshold; no ProposalCreated event appears in blocks 26,437,000 to 26,438,999, so no proposal is active or pending at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for voters with real code: both signed functions call ECDSAUpgradeable.recover only (lines 452-498), which calls ecrecover directly (line 157); the implementation has neither isValidSignature selector.
- Ruled out: No failure with nobody migrating: ecrecover is a builtin given all remaining gas, with no fixed gas amount; the dossier has no replay.
- Ruled out: A signature rechecked later: a vote signature is checked in the same call that casts the vote, and only while a proposal is active.
- Ruled out: Path closed for good: the proxy is initialized (name() is General), the vote token has 18,000 JAVT of voting supply, proposalThreshold and votingDelay are 0, and the voting period is 24 blocks; anyone can propose.
- Ruled out: Wrong code or unused implementation: the EIP-1967 implementation slot points to the verified Govern code 0x2858607d824b2a44a0fdaef81114b73a567eb90e; this row is the proxy holding the state.
- Ruled out: No vote is open at the block: no ProposalCreated event in the 2,000 blocks to the block; with votingDelay 0 and a 24-block voting period, an active proposal would be created in the last 24 blocks.
- Ruled out: A second signed path: the source has only castVoteBySig and castVoteWithReasonAndParamsBySig; both use ECDSA and the same direct castVote alternative.
- Ruled out: The owner 0xB1CE952f303cAAdc416072892862984C32a8da14 can upgrade the implementation (_authorizeUpgrade is onlyOwner) and is a contract with code; the notice is for the current code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
