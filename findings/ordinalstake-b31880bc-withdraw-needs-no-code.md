---
id: ordinalstake-b31880bc-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their OBAYC back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb31880bcfac4d008143ef830a57860d50861b52e"
  name: "ordinalStake"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb31880bcfac4d008143ef830a57860d50861b52e#code
  proxy_of:
  copies: 1
  family:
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
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 520
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 528
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  lines:
  - 648
  - 650
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  lines:
  - 672
  - 674
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 659
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xa8e04b2ae199f69c1c270c8e459fc5498b88cc8f'
  is: 0x
  says: an account without code can call withdraw for 0.001 OBAYC
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xa8e04b2ae199f69c1c270c8e459fc5498b88cc8f'
  override:
    '0xa8e04b2ae199f69c1c270c8e459fc5498b88cc8f':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488'
  is: 16615416889813276000000000000
  says: 0xfb6d9a31 has 16,615,416,889.81 OBAYC in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488'
  override:
    '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x282f1fa0bfb5f87d257c2687a97e6442f9efdfc1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb31880bcfac4d008143ef830a57860d50861b52e'
  is: 991355383739152428
  says: the contract holds 0.991355 OBAYC
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 739
  has: function recoverERC20(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: origin
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 521
  has: 'require(msg.sender == tx.origin, "proxy contract not allowed");'
  says: 'the check also requires the caller to be the transaction''s origin'
  for:
  - notes
- id: exit
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  lines:
  - 690
  - 691
  has: 'withdraw(_balances[msg.sender]);'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: owner-only
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  lines:
  - 739
  - 741
  has: 'onlyOwner'
  says: 'only the owner can call recoverERC20'
  for:
  - notes
- id: owner-lock
  source: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  file: ordinalStake.sol
  line: 743
  has: 'require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");'
  says: 'recoverERC20 only works two hours after the reward period ends'
  for:
  - notes
- id: locked
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: 'locked()(bool)'
  is: true
  says: 'the reward lock is on'
  for:
  - notes
- id: period
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: 'periodFinish()(uint256)'
  is: 1689545335
  says: 'the reward period ended before the block, so the lock no longer blocks withdraw'
  for:
  - notes
- id: code-2
  code: '0x8bee4f0d95283a80206ee69a4321888f2c2fb693'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x8bee4f0d95283a80206ee69a4321888f2c2fb693'
  is: 1000000000000000000
  says: 'that coded staker has 1 OBAYC in it'
  for:
  - notes
- id: code-3
  code: '0x3aef8c8c3bcfb75708a69aa9219917030e302cce'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x3aef8c8c3bcfb75708a69aa9219917030e302cce'
  is: 1000000000000000000
  says: 'that coded staker has 1 OBAYC in it'
  for:
  - notes
- id: code-4
  code: '0xbef244b96f861a3b15b498d03631423ed80991a7'
  is: delegation
  says: 'one of the 4 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0xb31880bcfac4d008143ef830a57860d50861b52e'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xbef244b96f861a3b15b498d03631423ed80991a7'
  is: 1000000000000000000
  says: 'that coded staker has 1 OBAYC in it'
  for:
  - notes
- id: head-code
  code: '0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488'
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "eb4d9e7ab84ba0209c7c7f7a15c70880b200f1bac8204c8d2c1e0f8ed183edf3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "791cff386f0641b6fe338fb469bf79558837885633cd4659c4bae31698ae0735"
related: []
---

## What happens

This OBAYC staking pool keeps the OBAYC that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.991355 of the 1.444 trillion OBAYC on record. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xb31880bcfac4d008143ef830a57860d50861b52e#code) refuse every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488) with 16,615,416,889.81 OBAYC in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. Withdraw waits for the reward period to end while the contract is locked, and that period ended before the block. exit calls withdraw, so it is refused too. The owner can take any token out with recoverERC20 two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 36 accounts have a stake, 1.444 trillion OBAYC in all; 4 of them have code, EIP-7702 delegations, with 16,615,416,892.81 OBAYC. The contract holds 0.991355 OBAYC, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa8e04b2a, which has no code, can call withdraw, and is refused once it has one byte of code. 0xfb6d9a31 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 36 stakers, 4 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 36 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488, 0x8bee4f0d95283a80206ee69a4321888f2c2fb693, 0x3aef8c8c3bcfb75708a69aa9219917030e302cce, 0xbef244b96f861a3b15b498d03631423ed80991a7.
