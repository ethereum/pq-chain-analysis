---
id: stakingpool-54c532e3-claim-needs-no-code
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
  address: "0x54c532e367031f56c401c6024ac4abeff2b03534"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54c532e367031f56c401c6024ac4abeff2b03534#code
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
  storage: '0x54c532e367031f56c401c6024ac4abeff2b03534'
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
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x008cc2620000000000000000000000003619615e0a3ed87ada3b94587e043e446da5d4f2'
  is: '0x0000000000000000000000000000000000000000000000000a3a221b96024618'
  says: 0x3619615e has 0.736939 onETH of rewards unclaimed
  for:
  - notes
- id: plain
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x3d18b912'
  from: '0x3619615e0a3ed87ada3b94587e043e446da5d4f2'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x3d18b912'
  from: '0x3619615e0a3ed87ada3b94587e043e446da5d4f2'
  override:
    '0x3619615e0a3ed87ada3b94587e043e446da5d4f2':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x008cc2620000000000000000000000000bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
  is: '0x0000000000000000000000000000000000000000000000000174b13229858d36'
  says: 0x0bbdd27e has 0.104904 onETH of rewards unclaimed
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x3d18b912'
  from: '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
  reverts_with: No allowContract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x3d18b912'
  from: '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
  override:
    '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1':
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
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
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
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x3619615e0a3ed87ada3b94587e043e446da5d4f2"
  is: 0
  says: "the staker in the calls is not blocklisted"
  for:
  - notes
- id: allowlist-staker
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x3619615e0a3ed87ada3b94587e043e446da5d4f2"
  is: 0
  says: "the staker in the calls is not allowlisted"
  for:
  - notes
- id: allowlist-coded
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1"
  is: 0
  says: "the staker with code is not allowlisted"
  for:
  - what
  - justification
  - action
  - notes
- id: blocklist-coded
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "getConfig(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1"
  is: 0
  says: "the staker with code is not blocklisted"
  for:
  - notes
- id: rewards2-token
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "rewards2Token()(address)"
  is: '0x0000000000000000000000000000000000000000'
  says: "the optional second reward token is not set"
  for:
  - what
  - notes
- id: rewards-token
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "rewardsToken()(address)"
  is: '0xc1330acbbce97cb9695b7ee161c0f95b875a8b0f'
  says: "the reward token is onETH"
  for:
  - what
  - notes
- id: rewards-distribution
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: "rewardsDistribution()(address)"
  is: '0x901037e4e90d380c99dac5c792bb9320a65a2345'
  says: "rewards are paid from the rewards distribution contract"
  for:
  - what
  - notes
- id: governor
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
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
  - "0x54c532e367031f56c401c6024ac4abeff2b03534"
  is: 1087687865607858873
  says: "the rewards distribution has approved the pool for 1.08769 onETH"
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
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: "0xc00007b00000000000000000000000003619615e0a3ed87ada3b94587e043e446da5d4f2"
  from: '0x0000000000000000000000000000000000000001'
  is: '0x'
  says: "a third party can claim the uncoded staker's rewards through the pool"
  for:
  - what
  - notes
- id: stake-withdraw
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
  is: '0x'
  says: "a staker with code can still withdraw its stake through the pool"
  for:
  - what
  - notes
- id: stored-account
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  fn: earned(address)(uint256)
  args:
  - '0x97274c1a2ec3af8df3e7e842d49ed89a5dbb4ac0'
  is: 11347949938345299
  says: 0x97274c1a, which never sent the pool a transaction, has 0.0113479 onETH of rewards
  for:
  - notes
- id: stored-claims
  call: '0x54c532e367031f56c401c6024ac4abeff2b03534'
  data: '0x3d18b912'
  from: '0x97274c1a2ec3af8df3e7e842d49ed89a5dbb4ac0'
  is: 0x
  says: its claim goes through, as it has no code
  for:
  - notes
- id: head-code
  code: '0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on getReward, the coded refusal, the 27 holders with 1.07559 onETH, every guard and the stake exit re-run at the block; no other function pays the rewards."
  claims: "54fba2283e4e0ec4f152cb199f76ad932f4b60232d9e7a27d64293e03b88fd0c"
- who: "skylenet:T-01a2a10b-8d43-760d-810c-bfceb75812c9, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate refuses a coded caller unless the governor allows it; their-code and refused show a delegated staker refused today; stored-account backs the recounted 28 accounts"
  claims: "bef3565db329d01266157dae36be9ad354dc8c91dfeac4d75d7aeec095393eb3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "1ea87f402b04764f8a7d8215863d7142d23995276ce4ddf78ff1ea6f11f1dad8"
related: []
---

## What happens

This staking pool pays each staker's onETH rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The value at stake is the rewards owed. 1 staker already has code.

## Evidence

- [getReward](https://etherscan.io/address/0x569c1e3e128893431449d2c6c0dc156f33f49b68#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [A staker](https://etherscan.io/address/0x0bbdd27e2da45d2cf8bcbb43487a19ad08b393c1) with 0.104904 onETH of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x569c1e3e. getReward() and getReward(address), which a third party can call for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is allowlisted; rewards2Token is not set, and the rewardsDistribution contract has approved the pool for the rewardsToken. withdraw returns the stake and has no such check; exit pays rewards only through getReward(), and no other function transfers the rewardsToken to a staker. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and can change the rewards allowance on the rewardsDistribution contract with approvePool; the proxy's admin (a ProxyAdmin owned by the governor) can replace the code; nothing obliges any of them to.

At the block, 28 accounts have 1.08694 onETH of rewards that a claim would pay now; 1 of them has code, an EIP-7702 delegation, with 0.104904 onETH. A delegated account can clear its delegation with its key and then claim; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x3619615e, which has no code, can claim, and is refused once it has one byte of code. 0x0bbdd27e is refused as it is.
- A claim call from each account with rewards was run at the block: it succeeded for every account without code and reverted with No allowContract for the one with code.
- The guards were read at the block: allowContract is 0, no holder is blocklisted or allowlisted, rewards2Token is 0, and the rewardsDistribution contract has approved the pool for at least the total owed.
- A withdraw call from an account with code succeeded.
- Every account that ever sent the pool a transaction, appears in its events or calls, or is stored in its state was listed, and the unclaimed rewards, code, blocklist and allowlist of those with rewards read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4659: every guard on the claim path and the stake exit read; holder counts, coded holders and claims re-derived at the block; confirmed.
- 2026-12-23: #4734: recounted from every account the pool's state and events name: 28 accounts have rewards, 1.08694 onETH, not 27 and 1.07559; 0x97274c1a was missing.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
