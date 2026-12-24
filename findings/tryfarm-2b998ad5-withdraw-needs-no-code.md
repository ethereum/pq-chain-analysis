---
id: tryfarm-2b998ad5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their WETH/TRY LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2b998ad5586b29891223cfccd136f1537db1f9c8"
  name: "TRYFarm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x76eff89cde6ff68103e76dd492e8b25a058fcb2b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 662
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 402
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 724
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 729
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000145e07e84b7dc424'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 0x
  says: an account without code can call withdraw for 1.46762 WETH/TRY LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000145e07e84b7dc424'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  override:
    '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x608095446de5500937d50fff7f0f39e307e7a62a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  is: 1467619222849700900
  says: the contract holds 1.46762 WETH/TRY LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 674
  has: function recoverLostTokensExceptOurTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: owner()(address)
  args: []
  is: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  says: the owner is 0x76eff89c
  for:
  - notes
- id: owner-code
  code: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: totalSupply()(uint256)
  args: []
  is: 1467619222849700900
  says: the farm records 1.46762 LP tokens staked in all
  for:
  - notes
  - whose
- id: holder
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 1467619222849700900
  says: the owner holds all 1.46762 LP tokens staked
  for:
  - notes
  - evidence-2
- id: lp-token
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: lpToken()(address)
  args: []
  is: '0x608095446de5500937d50fff7f0f39e307e7a62a'
  says: the staked token is the Uniswap V2 pair 0x60809544
  for:
  - notes
- id: reward-token
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: rewardToken()(address)
  args: []
  is: '0xc12ecee46ed65d970ee5c899fcc7ae133aff9b03'
  says: the reward token is TRY at 0xc12ecee4
  for:
  - notes
- id: period-finish
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: periodFinish()(uint256)
  args: []
  is: 1641760252
  says: the reward period ended on 2022-01-09
  for:
  - notes
- id: earned
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: earned(address)(uint256)
  args:
  - '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 140206754466177737368
  says: the owner has 140.207 TRY of rewards to claim
  for:
  - notes
- id: reward-balance
  call: '0xc12ecee46ed65d970ee5c899fcc7ae133aff9b03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  is: 140447165425093944373
  says: the contract holds 140.447 TRY
  for:
  - whose
  - evidence-2
  - notes
- id: recover-lp
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: recoverLostTokensExceptOurTokens(address,uint256)
  args:
  - '0x608095446de5500937d50fff7f0f39e307e7a62a'
  - 1
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  reverts_with: Cannot recover LP tokens
  says: the owner's rescue refuses the LP tokens
  for:
  - notes
- id: recover-reward
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  fn: recoverLostTokensExceptOurTokens(address,uint256)
  args:
  - '0xc12ecee46ed65d970ee5c899fcc7ae133aff9b03'
  - 1
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  reverts_with: Cannot recover reward tokens
  says: the owner's rescue refuses the reward tokens
  for:
  - notes
- id: exit-fn
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  lines:
  - 734
  - 736
  has: getReward();
  says: exit calls withdraw and getReward
  for:
  - what
  - evidence-1
  - notes
- id: reward-gate
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 739
  has: noContract(msg.sender)
  says: getReward carries the same check
  for:
  - what
  - evidence-1
  - notes
- id: exit-plain
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0xe9fad8ee'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 0x
  says: an account without code can call exit for 1.46762 LP tokens and 140.207 TRY
  for:
  - what
  - evidence-2
  - justification
  - action
- id: exit-coded
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0xe9fad8ee'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  override:
    '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: reward-plain
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x3d18b912'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 0x
  says: an account without code can call getReward for 140.207 TRY
  for:
  - notes
  - evidence-2
- id: reward-coded
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x3d18b912'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  override:
    '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the reward claim is refused once that account has one byte of code
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw, exit and getReward, the period end, the LP and TRY held, the owner's rescue refusing both and the coded refusal re-run at the block."
  claims: "e12182072afbae98e3afabf44245e5ac96a89b6fb6a48953e3a1fd2bafc5b91e"
related: []
---

## What happens

This TRY farm keeps the WETH/TRY LP tokens that users put in and gives them back only to the user itself. withdraw and exit refuse an account that has code, and so does the reward claim. A user whose account moves to code can no longer get its LP or its TRY rewards back.

## Evidence

- [withdraw, exit and getReward](https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code) refuse a caller that has code. No other function returns the stake or rewards to its owner.
- [The contract](https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code) holds 1.46762 WETH/TRY LP tokens, all of the supply, and 140.447 TRY. 0x76eff89c can take both today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw and getReward, and getReward carries the same check, so both are refused too. The owner can't move the deposited LP or reward tokens out: recoverLostTokensExceptOurTokens refuses both. Rewards ended at periodFinish on 2022-01-09; the owner has 140.207 TRY to claim and the contract holds 140.447 TRY in all.

At the block, 1 account has a stake, 1.46762 WETH/TRY LP tokens in all, the whole supply; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x76eff89c, which has no code, can call withdraw, exit and getReward, and each is refused once it has one byte of code; the owner's recoverLostTokensExceptOurTokens refuses the LP and reward tokens.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, totals, reward claim, rescue and period end added.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
