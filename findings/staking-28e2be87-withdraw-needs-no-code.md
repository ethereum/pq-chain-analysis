---
id: staking-28e2be87-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their RAID back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 2 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6517cd97d65fb595920f1929844edd08597a6f26"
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
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  lines:
  - 654
  - 656
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  lines:
  - 678
  - 680
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 665
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000071d75ab9b920500000'
  from: '0x484a89b2a785827037b2759a31f4879f7d0e7530'
  is: 0x
  says: an account without code can call withdraw for 2,100 RAID
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000071d75ab9b920500000'
  from: '0x484a89b2a785827037b2759a31f4879f7d0e7530'
  override:
    '0x484a89b2a785827037b2759a31f4879f7d0e7530':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80040a54188e9744412d3f4a13ca98790116d996'
  is: 838000000000000000000
  says: 0x80040a54 has 838 RAID in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x80040a54188e9744412d3f4a13ca98790116d996'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000002d6d961015f1580000'
  from: '0x80040a54188e9744412d3f4a13ca98790116d996'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000002d6d961015f1580000'
  from: '0x80040a54188e9744412d3f4a13ca98790116d996'
  override:
    '0x80040a54188e9744412d3f4a13ca98790116d996':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x12f15d1c9207e55e9f7a7aca31b7c2c61cb8811d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  is: 24914788451466920220890
  says: the contract holds 24,914.79 RAID
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 745
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: owner()(address)
  args: []
  is: '0x6517cd97d65fb595920f1929844edd08597a6f26'
  says: the owner is 0x6517cd97
  for:
  - notes
- id: owner-code
  code: '0x6517cd97d65fb595920f1929844edd08597a6f26'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x6517cd97d65fb595920f1929844edd08597a6f26'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: totalSupply()(uint256)
  args: []
  is: 7925000000000000000000
  says: the pool records 7,925 RAID staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 3000
  says: emergencyWithdraw sends 30% of the amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 690
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 661
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: period-finish
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: periodFinish()(uint256)
  args: []
  is: 1707331811
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  file: Staking.sol
  line: 749
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner can take tokens out after the reward period
  for:
  - notes
- id: code-2
  code: '0x878b996ddce8d74f55a487e378d05a3a64fa5d02'
  is: delegation
  says: one of the 2 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x878b996ddce8d74f55a487e378d05a3a64fa5d02'
  is: 9000000000000000000
  says: 0x878b996d has 9 RAID in it
  for:
  - notes
- id: head-code
  code: '0x80040a54188e9744412d3f4a13ca98790116d996'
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 30% fee, the lock and period end, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "9766f28437fcf3a013adeb1a780d9b3fd831ba9b787ce30d6f03c1b2466639a2"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 30% fee, the lock and period end, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "7ffd2629e7fc0f079af7cee8b8a2c6e1d4ad7e85b49441a31650623822c0b218"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "f954854ca7959ec86f17abf19de925c97a0f4e080e5cd7e429a873bce1e3ad28"
related: []
---

## What happens

This RAID staking pool keeps the RAID that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its RAID back. 2 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x28e2be87dbf6a1cb35069fe9ee1f9f1f4e1535b8#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x80040a54188e9744412d3f4a13ca98790116d996) with 838 RAID in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller, and emergencyWithdraw pays the caller less a 30% fee to the admin. withdraw waits for the reward period to end, which has passed at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 12 accounts have a stake, 7,925 RAID in all; 2 of them have code, EIP-7702 delegations, with 847 RAID. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x484a89b2, which has no code, can call withdraw, and is refused once it has one byte of code. 0x80040a54 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 12 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x80040a54188e9744412d3f4a13ca98790116d996, 0x878b996ddce8d74f55a487e378d05a3a64fa5d02.
