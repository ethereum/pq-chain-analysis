---
id: stakingpool-cb8429f2-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their MATTER rewards'
status: confirmed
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
- id: blocklist-gate
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: "Mining.sol"
  line: 341
  has: "require(getConfigA(_blocklist_, acct) == 0, 'In blocklist');"
  says: "a blocklisted staker is refused before the code check"
  for:
  - what
  - notes
- id: claim-route
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: "Mining.sol"
  lines: [337, 339]
  has: "function getReward() virtual override public { getRewardA(msg.sender); }"
  says: "getReward() routes to the code-gated getRewardA(acct)"
  for:
  - what
  - evidence-1
  - notes
- id: exit-route
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: "Mining.sol"
  lines: [163, 166]
  has: "function exit() virtual override public { withdraw(_balances[msg.sender]); getReward(); }"
  says: "exit withdraws the stake and pays rewards only through getReward()"
  for:
  - what
  - evidence-1
  - notes
- id: set-allowlist
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: "Include.sol"
  line: 1790
  has: "function setConfigA(bytes32 key, address addr, uint value) public governance {"
  says: "the governor can allow one account with code with setConfigA"
  for:
  - what
  - action
  - notes
- id: approve-pool
  source: '0x86453608e3de724f86fc0ee274890dec8a6837bb'
  file: "Mining.sol"
  line: 932
  has: "function approvePool(address pool, uint amount) public governance {"
  says: "the rewards distribution governor can change the pool's allowance"
  for:
  - what
  - notes
- id: allow-contract
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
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
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "getConfigA(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0xa1667439b3d21df1371d813544355b2edbc935ac"
  is: 0
  says: "the staker in the calls is not blocklisted"
  for:
  - notes
- id: allowlist-staker
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "getConfigA(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0xa1667439b3d21df1371d813544355b2edbc935ac"
  is: 0
  says: "the staker in the calls is not allowlisted"
  for:
  - notes
- id: allowlist-coded
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "getConfigA(bytes32,address)(uint256)"
  args:
  - "616c6c6f776c6973740000000000000000000000000000000000000000000000"
  - "0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd"
  is: 0
  says: "the staker with code is not allowlisted"
  for:
  - what
  - justification
  - action
  - notes
- id: blocklist-coded
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "getConfigA(bytes32,address)(uint256)"
  args:
  - "626c6f636b6c6973740000000000000000000000000000000000000000000000"
  - "0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd"
  is: 0
  says: "the staker with code is not blocklisted"
  for:
  - notes
- id: rewards2-token
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "rewards2Token()(address)"
  is: '0x0000000000000000000000000000000000000000'
  says: "the optional second reward token is not set"
  for:
  - what
  - notes
- id: rewards-token
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "rewardsToken()(address)"
  is: '0x9b99cca871be05119b2012fd4474731dd653febe'
  says: "the reward token is MATTER"
  for:
  - what
  - notes
- id: rewards-distribution
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "rewardsDistribution()(address)"
  is: '0x04eeaf041beb5f977811d6caef2d82f1a82fc5c1'
  says: "rewards are paid from the rewards distribution contract"
  for:
  - what
  - notes
- id: governor
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "governor()(address)"
  is: '0xca70014dd4fa26ec92b8093794edfa3616ba97c0'
  says: "the governor is the EOA 0xca70014dd4fa26ec92b8093794edfa3616ba97c0"
  for:
  - what
  - action
  - notes
- id: governor-nonce
  nonce: '0xca70014dd4fa26ec92b8093794edfa3616ba97c0'
  min: 1
  says: "the governor's key has sent transactions"
  for:
  - action
  - notes
- id: admin-nonce
  nonce: '0x71b81836e1fa9a947be1cad39b548c7e561b0338'
  min: 1
  says: "the proxy admin's key has sent transactions"
  for:
  - what
  - notes
- id: rewards-allowance
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: "allowance(address,address)(uint256)"
  args:
  - "0x04eeaf041beb5f977811d6caef2d82f1a82fc5c1"
  - "0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227"
  is: 256651449742627090531821
  says: "the rewards distribution has approved the pool for 256,651.45 MATTER"
  for:
  - what
  - notes
- id: rewards-balance
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x04eeaf041beb5f977811d6caef2d82f1a82fc5c1"
  is: 19697659419506700329331852
  says: "the rewards distribution holds 19,697,659.42 MATTER"
  for:
  - what
  - notes
- id: anyone-claims
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: "0xc4da5a07000000000000000000000000a1667439b3d21df1371d813544355b2edbc935ac"
  from: '0x0000000000000000000000000000000000000001'
  is: '0x'
  says: "a third party can claim the uncoded staker's rewards through the pool"
  for:
  - what
  - notes
