---
id: ordinalstake-98f15d3c-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their Opepe back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7"
  name: "ordinalStake"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7#code
  proxy_of:
  copies: 6
  family: "0xb1a01e22b94493e30c4cf5b097c61d2d12db9c011dae7c317356728638bb79dd"
  upgradeable: "no"
  admin: "0x486721225af21d83972553d20e9f52763e611280"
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
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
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
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  file: ordinalStake.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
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
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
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
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  file: ordinalStake.sol
  line: 655
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  data: '0x2e1a7d4d00000000000000000000000000000000000000036762114dbd86607fc89c0000'
  from: '0xbc12c1e029a3c0c327c315f4fd79052037d3360c'
  is: 0x
  says: an account without code can call withdraw for 269,679,999,999 Opepe
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  data: '0x2e1a7d4d00000000000000000000000000000000000000036762114dbd86607fc89c0000'
  from: '0xbc12c1e029a3c0c327c315f4fd79052037d3360c'
  override:
    '0xbc12c1e029a3c0c327c315f4fd79052037d3360c':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7'
  is: 1000080000000000000
  says: 0xa8606c72 has 1.00008 Opepe in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0ff761af90000'
  from: '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0ff761af90000'
  from: '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7'
  override:
    '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x90b0916ec12704da969aeec1c04dbdbcd60a39c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  is: 1413066986432176980482075412309
  says: the contract holds 1.413 trillion Opepe
  for:
  - whose
  - notes
- id: their-stake-2
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52270c7c87073cef04a8fdb38765394a29969ae8'
  is: 1000000000000000000
  says: another holder with a stake has 1 Opepe
  for:
  - notes
- id: their-code-2
  code: '0x52270c7c87073cef04a8fdb38765394a29969ae8'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-3
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b551c74df750baee5407e61d0f7b47ccb1fef6e'
  is: 1000000000000000000
  says: another holder with a stake has 1 Opepe
  for:
  - notes
- id: their-code-3
  code: '0x6b551c74df750baee5407e61d0f7b47ccb1fef6e'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-4
  call: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7012d498346216ee9df4d45a995542963e212f3'
  is: 1000050000000000000
  says: another holder with a stake has 1.00005 Opepe
  for:
  - notes
- id: their-code-4
  code: '0xb7012d498346216ee9df4d45a995542963e212f3'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: owner-rescue
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  file: ordinalStake.sol
  line: 735
  has: function recoverERC20(address tokenAddress, uint256 tokenAmount)
  says: the owner can move tokens out with recoverERC20
  for:
  - notes
- id: rescue-time
  source: '0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7'
  file: ordinalStake.sol
  line: 739
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner's rescue waits until two hours after the reward period
  for:
  - notes
- id: head-code
  code: '0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the four delegated stakers' refusal, the 1.413 trillion Opepe held and every holder's code re-run at the block; no other exit pays the stake."
  claims: "824ec853baf47f74a0f8e785a844e30f66725c096728aae9bf63e6e2056a4fc1"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "13599461a6ed134128352472157de9dd6a66718d4ea61959e6753f9b525e425d"
related: []
---

## What happens

This Opepe staking pool keeps the Opepe that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its Opepe back. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x98f15d3c7f63d7da6bf3f138d7d2628307a9c3b7#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7) with 1.00008 Opepe in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20 two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 37 accounts have a stake, 560,536,395,918.38 Opepe in all; 4 of them have code, all of it EIP-7702 delegations, with 4.00013 Opepe. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbc12c1e0, which has no code, can call withdraw, and is refused once it has one byte of code. 0xa8606c72 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 37 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0xa8606c72191e03a4dbbb828dc9a08d4eb9dbcae7, 0x52270c7c87073cef04a8fdb38765394a29969ae8, 0x6b551c74df750baee5407e61d0f7b47ccb1fef6e, 0xb7012d498346216ee9df4d45a995542963e212f3.
