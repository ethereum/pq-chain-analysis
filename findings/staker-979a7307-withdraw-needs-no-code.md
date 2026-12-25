---
id: staker-979a7307-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 6 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x979a7307dd7ba386b52f08a9a35a26807affbcc9"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x979a7307dd7ba386b52f08a9a35a26807affbcc9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4064abf89bb6a7999483806461bf3ce65f27a5b2"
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
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 43
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  lines:
  - 237
  - 239
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  lines:
  - 264
  - 266
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002e3f53394f1a2a540000'
  from: '0xe0e4207531853c17c5c7e10ea5dee9a0d5d947aa'
  is: 0x
  says: an account without code can call withdraw for 218,397 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002e3f53394f1a2a540000'
  from: '0xe0e4207531853c17c5c7e10ea5dee9a0d5d947aa'
  override:
    '0xe0e4207531853c17c5c7e10ea5dee9a0d5d947aa':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
  is: 111866000000000000000000
  says: 0xd7e3c035 has 111,866 POOF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000017b0449c6487c7a80000'
  from: '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000017b0449c6487c7a80000'
  from: '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
  override:
    '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  is: 2291267889231873333285852
  says: the contract holds 2,291,267.89 POOF
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 360
  has: function recoverERC20(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: owner()(address)
  args: []
  is: '0x4064abf89bb6a7999483806461bf3ce65f27a5b2'
  says: the owner is 0x4064abf8
  for:
  - notes
- id: owner-code
  code: '0x4064abf89bb6a7999483806461bf3ce65f27a5b2'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x4064abf89bb6a7999483806461bf3ce65f27a5b2'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: totalSupply()(uint256)
  args: []
  is: 1005613000000000000000000
  says: the pool records 1,005,610 POOF staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 10000
  says: emergencyWithdraw sends the whole amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 274
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 242
  has: require(block.timestamp >= lockFinishPerUser[msg.sender], "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: their-lock
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: lockFinishPerUser(address)(uint256)
  args:
  - '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
  is: 1691876351
  says: 0xd7e3c035's lock has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  file: contracts/Staker.sol
  line: 365
  has: IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);
  says: the owner can take any token out with recoverERC20
  for:
  - notes
- id: code-2
  code: '0x47ade238cc739dbce060c572e7393467ed6f0c50'
  is: delegation
  says: one of the 6 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x47ade238cc739dbce060c572e7393467ed6f0c50'
  is: 40202000000000000000000
  says: 0x47ade238 has 40,202 POOF in it
  for:
  - notes
- id: code-3
  code: '0x9d9167849eb0946656ff85ff9e40a7b0b7a30549'
  is: delegation
  says: one of the 6 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d9167849eb0946656ff85ff9e40a7b0b7a30549'
  is: 940000000000000000000
  says: 0x9d916784 has 940 POOF in it
  for:
  - notes
- id: code-4
  code: '0xb4610b5227fb6b80f73ab9826b45110a9e9d8fde'
  is: delegation
  says: one of the 6 stakers with code has a delegation
  for:
  - notes
- id: stake-4
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4610b5227fb6b80f73ab9826b45110a9e9d8fde'
  is: 498000000000000000000
  says: 0xb4610b52 has 498 POOF in it
  for:
  - notes
- id: code-5
  code: '0xefad991fca18895bcc5d8a9ef72319fd65a8921a'
  is: delegation
  says: one of the 6 stakers with code has a delegation
  for:
  - notes
- id: stake-5
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xefad991fca18895bcc5d8a9ef72319fd65a8921a'
  is: 2923000000000000000000
  says: 0xefad991f has 2,923 POOF in it
  for:
  - notes
- id: code-6
  code: '0xf31ab320c64da07311d2dd5f100400abd09f7144'
  is: delegation
  says: one of the 6 stakers with code has a delegation
  for:
  - notes
- id: stake-6
  call: '0x979a7307dd7ba386b52f08a9a35a26807affbcc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf31ab320c64da07311d2dd5f100400abd09f7144'
  is: 3706000000000000000000
  says: 0xf31ab320 has 3,706 POOF in it
  for:
  - notes
- id: head-code
  code: '0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7'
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 100% fee, the lock, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "12925abf843daa0ec5862a77fcf01721924b33e0b70f9e9aaa247bac6be8379c"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 100% fee, the lock, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "c22efdcfc165bb0470787768a2f4ad1a3f168e32a669b6888bb79ee5a508db1b"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "d5642ba8a02bddb3f154b26faffb018cab93eaebe9421633815f1a76044490b8"
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. 6 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x979a7307dd7ba386b52f08a9a35a26807affbcc9#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7) with 111,866 POOF in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size. withdraw pays the caller; emergencyWithdraw sends the whole amount to the admin as a fee at the block, so withdraw is the only call that returns the stake. exit calls withdraw, so it is refused too. withdraw also waits for the staker's lock to end, and every lock has ended at the block. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 45 accounts have a stake, 1,005,613 POOF in all; 6 of them have code, EIP-7702 delegations, with 160,135 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 6 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe0e42075, which has no code, can call withdraw, and is refused once it has one byte of code. 0xd7e3c035 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 45 accounts; at 26,699,774, 6 have EIP-7702 delegations: 0xd7e3c035e7524b8184a1bcffd7de502b2b0104e7, 0x47ade238cc739dbce060c572e7393467ed6f0c50, 0x9d9167849eb0946656ff85ff9e40a7b0b7a30549, 0xb4610b5227fb6b80f73ab9826b45110a9e9d8fde, 0xefad991fca18895bcc5d8a9ef72319fd65a8921a, 0xf31ab320c64da07311d2dd5f100400abd09f7144.
