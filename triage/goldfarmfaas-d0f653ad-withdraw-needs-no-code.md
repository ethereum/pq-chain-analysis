---
id: goldfarmfaas-d0f653ad-withdraw-needs-no-code
format: 2
title: A staker whose account has code cannot withdraw its staked tokens
status: candidate
severity: INFORMATIONAL
justification: A staker whose account has code cannot withdraw its stake; an EIP-7702 delegation can be cleared.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  name: GoldFarmFaaS
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x27318b9165b0713a2342cc109ddabdee86b32840'
value:
  usd: 940
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell the staker to clear its delegation with its key and withdraw before it adopts code for good.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: iscontract
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: Address.isContract reads the code size of the account
  for:
  - what
  - evidence-1
- id: gate-call
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 706
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: noContract reverts unless the account has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 849
  has: function withdraw(uint256 amount) public updateReward(msg.sender) updateReward1(msg.sender) noContract(msg.sender) nonReentrant {
  says: withdraw carries noContract
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 855
  has: lpToken.safeTransfer(msg.sender, amount);
  says: withdraw pays the staker's own address
  for:
  - what
  - evidence-1
  - notes
- id: getreward-gated
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 871
  has: function getReward() public updateReward(msg.sender) noContract(msg.sender) {
  says: getReward also carries noContract
  for:
  - what
  - notes
- id: getreward1-gated
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 881
  has: function getReward1() public updateReward1(msg.sender) noContract(msg.sender) {
  says: getReward1 also carries noContract
  for:
  - what
  - notes
- id: claim-lp-ungated
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 981
  has: function ClaimLPReward() public {
  says: ClaimLPReward has no code gate
  for:
  - notes
- id: owner-save
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 978
  has: require(IERC20(_token).transfer(owner(), IERC20(_token).balanceOf(address(this))), "Error in retrieving tokens");
  says: the owner's token rescue sends tokens to owner()
  for:
  - notes
- id: receive-reverts
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  line: 749
  has: revert();
  says: receive rejects ETH
  for:
  - notes
- id: staker-code
  code: '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the staker''s account has code: an EIP-7702 delegation'
  for:
  - what
  - evidence-2
- id: staker-balance
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  is: 5282187308935
  says: the staker's recorded balance is 5,282,187,308,935 units of the LP token
  for:
  - notes
- id: lp-token
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: lpToken()(address)
  is: '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  says: the staked token is 0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2
  for:
  - notes
- id: lp-held
  call: '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  is: 5195090929871
  says: the farm holds 5,195,090,929,871 units of the LP token
  for:
  - evidence-2
  - notes
- id: reward-token
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: rewardToken()(address)
  is: '0x389999216860ab8e0175387a0c90e5c52522c945'
  says: the reward token is 0x389999216860ab8e0175387a0c90e5c52522c945
  for:
  - notes
- id: reward-held
  call: '0x389999216860ab8e0175387a0c90e5c52522c945'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  is: 0
  says: the farm holds no reward tokens
  for:
  - notes
- id: reward1-token
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: rewardToken1()(address)
  is: '0xf1b8762a7fa8c244e36f7234edf40cfae24394e3'
  says: the second reward token is 0xf1b8762a7fa8c244e36f7234edf40cfae24394e3
  for:
  - notes
- id: reward1-held
  call: '0xf1b8762a7fa8c244e36f7234edf40cfae24394e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  is: 0
  says: the farm holds no second reward tokens
  for:
  - notes
- id: earned
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: earned(address)(uint256)
  args:
  - '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  is: 999513224894462843770
  says: earned reports 999,513,224,894,462,843,770 raw reward units for the staker, but the farm holds none
  for:
  - notes
- id: lp-reward
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: lpTokenReward(address)(uint256)
  args:
  - '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  is: 0
  says: lpTokenReward for the staker is zero
  for:
  - notes
- id: withdraw-as-is
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: withdraw(uint256)()
  args:
  - 5195090929871
  from: '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  reverts_with: Contracts are not allowed to interact with the farm
  says: withdraw called from the staker reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: withdraw-cleared
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: withdraw(uint256)()
  args:
  - 5195090929871
  from: '0xbeeec84b8d10051b86089eb9138c2a619bc87c08'
  override:
    '0xbeeec84b8d10051b86089eb9138c2a619bc87c08':
      code: 0x
  is: 0x
  says: withdraw called from the staker succeeds once its code is cleared
  for:
  - what
  - evidence-2
  - justification
- id: withdraw-weth
  call: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  fn: withdraw(uint256)()
  args:
  - 5195090929871
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: Contracts are not allowed to interact with the farm
  says: withdraw called from a contract reverts at the code-size check
  for:
  - what
  - evidence-1
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-1
---

## What happens

GoldFarmFaaS keeps its staker's LP tokens and pays them out only in withdraw, which refuses a caller that has code. The staker's account already has code (an EIP-7702 delegation), so its stake is locked until it clears the delegation.

## Evidence

- The [verified source](https://etherscan.io/address/0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d#code) gates withdraw on noContract, which reverts unless the caller has no code.
- The [staker's account](https://etherscan.io/address/0xbeeec84b8d10051b86089eb9138c2a619bc87c08) is an EIP-7702 delegation; withdraw reverts from it and succeeds once its code is cleared.

## Reviewer notes

### Mechanism

noContract calls Address.isContract(account) (dire.sol lines 705-708), which reads extcodesize (line 397) and reverts with "Contracts are not allowed to interact with the farm" when it is not zero. withdraw(uint256) (lines 849-862) carries noContract(msg.sender) and transfers the staker's LP tokens with lpToken.safeTransfer(msg.sender, amount) (line 855). getReward and getReward1 (lines 871-889) also carry noContract and pay rewardToken and rewardToken1, but the farm holds none of either. ClaimLPReward (lines 981-990) has no gate, but lpTokenReward for this staker is zero. The owner's emergencySaveLostTokens sends tokens to owner() (lines 977-979), not to the staker. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and the staker can clear it with its key.

### Checks

- At block 26,663,900: the staker 0xbeeec84b8d10051b86089eb9138c2a619bc87c08 has 23 bytes of code, an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Its balanceOf is 5,282,187,308,935 LP-token units (DIREWOLF, 2 decimals), and the farm's lpToken balanceOf is 5,195,090,929,871, so withdraw of that amount is backed. withdraw(5,195,090,929,871) called from the staker reverts with "Contracts are not allowed to interact with the farm"; with a state override that clears the staker's code it succeeds. The farm holds no rewardToken (FEG) or rewardToken1 ($GOLD), so getReward and getReward1 pay nothing; lpTokenReward(staker) is 0. The farm holds 0.6 ETH, and receive() reverts (line 749), so no function sends ETH out.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.

### Questions

- Whose is the 0.6 ETH the farm holds (value.usd 940)? receive() reverts and no function sends ETH, so it is not the staker's LP stake; a reader of #3737 could not establish whose it is, and the merge gate wants value.whose on a confirmed card that holds value.
