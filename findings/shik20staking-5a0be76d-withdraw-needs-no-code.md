---
id: shik20staking-5a0be76d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHIK2.0 back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5a0be76d66dcb519d0e2da11ad62bebd005b482c"
  name: "Shik20Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code
  proxy_of:
  copies: 3
  family: "0xc7a02fe1c9fed0b560fa57cf7503fa88b3c2f7581e68a26389fdd73df38875ee"
  upgradeable: "no"
  admin: "0x0051020ce1805d7021edb515b7002499e2f932fb"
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
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  lines:
  - 646
  - 648
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  lines:
  - 670
  - 672
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 657
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000003635c9adc5a3053600'
  from: '0x5936c0076d86ba1958041971ec3eb45bfade19c8'
  is: 0x
  says: an account without code can call withdraw for 999,999,999,999 SHIK2.0
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000003635c9adc5a3053600'
  from: '0x5936c0076d86ba1958041971ec3eb45bfade19c8'
  override:
    '0x5936c0076d86ba1958041971ec3eb45bfade19c8':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xff1eb85b41e67147a0394ed77b3b69f633520cef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  is: 2948666130730425363930
  says: the contract holds 2.949 trillion SHIK2.0
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 737
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  fn: owner()(address)
  args: []
  is: '0x0051020ce1805d7021edb515b7002499e2f932fb'
  says: the owner is 0x0051020c
  for:
  - notes
- id: owner-code
  code: '0x0051020ce1805d7021edb515b7002499e2f932fb'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x0051020ce1805d7021edb515b7002499e2f932fb'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  fn: totalSupply()(uint256)
  args: []
  is: 1681569351785446800000
  says: the pool records 1.68157e12 SHIK2.0 staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 2500
  says: emergencyWithdraw sends 25% of the amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 682
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 653
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: period-finish
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  fn: periodFinish()(uint256)
  args: []
  is: 1694879563
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 741
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 25% fee, the lock and period end, the owner's rescue and all stakers' stakes and codes re-run at the block."
  claims: "823de77d2df2e5d2b9a13b476d8d4a680eb4947cf27adff1d90753833c798ba0"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 25% fee, the lock and period end, the owner's rescue and all stakers' stakes and codes re-run at the block."
  claims: "99ba6bb0515b5ab20f21ae7563f99bf04cfd37a49e6c50edad5c4f35e91a00a4"
related: []
---

## What happens

This SHIK2.0 staking pool keeps the SHIK2.0 that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHIK2.0 back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code) holds 2.949 trillion SHIK2.0. 0x5936c007 can take out 999,999,999,999 SHIK2.0 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller, and emergencyWithdraw pays the caller less a 25% fee to the admin. withdraw waits for the reward period to end, which has passed at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 1.682 trillion SHIK2.0 in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x5936c007, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-24: #5097: at 26,690,000, 10 accounts; none has code at 26,699,774.
