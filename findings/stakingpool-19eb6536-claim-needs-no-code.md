---
id: stakingpool-19eb6536-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their onETH rewards'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then the claim refuses it until the governor allows it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b#code
  proxy_of: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9469f2cf03148ab166cb31473ed400fa5323482f"
value:
  usd: 25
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
  storage: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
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
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  data: '0x008cc2620000000000000000000000002544f859827a03b044b772b02d63f42ac2c1f096'
  is: '0x000000000000000000000000000000000000000000000000003b195f75c41679'
  says: 0x2544f859 has 0.0166349 onETH of rewards unclaimed
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  data: '0x3d18b912'
  from: '0x2544f859827a03b044b772b02d63f42ac2c1f096'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  data: '0x3d18b912'
  from: '0x2544f859827a03b044b772b02d63f42ac2c1f096'
  override:
    '0x2544f859827a03b044b772b02d63f42ac2c1f096':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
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
- id: blocklist-gate
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: "StakingPool.sol"
  line: 916
  has: "require(getConfig(_blocklist_, acct) == 0, 'In blocklist');"
  says: "a blocklisted staker is refused before the code check"
  for:
  - what
  - notes
- id: claim-route
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: "StakingPool.sol"
  lines: [911, 913]
  has: "function getReward() virtual override public { getReward(msg.sender); }"
  says: "getReward() routes to the code-gated getReward(acct)"
  for:
  - what
  - evidence-1
  - notes
- id: exit-route
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: "StakingPool.sol"
  lines: [762, 765]
  has: "function exit() virtual override public { withdraw(_balances[msg.sender]); getReward(); }"
  says: "exit withdraws the stake and pays rewards only through getReward()"
  for:
  - what
  - evidence-1
  - notes
- id: set-allowlist
  source: '0x569c1e3e128893431449d2c6c0dc156f33f49b68'
  file: "StakingPool.sol"
  line: 595
  has: "function setConfig(bytes32 key, address addr, uint value) public governance {"
  says: "the governor can allow one account with code with setConfig"
  for:
  - what
  - action
  - notes
- id: approve-pool
  source: '0x6dd89b146aa0de195cc94ed9cdc4b52155a98b2c'
  file: "Mine.sol"
  line: 1069
  has: "function approvePool(address pool, uint amount) public governance {"
  says: "the rewards distribution governor can change the pool's allowance"
  for:
  - what
  - notes
- id: allow-contract
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "getConfig(bytes32)(uint256)"
  args:
  - "616c6c6f77436f6e747261637400000000000000000000000000000000000000"
  is: 0
  says: "allowContract is off, so a coded staker is refused unless allowlisted"
  for:
  - what
  - justification
  - action
  - notes
- id: blocklist-staker
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x2544f859827a03b044b772b02d63f42ac2c1f096"
  is: 0
  says: "the staker in the calls is not blocklisted"
  for:
  - notes
- id: allowlist-staker
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x2544f859827a03b044b772b02d63f42ac2c1f096"
  is: 0
  says: "the staker in the calls is not allowlisted"
  for:
  - notes
- id: rewards2-token
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "rewards2Token()(address)"
  is: '0x0000000000000000000000000000000000000000'
  says: "the optional second reward token is not set"
  for:
  - what
  - notes
- id: rewards-token
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "rewardsToken()(address)"
  is: '0xc1330acbbce97cb9695b7ee161c0f95b875a8b0f'
  says: "the reward token is onETH"
  for:
  - what
  - notes
- id: rewards-distribution
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "rewardsDistribution()(address)"
  is: '0x901037e4e90d380c99dac5c792bb9320a65a2345'
  says: "rewards are paid from the rewards distribution contract"
  for:
  - what
  - notes
- id: governor
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: "governor()(address)"
  is: '0xcf8360e28cf312ef0c3642cb2c48c7539ff1db2a'
  says: "the governor is the EOA 0xcf8360e28cf312ef0c3642cb2c48c7539ff1db2a"
  for:
  - what
  - action
  - notes
- id: governor-nonce
  nonce: '0xcf8360e28cf312ef0c3642cb2c48c7539ff1db2a'
  min: 1
  says: "the governor's key has sent transactions"
  for:
  - action
  - notes
