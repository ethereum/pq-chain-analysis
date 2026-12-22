---
id: staking-836d1d7f-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their ETF back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 13 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x836d1d7f46aa5f047a060675de0bd074eae911a7"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x836d1d7f46aa5f047a060675de0bd074eae911a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8"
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
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  lines:
  - 644
  - 646
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  lines:
  - 668
  - 670
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 655
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002f3a1fd54afc0a7dbe00'
  from: '0x89022fa9e95630662a6fe25705f908711adf210d'
  is: 0x
  says: an account without code can call withdraw for 223,023.43 ETF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002f3a1fd54afc0a7dbe00'
  from: '0x89022fa9e95630662a6fe25705f908711adf210d'
  override:
    '0x89022fa9e95630662a6fe25705f908711adf210d':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  is: 8999000000000000000000
  says: 0x56abbf32 has 8,999 ETF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001e7d63665412c3c0000'
  from: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001e7d63665412c3c0000'
  from: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  override:
    '0x56abbf32376d57b1c6ea2ebeb939f4256e536817':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x2fcbd5a6eb694d573d280664393681cb52b9a98b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  is: 890631116786311772114838
  says: the contract holds 890,631.12 ETF
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 735
  has: function removeTokens(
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

This ETF staking pool keeps the ETF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its ETF back. 13 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x836d1d7f46aa5f047a060675de0bd074eae911a7#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x56abbf32376d57b1c6ea2ebeb939f4256e536817) with 8,999 ETF in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 137 accounts have a stake, 319,426.88 ETF in all; 13 of them have code, EIP-7702 delegations, with 13,033 ETF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x89022fa9, which has no code, can call withdraw, and is refused once it has one byte of code. 0x56abbf32 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
