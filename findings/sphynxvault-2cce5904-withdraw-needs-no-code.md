---
id: sphynxvault-2cce5904-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their ERA back'
status: confirmed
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
- id: total
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: 'totalShares()(uint256)'
  is: 43707060417206447502270
  says: 'the vault records 43,707.06 shares in all'
  for:
  - notes
  - whose
- id: assets
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: 'balanceOf()(uint256)'
  is: 40173911926889225926128313
  says: 'the vault holds 40,173,911.93 ERA in all'
  for:
  - notes
- id: available
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: 'available()(uint256)'
  is: 410513216286043502019029
  says: '410,513.22 ERA is available locally'
  for:
  - notes
- id: full
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000476b723c81589c8e79'
  from: '0x9be6010695d651b10e72f2490256c215c36673cf'
  override:
    '0x9be6010695d651b10e72f2490256c215c36673cf':
      code: '0x'
  reverts_with: 'SafeMath: subtraction overflow'
  says: 'the vault cannot pay a full withdrawal now'
  for:
  - notes
- id: in-case
  source: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  file: 'SphynxVault.sol'
  line: 1081
  has: 'require(_token != address(token), "Token cannot be same as deposit token");'
  says: 'inCaseTokensGetStuck refuses the deposit token'
  for:
  - notes
- id: code-2
  code: '0x20ad21f9d4b4ff13a562a6f5123e65127ff23c0b'
  is: delegation
  says: 'one of the three depositors with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: 'userInfo(address)(uint256)'
  args:
  - '0x20ad21f9d4b4ff13a562a6f5123e65127ff23c0b'
  is: 308024949033280394274
  says: '0x20ad21f9 has 308.025 vault shares in it'
  for:
  - notes
- id: code-3
  code: '0x248d8cbf0c7854f285c2c1c4e601a2bbc687138b'
  is: delegation
  says: 'one of the three depositors with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x2cce59044b444dc76ae1981cc6171d9766896c58'
  fn: 'userInfo(address)(uint256)'
  args:
  - '0x248d8cbf0c7854f285c2c1c4e601a2bbc687138b'
  is: 31043906252918407
  says: '0x248d8cbf has 0.0310439 vault shares in it'
  for:
  - notes

- id: head-code
  code: '0x9be6010695d651b10e72f2490256c215c36673cf'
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
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and withdrawAll carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code. The vault records 43,707.06 shares and holds 40,173,911.93 ERA with 410,513.22 ERA available; 3 depositors have EIP-7702 delegations holding 1,317.46, 308.025 and 0.0310439 shares, their withdrawal is refused today and passes once the delegation is cleared; a full withdrawal of the largest stake reverts because the vault cannot pay it now, and inCaseTokensGetStuck refuses the deposit token. No other card covers this address."
  claims: "4d425feca06383d141b9c1ecd3df8a6ba63a28fa5aa855bb27c7ad76d48d7518"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "7dfe66d989fd819c3ac4964e299255b10f2de1155766dcf4d5500559c7732e34"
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

At the block, 35 accounts have a deposit, 43,707.06 vault shares in all; 3 of them have code, all of it EIP-7702 delegations, with 1,625.52 vault shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Shares are recorded per account and can't be transferred. The executed calls redeem a small part, because the vault can't pay a full withdrawal now. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2fd15b7c, which has no code, can call withdraw, and is refused once it has one byte of code. 0x9be60106 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 35 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x9be6010695d651b10e72f2490256c215c36673cf, 0x20ad21f9d4b4ff13a562a6f5123e65127ff23c0b, 0x248d8cbf0c7854f285c2c1c4e601a2bbc687138b.
