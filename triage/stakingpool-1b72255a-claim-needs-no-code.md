---
id: stakingpool-1b72255a-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their ONS rewards'
status: candidate
severity: INFORMATIONAL
justification: 'The only claim refuses an account with code; 1 account with rewards already has some. The governor can allow it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1b72255a11df705bb598e670830e03a19f2d242f"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b72255a11df705bb598e670830e03a19f2d242f#code
  proxy_of: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9469f2cf03148ab166cb31473ed400fa5323482f"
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
  storage: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000569c1e3e128893431449d2c6c0dc156f33f49b68'
  says: the proxy runs the code at 0x569c1e3e
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 918
  has: require(!isContract || config[_allowContract_] != 0 || getConfig(_allowlist_, acct) != 0, 'No allowContract');
  says: the claim refuses an account with code unless the governor allowed it
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 215
  has: codehash := extcodehash(account)
  says: the check reads the account's code hash
  for:
  - what
  - evidence-1
- id: exit-getreward
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 914
  has: function getReward(address payable acct) virtual public
  says: getReward is the exit
  for:
  - what
  - evidence-1
- id: pay
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 926
  has: rewardsToken.safeTransferFrom(rewardsDistribution, acct, reward);
  says: the reward goes to the staker
  for:
  - what
  - notes
- id: plain-stake
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x008cc2620000000000000000000000004ca58d8c7635e1f555aaa1bc522e4b9be477a0ed'
  is: '0x000000000000000000000000000000000000000000000000e339fe797cd89a3f'
  says: 0x4ca58d8c has 16.3734 ONS of rewards unclaimed
  for:
  - notes
- id: plain
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x3d18b912'
  from: '0x4ca58d8c7635e1f555aaa1bc522e4b9be477a0ed'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x3d18b912'
  from: '0x4ca58d8c7635e1f555aaa1bc522e4b9be477a0ed'
  override:
    '0x4ca58d8c7635e1f555aaa1bc522e4b9be477a0ed':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xacece2c109af6fda78125cda83c40e04dafee10d'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x008cc262000000000000000000000000acece2c109af6fda78125cda83c40e04dafee10d'
  is: '0x000000000000000000000000000000000000000000000000046d603c37cd36f2'
  says: 0xacece2c1 has 0.319017 ONS of rewards unclaimed
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x3d18b912'
  from: '0xacece2c109af6fda78125cda83c40e04dafee10d'
  reverts_with: No allowContract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x1b72255a11df705bb598e670830e03a19f2d242f'
  data: '0x3d18b912'
  from: '0xacece2c109af6fda78125cda83c40e04dafee10d'
  override:
    '0xacece2c109af6fda78125cda83c40e04dafee10d':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake-out
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 745
  has: function withdraw(uint256 amount) virtual override public nonReentrant updateReward(msg.sender)
  says: withdraw carries no check of the caller's code
  for:
  - what
  - notes
- id: allow
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: StakingPool.sol
  line: 589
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

This staking pool pays each staker's ONS rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. 1 staker already has code.

## Evidence

- [getReward](https://etherscan.io/address/0x569c1e3e128893431449d2c6c0dc156f33f49b68#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [A staker](https://etherscan.io/address/0xacece2c109af6fda78125cda83c40e04dafee10d) with 0.319017 ONS of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x569c1e3e. getReward() and getReward(address), which anyone can call for a staker, both read the staker's code hash and pay only the staker. withdraw returns the stake and has no such check. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 4 accounts have 19.7882 ONS of rewards that a claim would pay now; 1 of them has code, an EIP-7702 delegation, with 0.319017 ONS. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x4ca58d8c, which has no code, can leave, and is refused once it has one byte of code. 0xacece2c1 is refused as it is.
- Every account that ever sent the pool a transaction or moved a token with it was listed, and its unclaimed rewards and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
