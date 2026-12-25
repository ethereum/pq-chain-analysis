---
id: stakingpool-5e60d734-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their onETH rewards'
status: confirmed
severity: INFORMATIONAL
justification: 'The only claim refuses an account with code; 1 account with rewards already has some. The governor can allow it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5e60d73437accc3294a8edf59639c1dc1baf0d75"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e60d73437accc3294a8edf59639c1dc1baf0d75#code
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
  storage: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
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
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x008cc26200000000000000000000000056edfa4bff12a8d5352523bb1cf4155335aaf8a3'
  is: '0x000000000000000000000000000000000000000000000000010be83eb7fa1316'
  says: 0x56edfa4b has 0.0754092 onETH of rewards unclaimed
  for:
  - notes
- id: plain
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x3d18b912'
  from: '0x56edfa4bff12a8d5352523bb1cf4155335aaf8a3'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x3d18b912'
  from: '0x56edfa4bff12a8d5352523bb1cf4155335aaf8a3'
  override:
    '0x56edfa4bff12a8d5352523bb1cf4155335aaf8a3':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x008cc26200000000000000000000000024b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8'
  is: '0x00000000000000000000000000000000000000000000000000a2a967aa66757a'
  says: 0x24b27dcd has 0.0457852 onETH of rewards unclaimed
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x3d18b912'
  from: '0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8'
  reverts_with: No allowContract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: '0x3d18b912'
  from: '0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8'
  override:
    '0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8':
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
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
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
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x56edfa4bff12a8d5352523bb1cf4155335aaf8a3"
  is: 0
  says: "the staker in the calls is not blocklisted"
  for:
  - notes
- id: allowlist-staker
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x56edfa4bff12a8d5352523bb1cf4155335aaf8a3"
  is: 0
  says: "the staker in the calls is not allowlisted"
  for:
  - notes
- id: allowlist-coded
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8"
  is: 0
  says: "the staker with code is not allowlisted"
  for:
  - what
  - justification
  - action
  - notes
- id: blocklist-coded
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8"
  is: 0
  says: "the staker with code is not blocklisted"
  for:
  - notes
- id: rewards2-token
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "rewards2Token()(address)"
  is: '0x0000000000000000000000000000000000000000'
  says: "the optional second reward token is not set"
  for:
  - what
  - notes
- id: rewards-token
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "rewardsToken()(address)"
  is: '0xc1330acbbce97cb9695b7ee161c0f95b875a8b0f'
  says: "the reward token is onETH"
  for:
  - what
  - notes
- id: rewards-distribution
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  fn: "rewardsDistribution()(address)"
  is: '0x901037e4e90d380c99dac5c792bb9320a65a2345'
  says: "rewards are paid from the rewards distribution contract"
  for:
  - what
  - notes
- id: governor
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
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
  - "0x5e60d73437accc3294a8edf59639c1dc1baf0d75"
  is: 216573883066179754
  says: "the rewards distribution has approved the pool for 0.216574 onETH"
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
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: "0xc00007b000000000000000000000000056edfa4bff12a8d5352523bb1cf4155335aaf8a3"
  from: '0x0000000000000000000000000000000000000001'
  is: '0x'
  says: "a third party can claim the uncoded staker's rewards through the pool"
  for:
  - what
  - notes
- id: stake-withdraw
  call: '0x5e60d73437accc3294a8edf59639c1dc1baf0d75'
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: '0x2d2f80ecb07f01532c044d1423bb930f9ba4f700'
  is: '0x'
  override:
    '0x2d2f80ecb07f01532c044d1423bb930f9ba4f700':
      code: '0x00'
  says: "withdraw succeeds with one byte of code at the staker"
  for:
  - what
  - notes
- id: head-code
  code: '0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on getReward, the coded refusal, the 12 holders with 0.176299 onETH, every guard and the stake exit re-run at the block; no other function pays the rewards."
  claims: "238f9d1407ca79822e7d8daaee38094e046f59192a061b9804cb81c3044b8381"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "8f1de1fc2ebfaaa3e978222e6d7fbb7cd28dd7d6aef242a068408568d6fd0d72"
related: []
---

## What happens

This staking pool pays each staker's onETH rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The value at stake is the rewards owed. 1 staker already has code.

## Evidence

- [getReward](https://etherscan.io/address/0x569c1e3e128893431449d2c6c0dc156f33f49b68#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [A staker](https://etherscan.io/address/0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8) with 0.0457852 onETH of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x569c1e3e. getReward() and getReward(address), which a third party can call for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is allowlisted; rewards2Token is not set, and the rewardsDistribution contract has approved the pool for the rewardsToken. withdraw returns the stake and has no such check; exit pays rewards only through getReward(), and no other function transfers the rewardsToken to a staker. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and can change the rewards allowance on the rewardsDistribution contract with approvePool; the proxy's admin (a ProxyAdmin owned by the governor) can replace the code; nothing obliges any of them to.

At the block, 12 accounts have 0.176299 onETH of rewards that a claim would pay now; 1 of them has code, an EIP-7702 delegation, with 0.0457852 onETH. A delegated account can clear its delegation with its key and then claim; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x56edfa4b, which has no code, can claim, and is refused once it has one byte of code. 0x24b27dcd is refused as it is.
- A claim call from each account with rewards was run at the block: it succeeded for every account without code and reverted with No allowContract for the one with code.
- The guards were read at the block: allowContract is 0, no holder is blocklisted or allowlisted, rewards2Token is 0, and the rewardsDistribution contract has approved the pool for at least the total owed.
- A withdraw call succeeded with one byte of code at the staker.
- Every account that ever staked, withdrew or was paid a reward here was listed, and the unclaimed rewards, code, blocklist and allowlist of those with rewards read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4659: every guard on the claim path and the stake exit read; holder counts, coded holders and claims re-derived at the block; confirmed.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 12 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x24b27dcd4b2da3e094a6e41f98a2bdf5dfa72aa8.
