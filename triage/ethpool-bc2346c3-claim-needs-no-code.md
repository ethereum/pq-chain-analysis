---
id: ethpool-bc2346c3-claim-needs-no-code
format: 2
title: 'Stakers whose account has code cannot claim their onETH rewards'
status: candidate
severity: INFORMATIONAL
justification: 'The only claim refuses an account with code; 2 accounts with rewards already have some. The governor can allow it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbc2346c3c7f3998a12a1c8e7be44734ecc832763"
  name: "EthPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc2346c3c7f3998a12a1c8e7be44734ecc832763#code
  proxy_of: '0x497338112ea688109203629311b78e537d7949dc'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9469f2cf03148ab166cb31473ed400fa5323482f"
value:
  usd: 18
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
  storage: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000497338112ea688109203629311b78e537d7949dc'
  says: the proxy runs the code at 0x49733811
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 918
  has: require(!isContract || config[_allowContract_] != 0 || getConfig(_allowlist_, acct) != 0, 'No allowContract');
  says: the claim refuses an account with code unless the governor allowed it
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 215
  has: codehash := extcodehash(account)
  says: the check reads the account's code hash
  for:
  - what
  - evidence-1
- id: exit-getreward
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 914
  has: function getReward(address payable acct) virtual public
  says: getReward is the exit
  for:
  - what
  - evidence-1
- id: pay
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 926
  has: rewardsToken.safeTransferFrom(rewardsDistribution, acct, reward);
  says: the reward goes to the staker
  for:
  - what
  - notes
- id: plain-stake
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x008cc262000000000000000000000000f6a3e5f9fa9023b546d76dc4f2f664fbe27c0ac7'
  is: '0x0000000000000000000000000000000000000000000000001fa8cc4dd4707b80'
  says: 0xf6a3e5f9 has 2.2813 onETH of rewards unclaimed
  for:
  - notes
- id: plain
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x3d18b912'
  from: '0xf6a3e5f9fa9023b546d76dc4f2f664fbe27c0ac7'
  is: 0x
  says: a staker without code can claim through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x3d18b912'
  from: '0xf6a3e5f9fa9023b546d76dc4f2f664fbe27c0ac7'
  override:
    '0xf6a3e5f9fa9023b546d76dc4f2f664fbe27c0ac7':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x634775efe2d77ff787fa843a57e752b9bd515f41'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x008cc262000000000000000000000000634775efe2d77ff787fa843a57e752b9bd515f41'
  is: '0x000000000000000000000000000000000000000000000000004e3b409317b224'
  says: 0x634775ef has 0.0220202 onETH of rewards unclaimed
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x3d18b912'
  from: '0x634775efe2d77ff787fa843a57e752b9bd515f41'
  reverts_with: No allowContract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  data: '0x3d18b912'
  from: '0x634775efe2d77ff787fa843a57e752b9bd515f41'
  override:
    '0x634775efe2d77ff787fa843a57e752b9bd515f41':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake-out
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 745
  has: function withdraw(uint256 amount) virtual override public nonReentrant updateReward(msg.sender)
  says: withdraw carries no check of the caller's code
  for:
  - what
  - notes
- id: allow
  source: '0x497338112ea688109203629311b78e537d7949dc'
  file: EthPool.sol
  line: 589
  has: function setConfig(bytes32 key, uint value) external governance
  says: the governor can set allowContract
  for:
  - what
  - justification
  - action
  - notes
- id: total-stake
  call: '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  fn: totalSupply()(uint256)
  args: []
  is: 11875000000000000
  says: the pool records 0.011875 WETH of stake in all
  for:
  - what
  - notes
- id: held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc2346c3c7f3998a12a1c8e7be44734ecc832763'
  is: 11875000000000000
  says: the pool holds 0.011875 WETH, the same amount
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

This staking pool pays each staker's onETH rewards only when the staker's account has no code. A staker whose account moves to code can still take its stake out, but not its rewards, until the pool's governor allows it. The WETH it holds is that stake, not rewards. 2 stakers already have code.

## Evidence

- [getReward](https://etherscan.io/address/0x497338112ea688109203629311b78e537d7949dc#code) refuses to pay an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [A staker](https://etherscan.io/address/0x634775efe2d77ff787fa843a57e752b9bd515f41) with 0.0220202 onETH of rewards unclaimed already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x49733811. getReward() and getReward(address), which anyone can call for a staker, both read the staker's code hash and pay only the staker. withdraw returns the stake and has no such check. Unclaimed rewards stay recorded per account. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 19 accounts have 2.60076 onETH of rewards that a claim would pay now; 2 of them have code, all of it EIP-7702 delegations, with 0.0220825 onETH. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xf6a3e5f9, which has no code, can leave, and is refused once it has one byte of code. 0x634775ef is refused as it is.
- Every account that ever sent the pool a transaction or moved a token with it was listed, and its unclaimed rewards and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: said that the tokens held are the stake, as the lead asked on #4605.
