---
id: staking-ae5a51a1-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their BONES back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 3 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xae5a51a160d896cd24f96f270ea5569cb3211038"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae5a51a160d896cd24f96f270ea5569cb3211038#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c"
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
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 527
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 535
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  lines:
  - 672
  - 674
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  lines:
  - 696
  - 698
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 683
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000001eea9f2464254fdc0000'
  from: '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f'
  is: 0x
  says: an account without code can call withdraw for 145,999 BONES
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000001eea9f2464254fdc0000'
  from: '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f'
  override:
    '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: balanceOf(address)(uint256)
  args:
  - '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  is: 1000000000000000000
  says: 0x253d51ed has 1 BONES in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  override:
    '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xe7c8537f92b4feefdc19bd6b4023dfe79400cb30'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  is: 478344828123426021613001
  says: the contract holds 478,344.83 BONES
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 775
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: owner()(address)
  args: []
  is: '0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c'
  says: the owner is 0xe31ec0a6
  for:
  - notes
- id: owner-code
  code: '0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: totalSupply()(uint256)
  args: []
  is: 146040999999999990000000
  says: the pool records 146,041 BONES staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 0
  says: emergencyWithdraw takes no fee
  for:
  - notes
- id: lock
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 679
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: locked()(bool)
  args: []
  is: false
  says: the pool is not locked
  for:
  - notes
- id: period-finish
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: periodFinish()(uint256)
  args: []
  is: 1700609491
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 779
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner can take tokens out after the reward period
  for:
  - notes
- id: code-2
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: 1000000000000000000
  says: 0x3be2a072 has 1 BONES in it
  for:
  - notes
- id: code-3
  code: '0x7f8aebab87a784b51421dba5f6d6826690bd3c1f'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f8aebab87a784b51421dba5f6d6826690bd3c1f'
  is: 1000000000000000000
  says: 0x7f8aebab has 1 BONES in it
  for:
  - notes
- id: head-code
  code: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the fee, the lock, the owner's rescue and every coded staker's stake and code re-run at the block; no other function pays the stake."
  claims: "7ee3f2c42537673bf8ef576bb28d00aa856fec71bc187eb1a69b8397332bbd45"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the fee, the lock, the owner's rescue and every coded staker's stake and code re-run at the block; no other function pays the stake."
  claims: "cbc72b6cafd809027c41a65e6473231e86087b3375a78bce7c5d721508f75cef"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "232d7d38778c96296e538b1e995cd6e8d804ff7d5f71b47701b29078d39059c5"
related: []
---

## What happens

This BONES staking pool keeps the BONES that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its BONES back. 3 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xae5a51a160d896cd24f96f270ea5569cb3211038#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd) with 1 BONES in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller and emergencyWithdraw pays the caller in full; the pool is not locked at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 43 accounts have a stake, 146,041 BONES in all; 3 of them have code, EIP-7702 delegations, with 3 BONES. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe00e41f0, which has no code, can call withdraw, and is refused once it has one byte of code. 0x253d51ed is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 43 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd, 0x3be2a0727eb9dc377b62e5853f60d952667a1fea, 0x7f8aebab87a784b51421dba5f6d6826690bd3c1f.
