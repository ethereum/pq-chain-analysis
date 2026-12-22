---
id: stakingpool-19eb6536-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their onETH rewards'
status: candidate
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
reviews: []
related: []
---

## What happens

This staking pool pays each staker's onETH rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The USDC it holds is that stake, not rewards.

## Evidence

- [getReward](https://etherscan.io/address/0x569c1e3e128893431449d2c6c0dc156f33f49b68#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [The contract](https://etherscan.io/address/0x19eb6536777713acdaca8dd9a3ad9843d74e9e3b#code) lets 0x2544f859, with 0.0166349 onETH of rewards unclaimed, leave today, but not once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x569c1e3e. getReward() and getReward(address), which anyone can call for a staker, both read the staker's code hash and pay only the staker. withdraw returns the stake and has no such check. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 2 accounts have 0.0166932 onETH of rewards that a claim would pay now; none of them has code. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2544f859, which has no code, can leave, and is refused once it has one byte of code.
- Every account that ever sent the pool a transaction or moved a token with it was listed, and its unclaimed rewards and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: said that the tokens held are the stake, as the lead asked on #4605.
