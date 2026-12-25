---
id: stakingpool-67f6740f-claim-needs-no-code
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
  address: "0x67f6740f722afb340c7463654ad7b13bfbbe17d2"
  name: "StakingPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67f6740f722afb340c7463654ad7b13bfbbe17d2#code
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
action: 'Allow accounts with code with setConfig; a delegated staker can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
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
  - what
  - justification
  - action
  - notes
- id: plain-stake
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  fn: earned(address)(uint256)
  args:
  - '0x815fcf7e300a21fc3097e995feeb56fdec925b24'
  is: 198036620703681955483
  says: 0x815fcf7e has 198.0366 reward tokens unclaimed
  for:
  - evidence-2
  - notes
- id: plain
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  data: '0x3d18b912'
  from: '0x815fcf7e300a21fc3097e995feeb56fdec925b24'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  data: '0x3d18b912'
  from: '0x815fcf7e300a21fc3097e995feeb56fdec925b24'
  override:
    '0x815fcf7e300a21fc3097e995feeb56fdec925b24':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: stake-out
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000372ccc1b073a'
  from: '0x815fcf7e300a21fc3097e995feeb56fdec925b24'
  is: 0x
  override:
    '0x815fcf7e300a21fc3097e995feeb56fdec925b24':
      code: '0x00'
  says: an account with code can still take its stake out
  for:
  - what
  - notes
- id: allow-off
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  fn: getConfig(bytes32)(uint256)
  args:
  - 616c6c6f77436f6e747261637400000000000000000000000000000000000000
  is: 0
  says: allowContract is off
  for:
  - what
  - justification
  - notes
- id: governor
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  fn: governor()(address)
  is: '0x3d0a2a1dded59cc1ce1edf59295e1491748fd52b'
  says: the pool has one governor
  for:
  - action
  - notes
- id: governor-sets
  call: '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  data: '0x15fe96dc616c6c6f77436f6e7472616374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3d0a2a1dded59cc1ce1edf59295e1491748fd52b'
  is: 0x
  says: the governor can allow accounts with code
  for:
  - what
  - action
  - notes
- id: allowance
  call: '0xd5ee7f431ffb7f03a19cfae69a1e75a450ec2021'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2b74eb5a4e59b87d20cd03c3df2a5150d0651b90'
  - '0x67f6740f722afb340c7463654ad7b13bfbbe17d2'
  is: 3556372694687006466752
  says: the rewards contract lets the pool take 3,556.37 reward tokens
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1e6-13f3-72b2-b931-13870a8721d5, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the proxy runs the gated code, getReward refuses a staker with code unless the governor sets allowContract or the allowlist (run through the proxy), withdraw still returns the stake, the governor can set it, and no other card covers this address"
  claims: "1e921a51495eef4ff89a4b551a9420151cd6b20a5606f1dbb85f89d3e039f32a"
related: []
---

## What happens

This staking pool pays a staker's rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The value at stake is the rewards owed.

## Evidence

- [getReward](https://etherscan.io/address/0xe7499c938afecc334c4e7748e47b5b4189854841#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [The contract](https://etherscan.io/address/0x67f6740f722afb340c7463654ad7b13bfbbe17d2#code) lets 0x815fcf7e claim its 198.04 reward tokens today, but refuses it once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xe7499c93. getReward() and getReward(address), which any account can call for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is on the allowlist. withdraw returns the stake and has no such check; exit withdraws and then claims, so it fails with the claim. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and the proxy's admin can replace the code; nothing obliges either to.

### Checks

- eth_getCode at block 26,660,000: 1,624 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xe7499c938afecc334c4e7748e47b5b4189854841
- EIP-1967 admin slot at block 26,660,000: 0x46e121f847adbff154a6f9d8abd37ade6db472da
- Sourcify for 0x67f6740f722afb340c7463654ad7b13bfbbe17d2: verified, name AdminUpgradeabilityProxy
- Sourcify for 0xe7499c938afecc334c4e7748e47b5b4189854841: verified, name StakingPool
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Every account that ever sent the pool a transaction or moved a token with it was listed, and its unclaimed rewards and code read at the block: four accounts have 3,723.47 reward tokens in all; none has code. Each claim succeeds when it is run alone. Together they ask for more than the 3,556.37 the rewards contract (0x2b74eb5a) lets the pool take.
- allowContract is 0, rewards2Token is not set, and none of the four is on the blocklist or the allowlist.
- The reward token (0xd5ee7f43) has no price source here, so the value on this card leaves it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4766: filed as a PQ-26 candidate: found by listing the proxies that delegate-call the 291 implementations left out on #4710.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; no refused account is established at 26,699,774.
