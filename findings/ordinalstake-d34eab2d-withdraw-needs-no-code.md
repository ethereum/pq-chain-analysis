---
id: ordinalstake-d34eab2d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their oDoge back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf"
  name: "ordinalStake"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf#code
  proxy_of:
  copies: 6
  family: "0xb1a01e22b94493e30c4cf5b097c61d2d12db9c011dae7c317356728638bb79dd"
  upgradeable: "no"
  admin: "0x8028739a0d77bb5ed18b8776d30f6dfd4a4957de"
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
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  lines:
  - 644
  - 646
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  lines:
  - 668
  - 670
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 655
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x2b959d06ccbe862d7605e65d635e2f310a39d6c4'
  is: 0x
  says: an account without code can call withdraw for 0.001 oDoge
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x2b959d06ccbe862d7605e65d635e2f310a39d6c4'
  override:
    '0x2b959d06ccbe862d7605e65d635e2f310a39d6c4':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130'
  is: 46443119027999990000000000000
  says: 0x6b5cf1ee has 46,443,119,028 oDoge in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130'
  override:
    '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x68b429161ec09a6c1d65ba70727ab1faa5bc4026'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  is: 868454466214238520
  says: the contract holds 0.868454 oDoge
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 735
  has: function recoverERC20(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: origin
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 517
  has: 'require(msg.sender == tx.origin, "proxy contract not allowed");'
  says: 'the check also requires the caller to be the transaction''s origin'
  for:
  - notes
- id: exit
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  lines:
  - 686
  - 687
  has: 'withdraw(_balances[msg.sender]);'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: owner-only
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  lines:
  - 735
  - 737
  has: 'onlyOwner'
  says: 'only the owner can call recoverERC20'
  for:
  - notes
- id: owner-lock
  source: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  file: ordinalStake.sol
  line: 739
  has: 'require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");'
  says: 'recoverERC20 only works two hours after the reward period ends'
  for:
  - notes
- id: locked
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: 'locked()(bool)'
  is: true
  says: 'the reward lock is on'
  for:
  - notes
- id: period
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: 'periodFinish()(uint256)'
  is: 1690094439
  says: 'the reward period ended before the block, so the lock no longer blocks withdraw'
  for:
  - notes
- id: code-2
  code: '0x3c26d82cdc6576c0af1e2b40ca86cff352e85153'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x3c26d82cdc6576c0af1e2b40ca86cff352e85153'
  is: 1000200000000000000
  says: 'that coded staker has 1.0002 oDoge in it'
  for:
  - notes
- id: code-3
  code: '0xbef244b96f861a3b15b498d03631423ed80991a7'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xbef244b96f861a3b15b498d03631423ed80991a7'
  is: 1000060000000000000
  says: 'that coded staker has 1.00006 oDoge in it'
  for:
  - notes
- id: code-4
  code: '0x3aef8c8c3bcfb75708a69aa9219917030e302cce'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x3aef8c8c3bcfb75708a69aa9219917030e302cce'
  is: 1000000000000000000
  says: 'that coded staker has 1 oDoge in it'
  for:
  - notes
- id: head-code
  code: '0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130'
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
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw and emergencyWithdraw; a no-code caller withdraws and a coded one is refused; all 4 coded stakers read; recoverERC20 is onlyOwner after the period; the lock ended in 2023."
  claims: "eb1fde563f50d670a8df7927c6c70fefe2e3429e30cdf5522b3c9e213da1a543"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "7a563d89abedf1d40a8002ee10c7eaca71ddfd096646e45b741f9a9d92af3d49"
related: []
---

## What happens

This oDoge staking pool keeps the oDoge that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.868454 of the 8.221 trillion oDoge on record. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xd34eab2d6e4ab21d529d86dcbb196015aadfb4bf#code) refuse every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130) with 46,443,119,028 oDoge in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. Withdraw waits for the reward period to end while the contract is locked, and that period ended before the block. exit calls withdraw, so it is refused too. The owner can take any token out with recoverERC20 two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 36 accounts have a stake, 8.221 trillion oDoge in all; 4 of them have code, EIP-7702 delegations, with 46,443,119,031 oDoge. The contract holds 0.868454 oDoge, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2b959d06, which has no code, can call withdraw, and is refused once it has one byte of code. 0x6b5cf1ee is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 36 stakers, 4 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 36 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0x6b5cf1eefbf4e919690cc06f6daa25cd0c925130, 0x3c26d82cdc6576c0af1e2b40ca86cff352e85153, 0xbef244b96f861a3b15b498d03631423ed80991a7, 0x3aef8c8c3bcfb75708a69aa9219917030e302cce.
