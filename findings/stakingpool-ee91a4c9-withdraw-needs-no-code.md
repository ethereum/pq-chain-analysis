---
id: stakingpool-ee91a4c9-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim this pool''s rewards'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then the claim refuses it until the governor allows it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee91a4c96004114b335435bcada1e2a9b74178b2"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee91a4c96004114b335435bcada1e2a9b74178b2#code
  proxy_of: "0xe7499c938afecc334c4e7748e47b5b4189854841"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x46e121f847adbff154a6f9d8abd37ade6db472da"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Raise the rewards allowance with approvePool and allow accounts with code with setConfig; a delegated staker can clear its delegation.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e7499c938afecc334c4e7748e47b5b4189854841'
  says: the proxy runs the code at 0xe7499c93
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xe7499c938afecc334c4e7748e47b5b4189854841'
  file: StakingPool.sol
  line: 923
  has: require(!isContract || config[_allowContract_] != 0 || getConfig(_allowlist_, acct) != 0, 'No allowContract');
  says: the claim refuses an account with code unless the governor allowed it
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit
  source: '0xe7499c938afecc334c4e7748e47b5b4189854841'
  file: StakingPool.sol
  line: 919
  has: function getReward(address payable acct) virtual public nonReentrant updateReward(acct)
  says: getReward is the claim
  for:
  - what
  - evidence-1
- id: pay
  source: '0xe7499c938afecc334c4e7748e47b5b4189854841'
  file: StakingPool.sol
  line: 931
  has: rewardsToken.safeTransferFrom(rewardsDistribution, acct, reward);
  says: the reward goes to the staker
  for:
  - what
  - notes
- id: allow
  source: '0xe7499c938afecc334c4e7748e47b5b4189854841'
  file: StakingPool.sol
  line: 589
  has: function setConfig(bytes32 key, uint value) external governance
  says: the governor can set allowContract
  for:
  - evidence-3
  - what
  - justification
  - action
  - notes
- id: reward-owed
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: earned(address)(uint256)
  args:
  - '0xa1667439b3d21df1371d813544355b2edbc935ac'
  is: 909156909983951371460
  says: 0xa1667439 has 909.16 reward tokens unclaimed
  for:
  - evidence-2
  - notes
- id: holder-code
  code: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  is: empty
  says: the account owed the rewards has no code at the block
  for:
  - what
  - notes
- id: coded
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  override:
    '0xa1667439b3d21df1371d813544355b2edbc935ac':
      code: '0x00'
  reverts_with: No allowContract
  says: the claim refuses the account once it has one byte of code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: claim-fails
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  reverts_with: 'SafeERC20: low-level call failed'
  says: the claim reverts today because the rewards contract's allowance is short
  for:
  - what
  - evidence-2
  - notes
