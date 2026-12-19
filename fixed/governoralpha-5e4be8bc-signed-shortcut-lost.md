---
id: governoralpha-5e4be8bc-signed-shortcut-lost
format: 2
title: Retired Uniswap Governor Alpha loses signed votes of accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost, a direct vote stays open, and this retired governor can queue nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  name: GovernorAlpha
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote here with castVote from the account; signed votes stop
  counting.
evidence_level: source
checks:
- id: sigvote
  source: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  file: GovernorAlpha.sol
  lines:
  - 256
  - 258
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig counts the vote for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: castvote
  source: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  file: GovernorAlpha.sol
  lines:
  - 248
  - 250
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the same vote for the caller, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  file: GovernorAlpha.sol
  line: 10
  has: string public constant name = "Uniswap Governor Alpha";
  says: the verified source names Uniswap
  for:
  - project
  - what
- id: count
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: proposalCount()(uint256)
  is: 5
  says: five proposals were ever made
  for:
  - what
- id: s1
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: proposal 1 is Defeated
  for:
  - what
- id: s2
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 3
  says: proposal 2 is Defeated
  for:
  - what
- id: s3
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 7
  says: proposal 3 is Executed
  for:
  - what
- id: s4
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 7
  says: proposal 4 is Executed
  for:
  - what
- id: s5
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: state(uint256)(uint8)
  args:
  - 5
  is: 3
  says: proposal 5 is Defeated
  for:
  - what
- id: tl
  call: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  fn: timelock()(address)
  is: '0x1a9c8182c09f50c8318d769245bea52c32be35bc'
  says: the governor's timelock
  for:
  - evidence-2
- id: admin
  call: '0x1a9c8182c09f50c8318d769245bea52c32be35bc'
  fn: admin()(address)
  is: '0x408ed6354d4973f66138c91495f2f2fcbd8724c3'
  says: the timelock's admin is another address, not this governor
  for:
  - evidence-2
  - justification
  - what
- id: bravo
  code: '0x408ed6354d4973f66138c91495f2f2fcbd8724c3'
  is: contract
  says: the timelock's admin is a contract
  for:
  - evidence-2
- id: noqueue
  call: '0x1a9c8182c09f50c8318d769245bea52c32be35bc'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  - 0
  - ''
  - 0x
  - 9999999999
  from: '0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the timelock refuses to queue anything this governor sends
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e4be8bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap Governor Alpha (verified, retired): castVoteBySig uses plain ecrecover, castVote stays
    open; queueing is closed for good (timelock admin is another governor), but propose (line 137) can still open,
    so dormant not closed. PQ-19, confirmed. INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the vote for the ecrecover result (GovernorAlpha.sol:256-258), castVote counts it for msg.sender (248-250); proposal states and timelock refusal match the node"
  claims: "1e0da3397dc1d347cabcc5c26c760b46d869191788a629eb73b963a926b9fd73"
related: []
---

## What happens

Uniswap's first governor counts a UNI holder's vote cast directly or signed with ECDSA. An account with real code loses the signed vote; a direct vote and an EIP-7702 delegation keep working. It is retired: no proposal is open and the timelock obeys another governor, so nothing passed here queues.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x5e4be8bc9637f0eaa1a755019e06a68ce081d58f#code) counts the vote for whoever ecrecover returns; castVote counts it for the caller.
- The [timelock](https://etherscan.io/address/0x1a9c8182c09f50c8318d769245bea52c32be35bc#readContract) admin is another contract, and it refuses queueTransaction from this governor.

## Reviewer notes

### Mechanism

castVoteBySig (lines 252-259) builds the EIP-712 ballot digest, recovers the signer with ecrecover, requires a non-zero address and calls _castVote for it. castVote (lines 248-250) calls _castVote for msg.sender, so the same vote is open by a direct call. _castVote (lines 261-279) needs the proposal Active and counts the voter's UNI votes at the start block. propose (line 137) needs more than 10,000,000 UNI of prior votes. queue calls timelock.queueTransaction (line 189); the timelock's admin is 0x408ed635... (Uniswap's later governor) and a call from this governor reverts with 'Call must come from admin.'. All five proposals are Defeated or Executed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: castVoteBySig has none (lines 252-259).
- Ruled out: closed for good: a holder with more than 10,000,000 UNI of prior votes can still open a proposal (line 137), and votes can then be cast, so the signed path is dormant, not closed; what passes cannot be queued while the timelock's admin is another contract.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas (line 256).
- Ruled out: no other copies of this code, proxies or dependents are listed for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
