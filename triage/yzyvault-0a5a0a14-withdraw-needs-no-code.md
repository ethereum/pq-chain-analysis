---
id: yzyvault-0a5a0a14-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their YZY/WETH LP tokens back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 11 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe"
  name: "YZYVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf01a907407413f5168bff558119606054c585302"
value:
  usd: 2612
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
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 739
  has: 'require(!isContract(_msgSender()), "Vault: Could not be contract.");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 1102
  has: size := extcodesize(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  lines:
  - 797
  - 798
  has: '!isContract(_msgSender())'
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 821
  has: transfer(_msgSender(), amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000006c5f4066cad4e9a5'
  from: '0xaaa313393e79ea3454939e843e0aa8dec66a9949'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account without code can call unstake for 7.80903 YZY/WETH LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000006c5f4066cad4e9a5'
  from: '0xaaa313393e79ea3454939e843e0aa8dec66a9949'
  override:
    '0xaaa313393e79ea3454939e843e0aa8dec66a9949':
      code: '0x00'
  reverts_with: 'Vault: Could not be contract.'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  fn: _stakers(address)(uint256)
  args:
  - '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  is: 1135364979053571035
  says: 0xac537358 has 1.13536 YZY/WETH LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000000fc1a06edae82bdb'
  from: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  reverts_with: 'Vault: Could not be contract.'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  data: '0x2e17de780000000000000000000000000000000000000000000000000fc1a06edae82bdb'
  from: '0xac5373587b5187346e25c1b0b47d60a7c2d22e21'
  override:
    '0xac5373587b5187346e25c1b0b47d60a7c2d22e21':
      code: 0x
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x2cda371f367208c15390727839172941f48f532d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  is: 61962003992583031587
  says: the contract holds 61.962 YZY/WETH LP tokens
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe'
  file: YZYVault.sol
  line: 967
  has: function emergencyWithdrawToken(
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

YZYVault keeps the YZY/WETH LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back. 11 accounts with a stake already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x0a5a0a14419f9db1da68cf2f550720e5df49d4fe#code) refuses any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xac5373587b5187346e25c1b0b47d60a7c2d22e21) with 1.13536 YZY/WETH LP tokens in it already has code, a delegation. Its unstake call is refused today.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. The owner can take out the vault's own token with emergencyWithdrawToken, but no function lets anyone else pay out a user's LP tokens.

At the block, 89 accounts have a stake, 61.962 YZY/WETH LP tokens in all; 11 of them have code, EIP-7702 delegations, with 3.0371 YZY/WETH LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The reward claims carry the same check. Its 1.74 ETH is change from the liquidity that stakers' ETH bought; no function pays it out.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xaaa31339, which has no code, can call unstake, and is refused once it has one byte of code. 0xac537358 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
