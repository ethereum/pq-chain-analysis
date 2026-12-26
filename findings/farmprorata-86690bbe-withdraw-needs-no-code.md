---
id: farmprorata-86690bbe-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x86690bbe7a9683a8bad4812c2e816fd17bc9715c"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86690bbe7a9683a8bad4812c2e816fd17bc9715c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 1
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
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 941
  has: function withdraw(uint amountToWithdraw) public noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 960
  has: function emergencyWithdraw(uint amountToWithdraw) public noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000238d59907400'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  is: 0x
  says: an account without code can call emergencyWithdraw for 3.909e-05 DYP/USDT LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000238d59907400'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  override:
    '0x1b927f5f8680b660be3f545a36bffca62628d762':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x1b50afed405c9930eae5fb3803418b03f9615b1c'
  is: 14516297545
  says: 0x1b50afed has 1.45163e-08 DYP/USDT LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x1b50afed405c9930eae5fb3803418b03f9615b1c'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000000000003613d1f49'
  from: '0x1b50afed405c9930eae5fb3803418b03f9615b1c'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000000000003613d1f49'
  from: '0x1b50afed405c9930eae5fb3803418b03f9615b1c'
  override:
    '0x1b50afed405c9930eae5fb3803418b03f9615b1c':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x76911e11fddb742d75b83c9e1f611f48f19234e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  is: 121425558264584
  says: the contract holds 0.000121426 DYP/USDT LP tokens
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 1189
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: owner()(address)
  args: []
  is: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  says: the owner is 0x910090ea
  for:
  - notes
- id: owner-code
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: owner-rescue
  source: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  file: browser/staking71.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's transferAnyERC20Token refuses the deposit token
  for:
  - notes
  - evidence-1
- id: owner-rescue-call
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: transferAnyERC20Token(address,address,uint256)
  args:
  - '0x76911e11fddb742d75b83c9e1f611f48f19234e4'
  - '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  - 1
  from: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  reverts_with: Admin cannot transfer out deposit tokens from this vault!
  says: the owner's rescue refuses the deposit token
  for:
  - notes
  - evidence-1
- id: count
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: getNumberOfHolders()(uint256)
  args: []
  is: 12
  says: 12 accounts have a stake
  for:
  - notes
  - evidence-2
- id: total
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: totalTokens()(uint256)
  args: []
  is: 121425558264584
  says: the pool records 0.000121426 UNI-V2 staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: cliff
  call: '0x86690bbe7a9683a8bad4812c2e816fd17bc9715c'
  fn: cliffTime()(uint256)
  args: []
  is: 7776000
  says: withdraw waits 7,776,000 seconds after the last deposit
  for:
  - notes
- id: head-code
  code: '0x1b50afed405c9930eae5fb3803418b03f9615b1c'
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the cliff, the staked total, the owner, the owner's rescue and the coded staker re-run at the block; no other function pays the stake."
  claims: "11e7e09c5882176e2dcf7aebcd04415d223854db269dc9b4e8b8384b4c7c4c1b"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the cliff, the staked total, the owner, the owner's rescue and the coded staker re-run at the block; no other function pays the stake."
  claims: "773f6ea0bda172ca63930d4ab5b1e6bbb975eedb4ec591a0321ff0d1ed8f1962"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "325af0e2e57aa3752c001fd9398dfd9134ace34a7bdb895a494d68a329d7fd6b"
related: []
---

## What happens

This DYP farm keeps the DYP/USDT LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x86690bbe7a9683a8bad4812c2e816fd17bc9715c#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x1b50afed405c9930eae5fb3803418b03f9615b1c) with 1.45163e-08 DYP/USDT LP tokens in it already has code, a delegation. Its emergencyWithdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. Both wait out a cliff after the last deposit, and the cliff has passed for every staker at the block. The owner can't move the deposited tokens out: transferAnyERC20Token and transferAnyOldERC20Token refuse them.

At the block, 12 accounts have a stake, 0.000121426 DYP/USDT LP tokens in all; 1 of them has code, an EIP-7702 delegation, with 1.45163e-08 DYP/USDT LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1b927f5f, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x1b50afed is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; holder count, staked total, cliff, owner and owner rescue added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 12 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x1b50afed405c9930eae5fb3803418b03f9615b1c.
