---
id: i7staking90dayslock-d5504a6a-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their i7 back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30"
  name: "i7Staking90DaysLock"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2f5a761d36ed97d2df28f07d7dac92dcaee04a9"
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
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  line: 551
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  line: 66
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  lines:
  - 642
  - 642
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  lines:
  - 665
  - 665
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  line: 653
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000004ab21c0f0494d198391'
  from: '0xee9133216a8770e7ed7ceac5388f742db4fa6096'
  is: 0x
  says: an account without code can call withdraw for 22,046.29 i7
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000004ab21c0f0494d198391'
  from: '0xee9133216a8770e7ed7ceac5388f742db4fa6096'
  override:
    '0xee9133216a8770e7ed7ceac5388f742db4fa6096':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d'
  is: 1369824460000000000000
  says: 0x4fd10cc0 has 1,369.82 i7 in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000004a422218ba9d48c000'
  from: '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000004a422218ba9d48c000'
  from: '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d'
  override:
    '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x560cc7de81b2a594f6518713cbe122bcf297a6e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  is: 84134073786832418235352
  says: the contract holds 84,134.07 i7
  for:
  - whose
  - notes
- id: their-stake-2
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x16c9181eae8f357258a9daa82383b303a17bca6c'
  is: 245288395000000000000
  says: another holder with a stake has 245.288 i7
  for:
  - notes
- id: their-code-2
  code: '0x16c9181eae8f357258a9daa82383b303a17bca6c'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-3
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xa7be39acb8125bcb5a1b372de0ed0a40ecec871a'
  is: 625000000000000
  says: another holder with a stake has 6.25000e-4 i7
  for:
  - notes
- id: their-code-3
  code: '0xa7be39acb8125bcb5a1b372de0ed0a40ecec871a'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-4
  call: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xd534f238d2cf8738c9acb0b1be770c171e1a400d'
  is: 85000000000000
  says: another holder with a stake has 8.50000e-5 i7
  for:
  - notes
- id: their-code-4
  code: '0xd534f238d2cf8738c9acb0b1be770c171e1a400d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: owner-rescue
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  line: 741
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30'
  file: VenStaking.sol
  line: 742
  has: require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");
  says: the owner's rescue waits until the waiting time is over
  for:
  - notes
- id: head-code
  code: '0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the four delegated stakers' refusal, the 84,134.07 i7 held and every holder's code re-run at the block; the owner's rescue waits out its time lock."
  claims: "12464145950ca6a4d9fb51043b0f017efd0de642d3e1af13f09d047b3cbc5e36"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "82a688abdbbcd72167e30acfe7913592ebf9d2cb676a983ba70d94879796e014"
related: []
---

## What happens

This i7 staking pool keeps the i7 that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its i7 back. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xd5504a6a3509aa59b6514ad2af3aba811c6c4f30#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d) with 1,369.82 i7 in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 43 accounts have a stake, 66,856.02 i7 in all; 4 of them have code, all of it EIP-7702 delegations, with 1,615.11 i7. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xee913321, which has no code, can call withdraw, and is refused once it has one byte of code. 0x4fd10cc0 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 43 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0x4fd10cc0cd952b53fbaacd11c7da9733289b3f1d, 0x16c9181eae8f357258a9daa82383b303a17bca6c, 0xa7be39acb8125bcb5a1b372de0ed0a40ecec871a, 0xd534f238d2cf8738c9acb0b1be770c171e1a400d.