- id: stake-withdraw
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  is: '0x'
  says: "a staker with code can still withdraw its stake through the pool"
  for:
  - what
  - notes
- id: compound-gate
  source: '0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2'
  file: "Mining.sol"
  lines: [361, 365]
  has: "function compound() virtual public nonReentrant updateReward(msg.sender) { // only for pool3 require(getConfigA(_blocklist_, msg.sender) == 0, 'In blocklist'); bool isContract = msg.sender.isContract(); require(!isContract || config[_allowContract_] != 0 || getConfigA(_allowlist_, msg.sender) != 0, 'No allowContract'); require(stakingToken == rewardsToken, 'not pool3');"
  says: "compound carries the same blocklist and code checks"
  for:
  - what
  - evidence-1
  - notes
- id: compound-coded
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: "0xf69e2046"
  from: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
  reverts_with: No allowContract
  says: "the staker with code is refused by compound too"
  for:
  - what
  - evidence-1
  - notes
- id: compound-plain
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  data: "0xf69e2046"
  from: '0xa1667439b3d21df1371d813544355b2edbc935ac'
  is: '0x'
  says: "an uncoded staker can compound its reward into stake"
  for:
  - notes
- id: eco-addr
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "getConfig(bytes32)(uint256)"
  args:
  - "65636f4164647200000000000000000000000000000000000000000000000000"
  is: 921432314773174086530791504818711904579318527404
  says: "the configured eco address is 0xa1667439b3d21df1371d813544355b2edbc935ac"
  for:
  - notes
- id: eco-earned
  call: '0xcb8429f22541e8f5cd8ea6c20bffdce7cda65227'
  fn: "earned(address)(uint256)"
  args:
  - "0xa1667439b3d21df1371d813544355b2edbc935ac"
  is: 80002330629885271095111
  says: "the eco address has 80,002.33 MATTER of rewards owed"
  for:
  - notes
- id: head-code
  code: '0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on getRewardA, the coded refusal, the 23 holders with 256,651.45 MATTER, compound, every guard and the stake exit re-run at the block."
  claims: "468226232b39ce4d168e99b0072c55189efea9c3f2988d1c88fc4466db4ffb51"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "e3d8c2c7b29eea5d06a2c33b3b232cc5ce4f3ddece7c1c7bfb8e4b338d014add"
related: []
---

## What happens

This staking pool pays each staker's MATTER rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The value at stake is the rewards owed. 1 staker already has code.

## Evidence

- [getRewardA](https://etherscan.io/address/0x2ee6ad8fdad5850f730f8e390da1707b8711a8e2#code) refuses to pay an account that has code, unless the governor has allowed it. compound() carries the same check and stakes the reward instead of paying it out.
- [A staker](https://etherscan.io/address/0x8d1b28afff0d6d5f6d87e55ee19f1b5358e336cd) with 2,326.73 MATTER of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x2ee6ad8f. getReward() and getRewardA(address), which a third party can call for a staker, both read the staker's code hash and pay only the staker. Before paying they refuse a blocklisted staker, and a staker with code unless allowContract is set or the staker is allowlisted; rewards2Token is not set, and the rewardsDistribution contract has approved the pool for the rewardsToken. compound() carries the same blocklist and code checks and stakes the reward instead of paying it out; stakingToken and rewardsToken are both MATTER here, and the configured eco address 0xa1667439 receives a share of each reward update and is one of the holders. withdraw returns the stake and has no such check; exit pays rewards only through getReward(), and no other function pays the rewards to a staker. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfigA, and change the rewards allowance on the rewardsDistribution contract with approvePool; the proxy's admin can replace the code; nothing obliges them to.

At the block, 23 accounts have 256,651.45 MATTER of rewards that a claim would pay now; 1 of them has code, an EIP-7702 delegation, with 2,326.73 MATTER. A delegated account can clear its delegation with its key and then claim; code adopted in place under EIP-8298 would stay. The eco address is one of the 23, with 80,002.33 MATTER owed. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100); none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xa1667439, which has no code, can claim, and is refused once it has one byte of code. 0x8d1b28af is refused as it is.
- A claim call from each account with rewards ran at the block: it succeeded without code and reverted with No allowContract for the one with code.
- The guards were read at the block: allowContract is 0, no holder is blocklisted or allowlisted, rewards2Token is 0, and the rewardsDistribution contract has approved the pool for the total owed.
- A withdraw call from an account with code succeeded.
- Every account that staked, withdrew or was paid a reward here was listed, and the unclaimed rewards, code, blocklist and allowlist of those with rewards read at the block. The eco address was included.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4659: every guard on the claim path and the stake exit read; holder counts, coded holders and claims re-derived at the block; confirmed.
- 2026-12-23: #4773: code read at the head (26,691,755): an EIP-7702 delegation.
