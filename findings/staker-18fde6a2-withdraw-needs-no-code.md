---
id: staker-18fde6a2-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2#code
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
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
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
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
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
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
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
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000c2b956cd0ce90c580000'
  from: '0x7dbf9e64ff414ffa446cd949a1b9c885050c6718'
  is: 0x
  says: an account without code can call withdraw for 919,558 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000c2b956cd0ce90c580000'
  from: '0x7dbf9e64ff414ffa446cd949a1b9c885050c6718'
  override:
    '0x7dbf9e64ff414ffa446cd949a1b9c885050c6718':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
  is: 117237000000000000000000
  says: 0x4817bb44 has 117,237 POOF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000018d36e358fc0b6b40000'
  from: '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000018d36e358fc0b6b40000'
  from: '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
  override:
    '0x4817bb44b6ea54b34fb3037effb759c2d2357f59':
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
  - '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  is: 5911997988490390679135781
  says: the contract holds 5,911,997.99 POOF
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 360
  has: function recoverERC20(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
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
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: totalSupply()(uint256)
  args: []
  is: 4905603000000030000000000
  says: the pool records 4,905,600 POOF staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 10000
  says: emergencyWithdraw sends the whole amount to the admin as a fee
  for:
  - notes
- id: fee-transfer
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 274
  has: stakingToken.safeTransfer(stakeAdmin, adminFee);
  says: emergencyWithdraw sends the fee to the admin
  for:
  - notes
- id: lock
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 242
  has: require(block.timestamp >= lockFinishPerUser[msg.sender], "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: locked()(bool)
  args: []
  is: true
  says: the pool's lock is on
  for:
  - notes
- id: their-lock
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: lockFinishPerUser(address)(uint256)
  args:
  - '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
  is: 1705428791
  says: 0x4817bb44's lock has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  file: contracts/Staker.sol
  line: 365
  has: IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);
  says: the owner can take any token out with recoverERC20
  for:
  - notes
- id: code-2
  code: '0x3bc88c22def7a96c3422871ad141e886802d3f11'
  is: delegation
  says: one of the 4 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3bc88c22def7a96c3422871ad141e886802d3f11'
  is: 1000000000000000000
  says: 0x3bc88c22 has 1 POOF in it
  for:
  - notes
- id: code-3
  code: '0x47ade238cc739dbce060c572e7393467ed6f0c50'
  is: delegation
  says: one of the 4 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x47ade238cc739dbce060c572e7393467ed6f0c50'
  is: 18361000000000000000000
  says: 0x47ade238 has 18,361 POOF in it
  for:
  - notes
- id: code-4
  code: '0x49d4c6a7750156e79d6ac909db56456c5142377e'
  is: delegation
  says: one of the 4 stakers with code has a delegation
  for:
  - notes
- id: stake-4
  call: '0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x49d4c6a7750156e79d6ac909db56456c5142377e'
  is: 8900000000000000000000
  says: 0x49d4c6a7 has 8,900 POOF in it
  for:
  - notes
- id: head-code
  code: '0x4817bb44b6ea54b34fb3037effb759c2d2357f59'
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
  claims: "b5c5aecb1b2fb6fd895f63cc64e404a3234aadcb2966768ba10b30cb55d1eab3"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the 100% fee, the lock, the owner's rescue and the coded stakers' stakes and codes re-run at the block."
  claims: "53320b3f6ffbccef7f73893ec5f37c5ddda3bc124df86ce28803920abe32c42f"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "ad42d6dd690f1afd02dfd499bbec89f730a05d4323df4618c80a255d32ce40e8"
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x18fde6a2c1e63cbc758154944aa6e61b5f4029c2#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x4817bb44b6ea54b34fb3037effb759c2d2357f59) with 117,237 POOF in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size. withdraw pays the caller; emergencyWithdraw sends the whole amount to the admin as a fee at the block, so withdraw is the only call that returns the stake. exit calls withdraw, so it is refused too. withdraw also waits for the staker's lock to end, and every lock has ended at the block. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 51 accounts have a stake, 4,905,603 POOF in all; 4 of them have code, EIP-7702 delegations, with 144,499 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7dbf9e64, which has no code, can call withdraw, and is refused once it has one byte of code. 0x4817bb44 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 51 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0x4817bb44b6ea54b34fb3037effb759c2d2357f59, 0x3bc88c22def7a96c3422871ad141e886802d3f11, 0x47ade238cc739dbce060c572e7393467ed6f0c50, 0x49d4c6a7750156e79d6ac909db56456c5142377e.
