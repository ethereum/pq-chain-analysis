---
id: staking-c8525268-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their OBTC back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc8525268ca10c349f229b93a6a5c39866e1caf1c"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 652
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 660
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  lines:
  - 802
  - 804
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  lines:
  - 824
  - 826
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 811
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xbbe24e13023836637c7a34598f759dd54e481aa8'
  is: 0x
  says: an account without code can call withdraw for 100 OBTC
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xbbe24e13023836637c7a34598f759dd54e481aa8'
  override:
    '0xbbe24e13023836637c7a34598f759dd54e481aa8':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xbfba57800bce200915499078289299c86af4a379'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  is: 1908686445796535336668
  says: the contract holds 1,908.69 OBTC
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 889
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  fn: owner()(address)
  args: []
  is: '0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060'
  says: the owner is 0xa9ae43d7
  for:
  - notes
- id: owner-code
  code: '0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  fn: totalSupply()(uint256)
  args: []
  is: 332788093563202510000
  says: the pool records 332.788 OBTC staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 2000
  says: emergencyWithdraw sends 20% of the amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 834
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 807
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: period-finish
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  fn: periodFinish()(uint256)
  args: []
  is: 1710965039
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 894
  has: block.timestamp >= periodFinish + 2 hours,
  says: the owner can take tokens out after the reward period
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 20% fee, the lock and period end, the owner's rescue and all 5 stakers' stakes and codes re-run at the block."
  claims: "3d61952c9cad59acbad15c0cfef284b9b9b6d5e1ebdd94a6287905616ed295be"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 20% fee, the lock and period end, the owner's rescue and all 5 stakers' stakes and codes re-run at the block."
  claims: "4466b1168c73f53612dd325be59ef44d35941cb7aa8fd0369fdc8d825d7aca8e"
related: []
---

## What happens

This OBTC staking pool keeps the OBTC that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its OBTC back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code) holds 1,908.69 OBTC. 0xbbe24e13 can take out 100 OBTC today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller, and emergencyWithdraw pays the caller less a 20% fee to the admin. withdraw waits for the reward period to end, which has passed at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 5 accounts have a stake, 332.788 OBTC in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbbe24e13, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
