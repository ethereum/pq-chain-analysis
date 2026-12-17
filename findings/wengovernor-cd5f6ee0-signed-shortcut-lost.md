---
id: wengovernor-cd5f6ee0-signed-shortcut-lost
format: 2
title: 'WEN governor: signed votes stop for voters whose accounts take real code'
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
  address: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  name: WENGovernor
  code: verified
  code_url: https://etherscan.io/address/0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with a direct castVote call; their signed votes stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA from the ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 491
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig does the same for the extended ballot
  for:
  - what
- id: ecrecover
  source: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-zero
  call: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  data: '0x3bccf4fd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a signed vote whose signature recovers zero reverts
  for:
  - evidence-1
  - what
- id: direct-call
  call: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '1'
  - '1'
  reverts_with: 'Governor: unknown proposal id'
  says: castVote takes no signature and reaches the proposal check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  has: 1626ba7e
  absent: true
  says: the governor's code holds no ERC-1271 selector
  for:
  - action
  - what
- id: no1271-legacy
  bytecode: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  has: 20c13b0b
  absent: true
  says: the governor's code holds no legacy ERC-1271 selector
  for:
  - what
- id: token
  call: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  fn: token()(address)
  is: '0x830a8512db4F6fCA51968593E2667156C2c483A8'
  says: votes are counted in the token at 0x830a...83a8
  for:
  - what
- id: tok-name
  call: '0x830a8512db4f6fca51968593e2667156c2c483a8'
  fn: name()(string)
  is: WEN Token
  says: the voting token's name is WEN Token
  for:
  - what
- id: votes-src
  source: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotes.sol'
  line: 29
  has: return token.getPastVotes(account, blockNumber);
  says: the governor reads a voter's weight from the token's getPastVotes
  for:
  - what
- id: logs1
  logs: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431700
  to: 26433699
  count: 0
  says: no ProposalCreated in blocks 26,431,700-26,433,699
  for:
  - what
- id: logs2
  logs: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433700
  to: 26435699
  count: 0
  says: no ProposalCreated in blocks 26,433,700-26,435,699
  for:
  - what
- id: logs3
  logs: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435700
  to: 26437699
  count: 0
  says: no ProposalCreated in blocks 26,435,700-26,437,699
  for:
  - what
- id: logs4
  logs: '0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437700
  to: 26438999
  count: 0
  says: no ProposalCreated in blocks 26,437,700-26,438,999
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
- who: r-cd5f6ee0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "fa339aff4c2362eaf7f48b403af719ba861e581237eb1a321781bedc928cb3ba"
related: []
---

## What happens

WENGovernor counts WEN Token votes signed with ECDSA or sent by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps the direct call; an EIP-7702 delegation keeps both. No proposal was created in the 7,300 blocks before the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xcd5f6ee0282162452b6bdcc689d29c5b12fe9163#code) counts the vote of the address ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol lines 446-488) recover the voter from an EIP-712 ballot digest with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol line 152) and reverts with 'ECDSA: invalid signature' on a zero result (lines 153-155, 27). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts; castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 413-440) count the caller's own vote with no signature. Neither ERC-1271 selector is in the code. Guards on the vote path: _castVote requires the proposal to be Active (line 523) and reads the voter's weight from the token's getPastVotes (GovernorVotes line 29). The token is WEN Token (0x830a...83a8), total supply 4.2e29 base units; proposalThreshold is 4.2e27 (1% of supply), votingDelay 1 block, votingPeriod 7,200 blocks. No ProposalCreated log from this governor between blocks 26,431,700 and 26,438,999 (four reads of at most 2,000 blocks). The governor is its own executor (no timelock) and holds no ETH and no WEN at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: neither 0x1626ba7e nor 0x20c13b0b is in the governor's code, and the signed vote functions use ECDSA.recover only (lines 446-488).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and no party holds a signature that the governor checks later; a signed vote is counted when it is submitted.
- Ruled out: a closed path: anyone holding 1% of WEN votes can propose, so voting can start again; whether a proposal opened under an older, longer voting period is still Active needs older logs, and the card does not claim none is open.
- Ruled out: a proxy or unused implementation: the tool found no proxy slots and no DELEGATECALL; this address has its own token() set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
