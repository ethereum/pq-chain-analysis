---
id: yzyvault-0a5a0a14-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their YZY/WETH LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 11 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe"
  name: "YZYVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf01a907407413f5168bff558119606054c585302"
value:
  usd: 2612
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
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 739
  has: 'require(!isContract(_msgSender()), "Vault: Could not be contract.");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 1102
  has: size := extcodesize(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  lines:
  - 797
  - 798
  has: '!isContract(_msgSender())'
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 821
  has: transfer(_msgSender(), amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000006c5f4066cad4e9a5'
  from: '0xaaa313393e79ea3454939e843e0aa8dec66a9949'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account without code can call unstake for 7.80903 YZY/WETH LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000006c5f4066cad4e9a5'
  from: '0xaaa313393e79ea3454939e843e0aa8dec66a9949'
  override:
    '0xaaa313393e79ea3454939e843e0aa8dec66a9949':
      code: '0x00'
  reverts_with: 'Vault: Could not be contract.'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  is: 1135364979053571035
  says: 0xac537358 has 1.13536 YZY/WETH LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000000fc1a06edae82bdb'
  from: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  reverts_with: 'Vault: Could not be contract.'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000000fc1a06edae82bdb'
  from: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  override:
    '0xac5373587b5187346e25c1b0b47d60a7c2d22e21':
      code: 0x
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x2cda371f367208c15390727839172941f48f532d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  is: 61962003992583031587
  says: the contract holds 61.962 YZY/WETH LP tokens
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 967
  has: function emergencyWithdrawToken(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: owner()(address)
  args: []
  is: '0xf01a907407413f5168bff558119606054c585302'
  says: the owner is 0xf01a9074
  for:
  - notes
- id: owner-code
  code: '0xf01a907407413f5168bff558119606054c585302'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xf01a907407413f5168bff558119606054c585302'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: getTotalStakedAmount()(uint256)
  args: []
  is: 61962003992583031587
  says: the vault records 61.962 LP tokens staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: enabled-lock
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _enabledLock()(bool)
  args: []
  is: true
  says: the early-unstake lock is on
  for:
  - notes
- id: lock-fee
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _earlyUnstakeFee()(uint16)
  args: []
  is: 1000
  says: unstake takes 10% while a staker's lock is active
  for:
  - notes
- id: lock-period
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _lockPeriod()(uint256)
  args: []
  is: 7776000
  says: the lock lasts 90 days
  for:
  - notes
- id: lock
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 815
  has: block.timestamp < _stakers[_msgSender()].lockedTo
  says: unstake takes a fee while a staker's lock is active
  for:
  - notes
- id: owner-token
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 973
  has: _yzy.transfer(_msgSender(), tokenAmount);
  says: the owner's emergencyWithdrawToken takes the reward token, not the LP tokens
  for:
  - notes
- id: claim-fn
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 861
  has: function claimYzyAvailableReward() public returns (bool) {
  says: the reward claim carries no caller-code check
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  is: 1742296251240646027
  says: the vault holds 1.7423 ETH
  for:
  - notes
  - whose
- id: code-2
  code: '0x44d6c9d5bce0831ec038d874dfb62464f40861b0'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0x44d6c9d5bce0831ec038d874dfb62464f40861b0'
  is: 974680304096873
  says: 0x44d6c9d5 has 0.00097468 LP tokens in it
  for:
  - notes
- id: code-3
  code: '0x6e332bf9deeabfcbdbea05023b48ddb2590ecd4a'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0x6e332bf9deeabfcbdbea05023b48ddb2590ecd4a'
  is: 410649720491471
  says: 0x6e332bf9 has 0.00041065 LP tokens in it
  for:
  - notes
- id: code-4
  code: '0xbba60570d0f850aaa99a9319224c1f64a583d2e7'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-4
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xbba60570d0f850aaa99a9319224c1f64a583d2e7'
  is: 339974318768361839
  says: 0xbba60570 has 0.339974 LP tokens in it
  for:
  - notes
- id: code-5
  code: '0xccee88812bea9ba2820afa1737e25771988d57d1'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-5
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xccee88812bea9ba2820afa1737e25771988d57d1'
  is: 699313589010967133
  says: 0xccee8881 has 0.699314 LP tokens in it
  for:
  - notes
- id: code-6
  code: '0xcd65dc7ec875cbefd2291e45efba36a9960f254f'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-6
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xcd65dc7ec875cbefd2291e45efba36a9960f254f'
  is: 45879036133734562
  says: 0xcd65dc7e has 0.045879 LP tokens in it
  for:
  - notes
- id: code-7
  code: '0xd25fa1a20b701e8b22e9c66d2702e5c2cbf752dd'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-7
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xd25fa1a20b701e8b22e9c66d2702e5c2cbf752dd'
  is: 814835035177526646
  says: 0xd25fa1a2 has 0.814835 LP tokens in it
  for:
  - notes
- id: code-8
  code: '0xd8c22132684460e9d4cbe5d4d53ed79db2ee936c'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-8
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xd8c22132684460e9d4cbe5d4d53ed79db2ee936c'
  is: 5736672309264
  says: 0xd8c22132 has 5.73667e-6 LP tokens in it
  for:
  - notes
- id: code-9
  code: '0xecb989588be2e2d839f8030fd0cfbcff6430a922'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-9
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xecb989588be2e2d839f8030fd0cfbcff6430a922'
  is: 325967247924607
  says: 0xecb98958 has 0.000325967 LP tokens in it
  for:
  - notes
- id: code-10
  code: '0xf03b5f229a14b53094d9566642fb5e2e7273586d'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-10
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xf03b5f229a14b53094d9566642fb5e2e7273586d'
  is: 4294172353888
  says: 0xf03b5f22 has 4.29417e-6 LP tokens in it
  for:
  - notes
- id: code-11
  code: '0xffc041b1c734f8bc0502a9fc0d7c35ab437c416d'
  is: delegation
  says: one of the 11 stakers with code has a delegation
  for:
  - notes
- id: stake-11
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xffc041b1c734f8bc0502a9fc0d7c35ab437c416d'
  is: 7651119635392
  says: 0xffc041b1 has 7.65112e-6 LP tokens in it
  for:
  - notes
- id: head-code
  code: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the lock and fee, the 1.74 ETH, the owner's token withdrawal, the reward claims and every one of the 11 coded stakers re-run at the block."
  claims: "eb42e1d01bc529046f22bdc2665bc68fd2f694c0f0a29490bf62e1501f505edc"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the lock and fee, the 1.74 ETH, the owner's token withdrawal, the reward claims and every one of the 11 coded stakers re-run at the block."
  claims: "0ad4729e62681b890fe9c6ab050ed54e4bf6e488db18e9185d46a3f6b5adee4b"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "cf6421241653d095da04ec72078a67a21b8d8a88de74c3fadb7a22d26fa8c72f"
related: []
---

## What happens

YZYVault keeps the YZY/WETH LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back. 11 accounts with a stake already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xac5373587b5187346e25c1b0b47d60a7c2d22e21) with 1.13536 YZY/WETH LP tokens in it already has code, a delegation. Its unstake call is refused today.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. unstake also waits out the lock period, which has ended for every staker at the block, and takes a 10% fee only while a staker's lock is active. The owner can take out the vault's own token with emergencyWithdrawToken, but no function lets anyone else pay out a user's LP tokens. The reward claims carry no caller-code check, but they pay only rewards, not the stake.

At the block, 89 accounts have a stake, 61.962 YZY/WETH LP tokens in all; 11 of them have code, EIP-7702 delegations, with 3.0371 YZY/WETH LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Its 1.74 ETH is change from the liquidity that stakers' ETH bought; no function pays it out. At the head (block 26,691,755), all 11 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xaaa31339, which has no code, can call unstake, and is refused once it has one byte of code. 0xac537358 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, staked total, lock, owner token withdrawal and every coded staker added; the reward-claim wording corrected.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 89 accounts; at 26,699,774, 11 have EIP-7702 delegations: 0xac5373587b5187346e25c1b0b47d60a7c2d22e21, 0x44d6c9d5bce0831ec038d874dfb62464f40861b0, 0x6e332bf9deeabfcbdbea05023b48ddb2590ecd4a, 0xbba60570d0f850aaa99a9319224c1f64a583d2e7, 0xccee88812bea9ba2820afa1737e25771988d57d1, 0xcd65dc7ec875cbefd2291e45efba36a9960f254f, 0xd25fa1a20b701e8b22e9c66d2702e5c2cbf752dd, 0xd8c22132684460e9d4cbe5d4d53ed79db2ee936c, 0xecb989588be2e2d839f8030fd0cfbcff6430a922, 0xf03b5f229a14b53094d9566642fb5e2e7273586d, 0xffc041b1c734f8bc0502a9fc0d7c35ab437c416d.
