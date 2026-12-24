---
id: goldfarmfaas-d0f653ad-withdraw-needs-no-code
format: 2
title: A staker whose account has code cannot withdraw its staked tokens
status: confirmed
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
  whose: operator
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
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw, getReward and getReward1 carry noContract, which reverts for a caller with code; the staker's account already holds an EIP-7702 delegation, and withdraw reverts from it and passes once its code is cleared. ClaimLPReward pays nothing to this staker, and the owner's rescues pay the owner, not the staker. The 0.6 ETH reached the farm's address before the farm existed, and the farm is the owner's first contract (nonce 0 before the block, 1 after), so whose: operator is the reading the checks support; no staker can take that ETH."
  claims: "64dee3abe1e31727d52c943cc92c7a61c813daccbb22331be4e9152f5f3a0cc6"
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
- id: owner-recover
  source: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  file: dire.sol
  lines:
  - 741
  - 744
  has: _token.safeTransfer(owner(), amount);
  says: the owner can also send any amount of any token, the LP token included, to owner() once the farm's duration has passed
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
- id: eth-arrival
  tx: '0x78a8133fb64783d2a54dfaf15902c5432b214060081b47d175d3528334735c43'
  to: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  ok: true
  says: 0x3e5f2c0e08fbf49e225c729df38249bbe01c06fe sent the 0.6 ETH to this address in a plain transfer in block 12,119,484
  for:
  - notes
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  at: 12119483
  override:
    '0xca11bde05977b3631167028862be2a173976ca11':
      code: '0x6004353160005260206000f3'
  is: 0
  says: the address held no ETH one block before the transfer (the override is a balance reader, as Multicall3 was not yet deployed)
  for:
  - notes
- id: eth-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  at: 12119484
  override:
    '0xca11bde05977b3631167028862be2a173976ca11':
      code: '0x6004353160005260206000f3'
  is: 600000000000000000
  says: the address held 0.6 ETH from the block of the transfer
  for:
  - notes
- id: empty-then
  code: '0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d'
  at: 12678579
  is: empty
  says: the address had no code until the farm was deployed in block 12,678,580, so the ETH arrived before the farm existed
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
- id: deployer-before
  nonce: '0x27318b9165b0713a2342cc109ddabdee86b32840'
  at: 12678579
  is: 0
  says: the owner had sent no transaction before the farm's block, so the farm is the first contract it created
  for:
  - whose
  - notes
- id: deployer-after
  nonce: '0x27318b9165b0713a2342cc109ddabdee86b32840'
  at: 12678580
  is: 1
  says: the owner sent its first transaction in the block the farm was deployed
  for:
  - whose
  - notes
---

## What happens

GoldFarmFaaS keeps its staker's LP tokens and pays them out only in withdraw, which refuses a caller that has code. The staker's account already has code (an EIP-7702 delegation), so its stake is locked until it clears the delegation.

## Evidence

- The [verified source](https://etherscan.io/address/0xd0f653ad03ca32a792abfa6d6711cdf1311e5d9d#code) gates withdraw on noContract, which reverts unless the caller has no code.
- The [staker's account](https://etherscan.io/address/0xbeeec84b8d10051b86089eb9138c2a619bc87c08) is an EIP-7702 delegation; withdraw reverts from it and succeeds once its code is cleared.

## Reviewer notes

### Mechanism

noContract calls Address.isContract(account) (dire.sol lines 705-708), which reads extcodesize (line 397) and reverts with "Contracts are not allowed to interact with the farm" when it is not zero. withdraw(uint256) (lines 849-862) carries noContract(msg.sender) and transfers the staker's LP tokens with lpToken.safeTransfer(msg.sender, amount) (line 855). getReward and getReward1 (lines 871-889) also carry noContract and pay rewardToken and rewardToken1, but the farm holds none of either. ClaimLPReward (lines 981-990) has no gate, but lpTokenReward for this staker is zero. The owner's emergencySaveLostTokens sends tokens to owner() (lines 977-979), not to the staker, and so does recoverLostTokensAfterFarmExpired (lines 741-744), for any amount of any token once the farm's duration has passed; an admin who can pay out does not change `funds-locked`. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and the staker can clear it with its key.

### Checks

- At block 26,663,900: the staker 0xbeeec84b8d10051b86089eb9138c2a619bc87c08 has 23 bytes of code, an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Its balanceOf is 5,282,187,308,935 LP-token units (DIREWOLF, 2 decimals), and the farm's lpToken balanceOf is 5,195,090,929,871, so withdraw of that amount is backed. withdraw(5,195,090,929,871) called from the staker reverts with "Contracts are not allowed to interact with the farm"; with a state override that clears the staker's code it succeeds. The farm holds no rewardToken (FEG) or rewardToken1 ($GOLD), so getReward and getReward1 pay nothing; lpTokenReward(staker) is 0. The farm holds 0.6 ETH, and receive() reverts (line 749), so no function sends ETH out. The ETH came in one plain transfer from 0x3e5f2c0e08fbf49e225c729df38249bbe01c06fe in block 12,119,484 (balance 0 one block before, 0.6 ETH from then on), before the farm was deployed at this address in block 12,678,580; the address had no code at block 12,678,579. The farm is the owner's first contract (its first transaction, in that block), so only someone who knew the owner's future address sent it, and no staker can take it: `whose` is operator.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-22: #4564: added the owner's recoverLostTokensAfterFarmExpired; traced the 0.6 ETH to a plain transfer from 0x3e5f2c0e before deployment; kept a candidate on which whose applies.
- 2026-12-24: #4564: confirmed; `whose` is operator, since the ETH went to the address of the owner's first contract before it existed.
