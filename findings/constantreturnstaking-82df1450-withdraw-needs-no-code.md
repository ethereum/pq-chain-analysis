---
id: constantreturnstaking-82df1450-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x82df1450efd6b504ee069f5e4548f2d5cb229880"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x82df1450efd6b504ee069f5e4548f2d5cb229880#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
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
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  line: 551
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  lines:
  - 685
  - 685
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  lines:
  - 708
  - 708
  has: noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  line: 696
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  data: '0x2e17de78000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0xc7b0c16873a8939a37876835c194db6c5fc884af'
  is: 0x
  says: an account without code can call unstake for 0.1 DYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  data: '0x2e17de78000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0xc7b0c16873a8939a37876835c194db6c5fc884af'
  override:
    '0xc7b0c16873a8939a37876835c194db6c5fc884af':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x0a2dc66bde44a7a3401efc88f385387370716a3c'
  is: 580219903129027000660
  says: 0x0a2dc66b has 580.22 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x0a2dc66bde44a7a3401efc88f385387370716a3c'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  data: '0x2e17de78000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x0a2dc66bde44a7a3401efc88f385387370716a3c'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  data: '0x2e17de78000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x0a2dc66bde44a7a3401efc88f385387370716a3c'
  override:
    '0x0a2dc66bde44a7a3401efc88f385387370716a3c':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x961c8c0b1aad0c0b10a51fef6a867e3091bcef17'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  is: 738931754462690857
  says: the contract holds 0.738932 DYP
  for:
  - whose
  - notes
- id: their-stake-2
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x15528847097eaf5af6c34f13ba655821939a6204'
  is: 100000000000000000000
  says: another holder with a stake has 100 DYP
  for:
  - notes
- id: their-code-2
  code: '0x15528847097eaf5af6c34f13ba655821939a6204'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-3
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x8f33f665727c9d12a476b34aef85da9b53ce63f1'
  is: 51577623838348155744
  says: another holder with a stake has 51.5776 DYP
  for:
  - notes
- id: their-code-3
  code: '0x8f33f665727c9d12a476b34aef85da9b53ce63f1'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-4
  call: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xe27ecfe4cbfef2b52e2bcbbee9c17e08a66d1983'
  is: 124681080614607444725
  says: another holder with a stake has 124.681 DYP
  for:
  - notes
- id: their-code-4
  code: '0xe27ecfe4cbfef2b52e2bcbbee9c17e08a66d1983'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: owner-rescue
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  line: 783
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0x82df1450efd6b504ee069f5e4548f2d5cb229880'
  file: ConstantReturnStaking.sol
  line: 784
  has: require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");
  says: the owner's rescue waits until the waiting time is over
  for:
  - notes
- id: head-code
  code: '0x0a2dc66bde44a7a3401efc88f385387370716a3c'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the four delegated stakers' refusal, the 0.738932 DYP held and every holder's code re-run at the block."
  claims: "216630ef246661d3175f80452011c0ce1ca67378e31f8411f454b906e8e623e1"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "d8827fcb697f4f503aef7e9c52eb118278c051b18e4dd85c8bc10415e557f513"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. 4 accounts with a stake already have code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x82df1450efd6b504ee069f5e4548f2d5cb229880#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x0a2dc66bde44a7a3401efc88f385387370716a3c) with 580.22 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 35 accounts have a stake, 23,053.63 DYP in all; 4 of them have code, all of it EIP-7702 delegations, with 856.479 DYP. The contract holds 0.738932 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The executed calls take out 0.1 DYP, because the pool holds too little for a full withdrawal. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xc7b0c168, which has no code, can call unstake, and is refused once it has one byte of code. 0x0a2dc66b is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 35 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0x15528847097eaf5af6c34f13ba655821939a6204, 0x8f33f665727c9d12a476b34aef85da9b53ce63f1, 0xe27ecfe4cbfef2b52e2bcbbee9c17e08a66d1983, 0x0a2dc66bde44a7a3401efc88f385387370716a3c.