- id: owed-total
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: rewards(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 909156909983951474204
  says: the pool's own total of unpaid rewards is what 0xa1667439 is owed, so nobody else is owed any
  for:
  - what
  - notes
- id: period-over
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: periodFinish()(uint256)
  is: 1621148400
  says: rewards stopped accruing in May 2021
  for:
  - notes
- id: claim-with-allowance
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  is: 0x
  override:
    '0xd5ee7f431ffb7f03a19cfae69a1e75a450ec2021':
      stateDiff:
        '0xba3e638d4a16bf4d2ddd0309467a7e2eb523894ea09bcc57050b6cb98fde2dc2': '0x00000000000000000000000000000000000000000000021e19e0c9bab2400000'
  says: with an allowance of 10,000 MATTER set, the claim passes for the account without code
  for:
  - what
  - evidence-2
  - action
  - notes
- id: coded-with-allowance
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x3d18b912'
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  reverts_with: No allowContract
  override:
    '0xd5ee7f431ffb7f03a19cfae69a1e75a450ec2021':
      stateDiff:
        '0xba3e638d4a16bf4d2ddd0309467a7e2eb523894ea09bcc57050b6cb98fde2dc2': '0x00000000000000000000000000000000000000000000021e19e0c9bab2400000'
    '0xa1667439b3d21df1371d813544355b2edbc935ac':
      code: '0x00'
  says: with that allowance, the claim still refuses the account once it has code
  for:
  - what
  - justification
  - action
  - notes
- id: allow-off
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: getConfig(bytes32)(uint256)
  args:
  - 616c6c6f77436f6e747261637400000000000000000000000000000000000000
  is: 0
  says: allowContract is off
  for:
  - what
  - justification
  - notes
- id: allowance
  call: '0xd5ee7f431ffb7f03a19cfae69a1e75a450ec2021'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2b74eb5a4e59b87d20cd03c3df2a5150d0651b90'
  - '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  is: 908436202985528877949
  says: the rewards contract lets the pool take 908.44 reward tokens
  for:
  - evidence-2
  - notes
- id: rewards-dist
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: rewardsDistribution()(address)
  is: '0x2b74eb5a4e59b87d20cd03c3df2a5150d0651b90'
  says: the pool takes its rewards from 0x2b74eb5a
  for:
  - evidence-2
  - notes
- id: governor
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: governor()(address)
  is: '0x3d0a2a1dded59cc1ce1edf59295e1491748fd52b'
  says: the pool has one governor
  for:
  - action
  - notes
- id: governor-sets
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x15fe96dc616c6c6f77436f6e7472616374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3d0a2a1dded59cc1ce1edf59295e1491748fd52b'
  is: 0x
  says: the governor can allow accounts with code
  for:
  - evidence-3
  - what
  - action
  - notes
- id: rd-governor
  call: '0x2b74eb5a4e59b87d20cd03c3df2a5150d0651b90'
  fn: governor()(address)
  is: '0xca70014dd4fa26ec92b8093794edfa3616ba97c0'
  says: the rewards contract has one governor
  for:
  - evidence-3
  - action
  - notes
- id: rd-approve
  source: '0xcdda703169d0dbbb5d0558e36a114b5a52edde6d'
  file: Mine.sol
  line: 611
  has: function approvePool(address pool, uint amount) public governance
  says: the rewards contract's governor approves the pool's allowance
  for:
  - evidence-3
  - action
  - notes
- id: stake
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: totalSupply()(uint256)
  is: 308609016578307551407
  says: the pool holds 308.609 LP tokens staked
  for:
  - what
  - notes
- id: staking-token
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  fn: stakingToken()(address)
  is: '0xaac10f733ad4956ea06de98945be2e7272e06228'
  says: the stake is a Uniswap V2 LP token
  for:
  - notes
- id: staker
  code: '0x790a6c3c8f66bf7b10ef183eb587842c12b3af7c'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: one staker has an EIP-7702 delegation
  for:
  - notes
- id: stake-out
  call: '0xee91a4c96004114b335435bcada1e2a9b74178b2'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000002aaac021e1e613c3'
  from: '0x790a6c3c8f66bf7b10ef183eb587842c12b3af7c'
  is: 0x
  override:
    '0x790a6c3c8f66bf7b10ef183eb587842c12b3af7c':
      code: '0x00'
  says: an account with code can still take its stake out
  for:
  - what
  - notes
- id: governor-live
  nonce: '0x3d0a2a1dded59cc1ce1edf59295e1491748fd52b'
  min: 1
  says: the pool's governor is a live account
  for:
  - action
  - notes
- id: rd-governor-live
  nonce: '0xca70014dd4fa26ec92b8093794edfa3616ba97c0'
  min: 1
  says: the rewards contract's governor is a live account
  for:
  - action
  - notes
sources:
- who: "skylenet:T-01a2a210-4800-70a3-ac67-53ecd672e57d, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check reads as stated at the block; one account is owed, by the pool total. With the allowance raised its claim passes, and with code it reverts with No allowContract. The third bullet rests on approvePool and setConfig, both governance functions."
  claims: "bca54c4731d8d386c8b1f7defbf839366032b0dbc1dc85455e8626c98293bde6"
related:
- stakingpool-67f6740f-claim-needs-no-code
---

## What happens

This pool keeps LP tokens staked and owes MATTER rewards to one account. getReward refuses an account that has code. Today the claim reverts because the rewards contract's allowance is short; its governor can raise it, and the pool's governor can allow accounts with code. Stake can be withdrawn.

## Evidence

- [getReward](https://etherscan.io/address/0xe7499c938afecc334c4e7748e47b5b4189854841#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [The pool](https://etherscan.io/address/0xee91a4c96004114b335435bcada1e2a9b74178b2#code) owes 909.16 MATTER to 0xa1667439, but the claim reverts because the rewards contract's allowance is 0.72 MATTER short.
- [The rewards contract](https://etherscan.io/address/0xcdda703169d0dbbb5d0558e36a114b5a52edde6d#code) lets its governor raise the pool's allowance with approvePool; the pool's governor can allow accounts with code with setConfig.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xe7499c93. getReward() and getReward(address), which can be called for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is on the allowlist. The only account owed rewards is 0xa1667439, the pool's configured eco address, with 909.16 MATTER; it has no code. The pool's stake is 308.609016578307551407 LP tokens of 0xaac10f73, held by three accounts: 0xa1667439 (0.000089 LP, no code), 0x790a6c3c (3.074 LP, an EIP-7702 delegation) and 0x789fb9af (305.534 LP, no code). withdraw returns the stake and has no such check. getReward pays by rewardsToken.safeTransferFrom(rewardsDistribution, acct, reward). The rewards contract 0x2b74eb5a is a RewardsDistributor proxy; its allowance to this pool is 908.44 MATTER, 0.72 less than the reward owed, so its claim reverts today. Both governors are live accounts: the rewards distributor's governor 0xca70014d can raise the allowance with approvePool, and the pool's governor 0x3d0a2a1d can allow accounts with code with setConfig; the proxy's admin 0x46e121f8 can replace the code. Nothing obliges them to.

### Checks

- eth_getCode at block 26,660,000: 1,624 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xe7499c938afecc334c4e7748e47b5b4189854841
- EIP-1967 admin slot at block 26,660,000: 0x46e121f847adbff154a6f9d8abd37ade6db472da
- Sourcify for 0xee91a4c96004114b335435bcada1e2a9b74178b2: verified, name AdminUpgradeabilityProxy
- Sourcify for 0xe7499c938afecc334c4e7748e47b5b4189854841: verified, name StakingPool
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- rewardsDistribution() is 0x2b74eb5a, a RewardsDistributor proxy; its allowance to this pool is 908.44 MATTER, 0.72 short of the reward owed. getReward() from 0xa1667439 reverts with SafeERC20: low-level call failed; with one byte of code it reverts with No allowContract.
- The same code stands at 0x67f6740f722afb340c7463654ad7b13bfbbe17d2 (the parent entry) and at 0x7ce706ffbe8a6639276a9d09b082624148c4162d.
- Second reader: all 36 accounts that ever used this pool or its twin were read at the block. Only 0xa1667439 is owed rewards; the pool's own total, rewards(address(0)), is larger by 102,744 wei of rounding. The stakes add up to totalSupply().
- With the pool's allowance set to 10,000 MATTER in a call, 0xa1667439's claim passes, and with code on the account it reverts with No allowContract.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed from #4793, a search for copies in use of the entries filed since #4771: this proxy runs the same code as stakingpool-67f6740f-claim-needs-no-code and holds stakes and owed rewards.
- 2026-12-23: checked for #4823 by a second reader: the owed accounts counted from the pool's state, the claim run with a raised allowance; confirmed.
