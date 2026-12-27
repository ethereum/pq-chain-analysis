---
id: shik20staking-30c39c4c-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHIK2.0 back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x30c39c4cdf56913b84d8758e69a92760090a899d"
  name: "Shik20Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x30c39c4cdf56913b84d8758e69a92760090a899d#code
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
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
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
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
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
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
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
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 657
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000038ee63c58475ff1320'
  from: '0xb4e6a8fdbd3aedbf0eda5fbcf92706eb68c4c626'
  is: 0x
  says: an account without code can call withdraw for 1.05 trillion SHIK2.0
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000038ee63c58475ff1320'
  from: '0xb4e6a8fdbd3aedbf0eda5fbcf92706eb68c4c626'
  override:
    '0xb4e6a8fdbd3aedbf0eda5fbcf92706eb68c4c626':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb39fbfb114857b8512a049814d364778b4f7f2d'
  is: 1845235161935672400000
  says: 0xdb39fbfb has 1.845 trillion SHIK2.0 in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xdb39fbfb114857b8512a049814d364778b4f7f2d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000006407c8334e3c265880'
  from: '0xdb39fbfb114857b8512a049814d364778b4f7f2d'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000006407c8334e3c265880'
  from: '0xdb39fbfb114857b8512a049814d364778b4f7f2d'
  override:
    '0xdb39fbfb114857b8512a049814d364778b4f7f2d':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xff1eb85b41e67147a0394ed77b3b69f633520cef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  is: 10501076069064536459261
  says: the contract holds 10.5 trillion SHIK2.0
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 737
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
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
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  fn: totalSupply()(uint256)
  args: []
  is: 5690538729321933570000
  says: the pool records 5.69054e12 SHIK2.0 staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 2500
  says: emergencyWithdraw sends 25% of the amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 682
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 653
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: period-finish
  call: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  fn: periodFinish()(uint256)
  args: []
  is: 1697620947
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x30c39c4cdf56913b84d8758e69a92760090a899d'
  file: Shik20Staking.sol
  line: 741
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner can take tokens out after the reward period
  for:
  - notes
- id: head-code
  code: '0xdb39fbfb114857b8512a049814d364778b4f7f2d'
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 25% fee, the lock and period end, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "5fbc2a942edcaa1cd0d85106b24e122171047c9253166c4df95b5c0b331471c1"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 25% fee, the lock and period end, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "6ec6e667a9d7ffb5c4a8c5e3ae87fb48e7f1f0d76f687082cb2ebb94e4bbed4f"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "ef77778ab020939802b6834e6bc0713cdc28ae8c2f700dd5d1024d36fd7b7730"
related: []
---

## What happens

This SHIK2.0 staking pool keeps the SHIK2.0 that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHIK2.0 back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x30c39c4cdf56913b84d8758e69a92760090a899d#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xdb39fbfb114857b8512a049814d364778b4f7f2d) with 1.845 trillion SHIK2.0 in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller, and emergencyWithdraw pays the caller less a 25% fee to the admin. withdraw waits for the reward period to end, which has passed at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 8 accounts have a stake, 5.691 trillion SHIK2.0 in all; 1 of them has code, an EIP-7702 delegation, with 1.845 trillion SHIK2.0. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb4e6a8fd, which has no code, can call withdraw, and is refused once it has one byte of code. 0xdb39fbfb is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 8 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xdb39fbfb114857b8512a049814d364778b4f7f2d.