- id: admin-owner
  call: '0x9469f2cf03148ab166cb31473ed400fa5323482f'
  fn: "owner()(address)"
  is: '0xcf8360e28cf312ef0c3642cb2c48c7539ff1db2a'
  says: "the proxy admin is a contract owned by the governor"
  for:
  - what
  - notes
- id: rewards-allowance
  call: '0xc1330acbbce97cb9695b7ee161c0f95b875a8b0f'
  fn: "allowance(address,address)(uint256)"
  args:
  - "0x901037e4e90d380c99dac5c792bb9320a65a2345"
  - "0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b"
  is: 57198770286960985
  says: "the rewards distribution has approved the pool for 0.057199 onETH"
  for:
  - what
  - notes
- id: rewards-balance
  call: '0xc1330acbbce97cb9695b7ee161c0f95b875a8b0f'
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x901037e4e90d380c99dac5c792bb9320a65a2345"
  is: 4060350895112602964
  says: "the rewards distribution holds 4.06035 onETH"
  for:
  - what
  - notes
- id: anyone-claims
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  data: "0xc00007b00000000000000000000000002544f859827a03b044b772b02d63f42ac2c1f096"
  from: '0x0000000000000000000000000000000000000001'
  is: '0x'
  says: "a third party can claim the uncoded staker's rewards through the pool"
  for:
  - what
  - notes
- id: stake-withdraw
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: '0xe23364ab077b07cf4ef6bff4e99fe99bc3c8ceb4'
  is: '0x'
  override:
    '0xe23364ab077b07cf4ef6bff4e99fe99bc3c8ceb4':
      code: '0x00'
  says: "withdraw succeeds with one byte of code at the staker"
  for:
  - what
  - notes
- id: total-stake
  call: '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  fn: totalSupply()(uint256)
  args: []
  is: 25024812
  says: the pool records 25.024812 USDC of stake in all
  for:
  - what
  - notes
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b'
  is: 25024812
  says: the pool holds 25.024812 USDC, the same amount
  for:
  - what
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on getReward, the 2 holders with 0.0166932 onETH, every guard, the stake exit and no other payout path re-run at the block."
  claims: "edb8dd5343feb48bd498d4bae92dffed413f779ef83bf6091f52d01fe0bd7434"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on getReward, the 2 holders with 0.0166932 onETH, the stake held, every guard, the stake exit and no other payout path re-run at the block."
  claims: "64b0a740192ea99513278a1f440a4f3d066b422f3a585183fb84425fab94bba4"
related: []
---

## What happens

This pool pays onETH rewards only to an account without code. A staker whose account moves to code can still take its stake out, but not its rewards, until the governor allows it. The USDC held is stake, not rewards. The value at stake is the rewards owed.

## Evidence

- [getReward](https://etherscan.io/address/0x569c1e3e128893431449d2c6c0dc156f33f49b68#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [The contract](https://etherscan.io/address/0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b#code) lets 0x2544f859 claim its 0.0166349 onETH of rewards today, but refuses it once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x569c1e3e. getReward() and getReward(address), which a third party can call for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is allowlisted; rewards2Token is not set, and the rewardsDistribution contract has approved the pool for the rewardsToken. withdraw returns the stake and has no such check; exit pays rewards only through getReward(), and no other function transfers the rewardsToken to a staker. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and can change the rewards allowance on the rewardsDistribution contract with approvePool; the proxy's admin (a ProxyAdmin owned by the governor) can replace the code; nothing obliges any of them to.

At the block, 2 accounts have 0.0166932 onETH of rewards that a claim would pay now; none of them has code. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2544f859, which has no code, can claim, and is refused once it has one byte of code.
- A claim call from each account with rewards was run at the block, and all succeeded.
- The guards were read at the block: allowContract is 0, no holder is blocklisted or allowlisted, rewards2Token is 0, and the rewardsDistribution contract has approved the pool for at least the total owed.
- A withdraw call succeeded with one byte of code at the staker.
- Every account that ever staked, withdrew or was paid a reward here was listed, and the unclaimed rewards, code, blocklist and allowlist of those with rewards read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: said that the tokens held are the stake, as the lead asked on #4605.
- 2026-12-22: #4659: every guard on the claim path and the stake exit read; holder counts, coded holders and claims re-derived at the block; confirmed.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
