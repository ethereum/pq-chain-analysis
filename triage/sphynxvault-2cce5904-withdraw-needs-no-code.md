---
id: sphynxvault-2cce5904-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their ERA back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; 3 accounts with a deposit already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2cce59044b444dc76ae1981cc6171d9766896c58"
  name: "SphynxVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2cce59044b444dc76ae1981cc6171d9766896c58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0ddab4ca1da09e3c3e2a060454e7f5dfeea9a2b1"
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
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: SphynxVault.sol
  line: 916
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: SphynxVault.sol
  line: 1213
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: SphynxVault.sol
  lines:
  - 1140
  - 1140
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: SphynxVault.sol
  lines:
  - 987
  - 987
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: SphynxVault.sol
  line: 1174
  has: safeTransfer(msg.sender, currentAmount)
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x2fd15b7c79dbf3d30842c23e1e478517f50f9139'
  is: 0x
  says: an account without code can call withdraw for 0.1 vault shares
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x2fd15b7c79dbf3d30842c23e1e478517f50f9139'
  override:
    '0x2fd15b7c79dbf3d30842c23e1e478517f50f9139':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: userInfo(address)(uint256)
  args:
  - '0x9be6010695d651b10e72f2490256c215c36673cf'
  is: 1317461146469016571513
  says: 0x9be60106 has 1,317.46 vault shares in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x9be6010695d651b10e72f2490256c215c36673cf'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x9be6010695d651b10e72f2490256c215c36673cf'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x9be6010695d651b10e72f2490256c215c36673cf'
  override:
    '0x9be6010695d651b10e72f2490256c215c36673cf':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault stakes the ERA that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its ERA back. 3 accounts with a deposit already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x2cce59044b444dc76ae1981cc6171d9766896c58#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x9be6010695d651b10e72f2490256c215c36673cf) with 1,317.46 vault shares in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The admin's rescue function, inCaseTokensGetStuck, refuses the deposited token.

At the block, 35 accounts have a deposit, 43,707.06 vault shares in all; 3 of them have code, all of it EIP-7702 delegations, with 1,625.52 vault shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Shares are recorded per account and can't be transferred. The executed calls redeem a small part, because the vault can't pay a full withdrawal now.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2fd15b7c, which has no code, can call withdraw, and is refused once it has one byte of code. 0x9be60106 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
