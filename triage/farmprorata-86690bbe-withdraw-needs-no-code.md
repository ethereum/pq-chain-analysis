---
id: farmprorata-86690bbe-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: candidate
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This DYP farm keeps the DYP/USDT LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x86690bbe7a9683a8bad4812c2e816fd17bc9715c#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x1b50afed405c9930eae5fb3803418b03f9615b1c) with 1.45163e-08 DYP/USDT LP tokens in it already has code, a delegation. Its emergencyWithdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 12 accounts have a stake, 0.000121426 DYP/USDT LP tokens in all; 1 of them has code, an EIP-7702 delegation, with 1.45163e-08 DYP/USDT LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1b927f5f, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x1b50afed is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
