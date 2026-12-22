---
id: ordinalstake-b31880bc-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their OBAYC back'
status: candidate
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This OBAYC staking pool keeps the OBAYC that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.991355 of the 1.444 trillion OBAYC on record. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xb31880bcfac4d008143ef830a57860d50861b52e#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xfb6d9a31d8e2d4ad08d112f3814f6d4fb2af6488) with 16,615,416,889.81 OBAYC in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. exit calls withdraw, so it is refused too. The owner can take any token out with recoverERC20 two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 36 accounts have a stake, 1.444 trillion OBAYC in all; 4 of them have code, EIP-7702 delegations, with 16,615,416,892.81 OBAYC. The contract holds 0.991355 OBAYC, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa8e04b2a, which has no code, can call withdraw, and is refused once it has one byte of code. 0xfb6d9a31 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
