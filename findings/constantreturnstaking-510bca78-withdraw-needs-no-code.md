---
id: constantreturnstaking-510bca78-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their VEN back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 5 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x510bca78bf7d68d2420357847bd3547c1b55f74c"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x510bca78bf7d68d2420357847bd3547c1b55f74c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9146721b99bee0ac28d8ef70f6fd8a8bed852669"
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
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  line: 547
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  lines:
  - 638
  - 638
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  lines:
  - 661
  - 661
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  line: 649
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000061c19c05feeb8b8ab93'
  from: '0x654fdfb9ee2c58d531daf8d406c7bde8d3716fba'
  is: 0x
  says: an account without code can call withdraw for 28,852.56 VEN
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000061c19c05feeb8b8ab93'
  from: '0x654fdfb9ee2c58d531daf8d406c7bde8d3716fba'
  override:
    '0x654fdfb9ee2c58d531daf8d406c7bde8d3716fba':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f'
  is: 1393302729177494010542
  says: 0x6d82b45e has 1,393.3 VEN in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000004b87f5aa2716d13aae'
  from: '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000004b87f5aa2716d13aae'
  from: '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f'
  override:
    '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xe14e06671702f0db50055388c29adc66821d933b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  is: 85675209279300209518064
  says: the contract holds 85,675.21 VEN
  for:
  - whose
  - notes
- id: their-stake-2
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x25cf64beb03949c6283e719a67434ec64a564534'
  is: 909111099615550972627
  says: another holder with a stake has 909.111 VEN
  for:
  - notes
- id: their-code-2
  code: '0x25cf64beb03949c6283e719a67434ec64a564534'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-3
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x42d6fcd0adb387baae94de142c11ef64508955bd'
  is: 402821000975346
  says: another holder with a stake has 4.02821e-4 VEN
  for:
  - notes
- id: their-code-3
  code: '0x42d6fcd0adb387baae94de142c11ef64508955bd'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-4
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  is: 103712881443339452334
  says: another holder with a stake has 103.713 VEN
  for:
  - notes
- id: their-code-4
  code: '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-5
  call: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xd534f238d2cf8738c9acb0b1be770c171e1a400d'
  is: 499294524601980
  says: another holder with a stake has 4.99295e-4 VEN
  for:
  - notes
- id: their-code-5
  code: '0xd534f238d2cf8738c9acb0b1be770c171e1a400d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: owner-rescue
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  line: 737
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0x510bca78bf7d68d2420357847bd3547c1b55f74c'
  file: staking.sol
  line: 738
  has: require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");
  says: the owner's rescue waits until the waiting time is over
  for:
  - notes
- id: head-code
  code: '0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the five delegated stakers' refusal, the 85,675.21 VEN held and every holder's code re-run at the block."
  claims: "7bd1c83b17679b291e7e3f888fcf2d715dd063e9d65031eafc55ad0dce8462eb"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "8ce31cb0e82d42815e7bf6e26ba57949cb0d6d94dbfe9094265b4d5a187bc3f8"
related: []
---

## What happens

This VEN staking pool keeps the VEN that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its VEN back. 5 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x510bca78bf7d68d2420357847bd3547c1b55f74c#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f) with 1,393.3 VEN in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 80 accounts have a stake, 84,234.5 VEN in all; 5 of them have code, all of it EIP-7702 delegations, with 2,406.13 VEN. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 5 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x654fdfb9, which has no code, can call withdraw, and is refused once it has one byte of code. 0x6d82b45e is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 80 accounts; at 26,699,774, 5 have EIP-7702 delegations: 0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f, 0xd534f238d2cf8738c9acb0b1be770c171e1a400d, 0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7, 0x25cf64beb03949c6283e719a67434ec64a564534, 0x42d6fcd0adb387baae94de142c11ef64508955bd.
