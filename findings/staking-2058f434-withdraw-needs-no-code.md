---
id: staking-2058f434-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their Apex back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the calls that return its stake refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2058f43415717cda8400028a8467ccb3fc7699ec"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xab8420bf5e9fea3e85ad0508aab916905d82de20"
value:
  usd: 137
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit-withdrawfrommainpool
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1591
  - 1592
  has: require(!Address.isContract(_msgSender())
  says: withdrawFromMainPool carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawfromotherpools
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1642
  - 1643
  has: require(!Address.isContract(_msgSender())
  says: withdrawFromOtherPools carries that check
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1701
  - 1702
  has: require(!Address.isContract(_msgSender())
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: size
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  line: 357
  has: return account.code.length > 0;
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is: 0x
  says: an account without code can withdraw its whole stake plus the 18% bonus, 12,445.40 Apex
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  override:
    '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061':
      code: '0x00'
  reverts_with: Message sender cannot be a contract
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xf345754d715fb208f7b3965fa5fa0b4cff2dfe8f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  is: 128510583027059
  says: the contract holds 128,510.58 Apex
  for:
  - whose
  - evidence-2
  - notes
- id: owner
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: owner()(address)
  args: []
  is: '0xab8420bf5e9fea3e85ad0508aab916905d82de20'
  says: the owner is 0xab8420bf
  for:
  - notes
- id: fee-recipient
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: feeRecipient()(address)
  args: []
  is: '0xab8420bf5e9fea3e85ad0508aab916905d82de20'
  says: the fee recipient is the same account
  for:
  - notes
- id: owner-code
  code: '0xab8420bf5e9fea3e85ad0508aab916905d82de20'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xab8420bf5e9fea3e85ad0508aab916905d82de20'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: paused()(bool)
  args: []
  is: false
  says: the pool is not paused
  for:
  - notes
- id: reward-token
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: rewardToken()(address)
  args: []
  is: '0xf345754d715fb208f7b3965fa5fa0b4cff2dfe8f'
  says: the reward and staking token is Apex at 0xf345754d
  for:
  - notes
- id: total-pools
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: totalPools()(uint256)
  args: []
  is: 1
  says: the contract has one pool
  for:
  - notes
- id: total-supply
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: totalSupply()(uint256)
  args: []
  is: 99376235150602
  says: the reward pool holds 99,376.24 Apex
  for:
  - notes
- id: end-time
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: endTime()(uint256)
  args: []
  is: 1821426863
  says: the reward period ends in 2027
  for:
  - notes
- id: pool1
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 1
  is:
  - '0xf345754d715fb208f7b3965fa5fa0b4cff2dfe8f'
  - 599600000000
  - 1900000
  - 1666844939
  - 17883747876457
  - 5162305150602
  - 57921773530
  - 20
  - 1
  - true
  says: the pool records 17,883.75 Apex staked, 599.6 Apex of penalties and a 20% fee
  for:
  - notes
- id: lockup-times
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: lockUpTimes(uint256)(uint256[4],uint256[4])
  args:
  - 1
  is:
  - - 2592000
    - 7776000
    - 15552000
    - 31104000
  - - 5
    - 18
    - 40
    - 70
  says: plan 1 locks for 90 days with an 18% bonus
  for:
  - notes
- id: stakers-plan
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: stakersInPlan(uint256)(uint256[4])
  args:
  - 1
  is:
  - 0
  - 8
  - 0
  - 0
  says: all 8 stakers chose plan 1
  for:
  - notes
- id: divider
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  line: 1290
  has: uint256 lockBonusDivider = 100;
  says: the bonus is a percentage of the stake
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  is: 91585259053688573
  says: the contract holds 0.0915853 ETH
  for:
  - whose
  - notes
  - evidence-2
- id: withdraw-penalty
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0xc42d48f90000000000000000000000000000000000000000000000000000000000000001'
  from: '0xab8420bf5e9fea3e85ad0508aab916905d82de20'
  is: 0x
  says: the owner can take the collected 599.6 Apex penalty
  for:
  - notes
- id: penalty-other
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0xc42d48f90000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdrawPenalty answers only the owner
  for:
  - notes
- id: penalty-pay
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  line: 1428
  has: pools.stakingToken.safeTransfer(feeRecipient, sendAmount);
  says: withdrawPenalty pays the penalty to the fee recipient
  for:
  - notes
- id: withdraw-all-fn
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1683
  - 1688
  has: withdrawFromMainPool(user.amount);
  says: withdrawAll calls the gated pool withdrawal
  for:
  - what
  - evidence-1
  - notes
- id: withdraw-percent-fn
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1691
  - 1697
  has: withdrawFromMainPool(amountToWithdraw);
  says: withdrawPercent calls the gated pool withdrawal
  for:
  - what
  - evidence-1
  - notes
- id: dividends-transfer
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  line: 1743
  has: payable(_to).transfer(dividendAmount);
  says: claim pays ETH dividends with a 2,300-gas transfer
  for:
  - notes
- id: claim-plain
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x379607f50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is: 0x
  says: an account without code can claim its Apex rewards and ETH dividend
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-coded
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x379607f50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  override:
    '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061':
      code: '0x00'
  reverts_with: Message sender cannot be a contract
  says: the same claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: holder-1
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is:
  - true
  - false
  - 1
  - 10546947876457
  - 572798207382
  - 0
  - 1663769843
  - 1666655999
  - 1671545567
  says: 0x18a7a3e8 staked 10,546.95 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-1
  code: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is: empty
  says: 0x18a7a3e8 has no code
  for:
  - notes
- id: rewards-1
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is:
  - 26410928444954
  - 9536015914906758
  says: 0x18a7a3e8 can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: holder-2
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x1bb137bd4cab6998dd7e5f705bd8e4759adbd97e'
  is:
  - true
  - false
  - 1
  - 8569000000000
  - 0
  - 0
  - 1663799639
  - 1663799639
  - 1671575639
  says: 0x1bb137bd staked 8,569 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-2
  code: '0x1bb137bd4cab6998dd7e5f705bd8e4759adbd97e'
  is: empty
  says: 0x1bb137bd has no code
  for:
  - notes
- id: rewards-2
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x1bb137bd4cab6998dd7e5f705bd8e4759adbd97e'
  is:
  - 21923266938676
  - 7915686223212121
  says: 0x1bb137bd can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-2
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1bb137bd4cab6998dd7e5f705bd8e4759adbd97e'
  is: 0x
  says: 0x1bb137bd can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-3
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0xf6dd0edefe849e640fa83871f69d41de14daf209'
  is:
  - true
  - false
  - 1
  - 6431000000000
  - 115835172
  - 0
  - 1663800587
  - 1663800587
  - 1671576587
  says: 0xf6dd0ede staked 6,431 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-3
  code: '0xf6dd0edefe849e640fa83871f69d41de14daf209'
  is: empty
  says: 0xf6dd0ede has no code
  for:
  - notes
- id: rewards-3
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0xf6dd0edefe849e640fa83871f69d41de14daf209'
  is:
  - 16453207736146
  - 5940648817029064
  says: 0xf6dd0ede can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-3
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf6dd0edefe849e640fa83871f69d41de14daf209'
  is: 0x
  says: 0xf6dd0ede can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-4
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x8ea17df89317a6e8f9edb6e97c9f71d764c55596'
  is:
  - true
  - false
  - 1
  - 586800000000
  - 1376703216
  - 0
  - 1663923119
  - 1663923119
  - 1671699119
  says: 0x8ea17df8 staked 586.8 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-4
  code: '0x8ea17df89317a6e8f9edb6e97c9f71d764c55596'
  is: empty
  says: 0x8ea17df8 has no code
  for:
  - notes
- id: rewards-4
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x8ea17df89317a6e8f9edb6e97c9f71d764c55596'
  is:
  - 1499915517535
  - 541564385971523
  says: 0x8ea17df8 can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-4
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8ea17df89317a6e8f9edb6e97c9f71d764c55596'
  is: 0x
  says: 0x8ea17df8 can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-5
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x3e48db7f8291491b058f6474e0e9913ed6296838'
  is:
  - true
  - false
  - 1
  - 264000000000
  - 6861888
  - 0
  - 1663801007
  - 1663801007
  - 1671577007
  says: 0x3e48db7f staked 264 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-5
  code: '0x3e48db7f8291491b058f6474e0e9913ed6296838'
  is: empty
  says: 0x3e48db7f has no code
  for:
  - notes
- id: rewards-5
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x3e48db7f8291491b058f6474e0e9913ed6296838'
  is:
  - 675421131087
  - 243869755231589
  says: 0x3e48db7f can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-5
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3e48db7f8291491b058f6474e0e9913ed6296838'
  is: 0x
  says: 0x3e48db7f can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-6
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x3e967e5d21493f3eeead688546d36e3523291885'
  is:
  - true
  - false
  - 1
  - 556000000000
  - 1149278688
  - 0
  - 1663908431
  - 1663908431
  - 1671684431
  says: 0x3e967e5d staked 556 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-6
  code: '0x3e967e5d21493f3eeead688546d36e3523291885'
  is: empty
  says: 0x3e967e5d has no code
  for:
  - notes
- id: rewards-6
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x3e967e5d21493f3eeead688546d36e3523291885'
  is:
  - 1421343009549
  - 513194740118661
  says: 0x3e967e5d can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-6
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3e967e5d21493f3eeead688546d36e3523291885'
  is: 0x
  says: 0x3e967e5d can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-7
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x38dbba02fed63b1858c569566718c1633018b51e'
  is:
  - true
  - false
  - 1
  - 66000000000
  - 23745744
  - 0
  - 1663818575
  - 1663818575
  - 1671594575
  says: 0x38dbba02 staked 66 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-7
  code: '0x38dbba02fed63b1858c569566718c1633018b51e'
  is: empty
  says: 0x38dbba02 has no code
  for:
  - notes
- id: rewards-7
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x38dbba02fed63b1858c569566718c1633018b51e'
  is:
  - 168833252499
  - 60959484485807
  says: 0x38dbba02 can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-7
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x38dbba02fed63b1858c569566718c1633018b51e'
  is: 0x
  says: 0x38dbba02 can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: holder-8
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: usersInfo(uint256,address)(bool,bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x16653a51abdf7731279e78bb6262a5ff49b4389d'
  is:
  - true
  - false
  - 1
  - 1515000000000
  - 2426230080
  - 0
  - 1663883927
  - 1663883927
  - 1671659927
  says: 0x16653a51 staked 1,515 Apex under plan 1 and its lock has ended
  for:
  - notes
  - evidence-2
- id: code-8
  code: '0x16653a51abdf7731279e78bb6262a5ff49b4389d'
  is: empty
  says: 0x16653a51 has no code
  for:
  - notes
- id: rewards-8
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  fn: claimable(uint256,address)(uint256,uint256)
  args:
  - 1
  - '0x16653a51abdf7731279e78bb6262a5ff49b4389d'
  is:
  - 3873609411429
  - 1398618040729157
  says: 0x16653a51 can claim its accrued Apex rewards and ETH dividend
  for:
  - notes
- id: out-8
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x16653a51abdf7731279e78bb6262a5ff49b4389d'
  is: 0x
  says: 0x16653a51 can withdraw its whole stake today without code
  for:
  - what
  - evidence-2
  - justification
  - action
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdrawFromMainPool, withdrawFromOtherPools and claim, the pool, bonus, dividends and penalties, and all 8 stakers' stakes and codes re-run at the block."
  claims: "700122d1d5897f2cdae3f6a372e145c304b76e30409a30a91c16dd4c9b69c4e9"
related: []
---

## What happens

This Apex staking pool keeps the tokens users put in and gives them back only to the user itself. Every exit refuses an account that has code. A user whose account moves to code can no longer get its stake, its 18% bonus or its rewards and ETH dividends back.

## Evidence

- [withdrawFromMainPool, withdrawFromOtherPools and claim](https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code) refuse a caller that has code; withdrawAll and withdrawPercent call them.
- [The contract](https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code) holds 128,510.58 Apex for 8 stakers, 28,534.75 Apex staked. 0x18a7a3e8 can take out 12,445.40 Apex today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawFromMainPool, withdrawFromOtherPools and claim require that the caller is not a contract, by its code size, and pay only the caller; withdrawAll and withdrawPercent go through the first two. A staker whose lock has ended gets the stake plus its plan's bonus: all 8 stakers chose plan 1, 18%, so the 28,534.75 Apex staked pays 33,671.00 Apex in all. claim also pays the staker's share of the contract's 0.0915853 ETH with a 2,300-gas transfer, and pays the accrued Apex rewards. The owner can take the collected 599.6 Apex penalties with withdrawPenalty, but no function pays one account's stake for it.

At the block, 8 accounts have a stake, 28,534.75 Apex in all; none of them has code. The rest of what the contract holds is 99,376.24 Apex of reward pool and the 0.0915853 ETH in dividends. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: withdrawAll succeeds for each of the 8 stakers without code, and is refused once an account has one byte of code; claim succeeds without code and is refused with it; withdrawPenalty succeeds for the owner and reverts for a staker.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, pool, bonuses, dividends, penalties and all 8 stakers added.
- 2026-12-24: #5097: at 26,690,000, 8 accounts; none has code at 26,699,774.
