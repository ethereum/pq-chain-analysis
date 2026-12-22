---
id: stakingpool-cb8429f2-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their MATTER rewards'
status: candidate
severity: INFORMATIONAL
justification: 'The only claim refuses an account with code; 1 account with rewards already has some. The governor can allow it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227#code
  proxy_of: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x71b81836e1fa9a947be1cad39b548c7e561b0338"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Allow accounts with code with setConfig; a delegated staker can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  says: the proxy runs the code at 0x2ee6ad8f
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Mining.sol
  line: 343
  has: require(!isContract || config[_allowContract_] != 0 || getConfigA(_allowlist_, acct) != 0, 'No allowContract');
  says: the claim refuses an account with code unless the governor allowed it
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Include.sol
  line: 1123
  has: codehash := extcodehash(account)
  says: the check reads the account's code hash
  for:
  - what
  - evidence-1
- id: exit-getrewarda
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Mining.sol
  line: 340
  has: function getRewardA(address payable acct) virtual public
  says: getRewardA is the exit
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Mining.sol
  line: 349
  has: rewardsToken.safeTransferFrom(rewardsDistribution, acct, reward);
  says: the reward goes to the staker
  for:
  - what
  - notes
- id: plain-stake
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x008cc262000000000000000000000000a1667439b3d21df1371d813544355b2edbc935ac'
  is: '0x0000000000000000000000000000000000000000000010f0ef5e5d5de07e3747'
  says: 0xa1667439 has 80,002.33 MATTER of rewards unclaimed
  for:
  - notes
- id: plain
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  override:
    '0xa1667439b3d21df1371d813544355b2edbc935ac':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x008cc2620000000000000000000000008d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  is: '0x00000000000000000000000000000000000000000000007e21edf53d7e2434b2'
  says: 0x8d1b28af has 2,326.73 MATTER of rewards unclaimed
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x3d18b912'
  from: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  reverts_with: No allowContract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: '0x3d18b912'
  from: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  override:
    '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake-out
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Mining.sol
  line: 146
  has: function withdraw(uint256 amount) virtual override public nonReentrant updateReward(msg.sender)
  says: withdraw carries no check of the caller's code
  for:
  - what
  - notes
- id: allow
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: Include.sol
  line: 1784
  has: function setConfig(bytes32 key, uint value) external governance
  says: the governor can set allowContract
  for:
  - what
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This staking pool pays each staker's MATTER rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. 1 staker already has code.

## Evidence

- [getRewardA](https://etherscan.io/address/0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [A staker](https://etherscan.io/address/0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd) with 2,326.73 MATTER of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x2ee6ad8f. getReward() and getRewardA(address), which anyone can call for a staker, both read the staker's code hash and pay only the staker. withdraw returns the stake and has no such check. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfigA, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 23 accounts have 256,651.45 MATTER of rewards that a claim would pay now; 1 of them has code, an EIP-7702 delegation, with 2,326.73 MATTER. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xa1667439, which has no code, can leave, and is refused once it has one byte of code. 0x8d1b28af is refused as it is.
- Every account that ever sent the pool a transaction or moved a token with it was listed, and its unclaimed rewards and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
