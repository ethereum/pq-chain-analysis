---
id: fegexv2-a4046226-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot withdraw wrapped ETH from this pool'
status: confirmed
severity: INFORMATIONAL
justification: 'withdrawWrap, the only payout, refuses an account with code; 1 user already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a"
  name: "FEGexV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  file: FEGexV2.sol
  line: 681
  has: require(isContract(msg.sender) == false, 'Unapproved contracts are not allowed to interact with the swap');
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  file: FEGexV2.sol
  line: 661
  has: bytes32 codehash;
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  file: FEGexV2.sol
  line: 884
  has: _pushUnderlying(tokenIn, msg.sender, amt);
  says: withdrawWrap pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000005dc1c09ec35812'
  from: '0xcd2a098584a05372f282923ff77cab8aedb25141'
  override:
    '0xf786c34106762ab4eeb45a51b42a62470e9d5332':
      code: '0x5f3560e01c8063a9059cbb1461004b57806323b872dd1461004b57806342842e0e1461004b578063b88d4fde1461004b57806340c10f191461004b57670466bb102097acbe5f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000cd2a098584a05372f282923ff77cab8aedb25141000000000000000000000000000000000000000000000000005dc1c09ec35812'
  says: 'withdrawWrap sends 0xcd2a0985 0.0263902 fETH: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
- id: plain
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000005dc1c09ec35812'
  from: '0xcd2a098584a05372f282923ff77cab8aedb25141'
  is: 0x
  says: an account without code can take its wrapped ETH out
  for: &id001
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000005dc1c09ec35812'
  from: '0xcd2a098584a05372f282923ff77cab8aedb25141'
  override:
    '0xcd2a098584a05372f282923ff77cab8aedb25141':
      code: '0x00'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-code
  code: '0x13806cde4d60a62c342878dbb7df144e7527f350'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-amount
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000009ad175c0cef8e7'
  from: '0x13806cde4d60a62c342878dbb7df144e7527f350'
  override:
    '0xf786c34106762ab4eeb45a51b42a62470e9d5332':
      code: '0x5f3560e01c8063a9059cbb1461004b57806323b872dd1461004b57806342842e0e1461004b578063b88d4fde1461004b57806340c10f191461004b57670466bb102097acbe5f5260205ff35b365f5f37365ffd'
    '0x13806cde4d60a62c342878dbb7df144e7527f350': &id002
      code: 0x
  reverts_with: '0xa9059cbb00000000000000000000000013806cde4d60a62c342878dbb7df144e7527f350000000000000000000000000000000000000000000000000009ad175c0cef8e7'
  says: 'withdrawWrap sends 0x13806cde 0.0435775 fETH: a token that echoes its call returns that transfer'
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000009ad175c0cef8e7'
  from: '0x13806cde4d60a62c342878dbb7df144e7527f350'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  data: '0x9ae77073000000000000000000000000000000000000000000000000009ad175c0cef8e7'
  from: '0x13806cde4d60a62c342878dbb7df144e7527f350'
  override:
    '0x13806cde4d60a62c342878dbb7df144e7527f350': *id002
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xf786c34106762ab4eeb45a51b42a62470e9d5332'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a'
  is: 317146501716880574
  says: the contract holds 0.317147 fETH
  for:
  - whose
  - notes
- id: head-code
  code: '0x13806cde4d60a62c342878dbb7df144e7527f350'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawWrap refuses a coded caller and pays an uncoded one; userBalanceInternal over every holder sums to _totalSupply2; seven users hold 0.0700031 fETH, one coded."
  claims: "a1b11e4039c9c3a1a44d78750ec8257e797374527aff19540e7dd551ccf96978"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "24ab7fd0d1f8ccd868abea4390f850d0aa6b7e86ea3a340c856ae6d2373f4b52"
related: []
---

## What happens

This trading pool keeps a wrapped ETH (fETH) balance for 7 users and pays it only in withdrawWrap, which refuses a caller that has code. A user whose account moves to code can no longer take its balance out.

## Evidence

- [withdrawWrap](https://etherscan.io/address/0xa40462266dc28db1d570fc8f8a0f4b72b8618f7a#code) refuses a caller that has code, with "Unapproved contracts are not allowed to interact with the swap".
- [A user](https://etherscan.io/address/0x13806cde4d60a62c342878dbb7df144e7527f350) that is owed 0.0435775 fETH already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

withdrawWrap carries noContract, which refuses a caller that has code, and pays the caller up to its recorded balance. withdrawToken, for the pool's other token, carries the same check; that token refuses the pool's transfers for everyone tried, so it adds nothing.

At the block, 7 users have fETH balances, 0.0700031 in all; 1 of them has code. The contract holds 0.317147 fETH. fETH has no price source here, so the value on this card leaves it out. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xcd2a0985, which has no code, can call withdrawWrap, and is refused once it has one byte of code. 0x13806cde is refused as it is.
- The balances of every account that called the pool, was named as a PayWrap payee, or is the factory or a reward pool were read with userBalanceInternal at the block; they sum to _totalSupply2, 0.211021 fETH. Seven user accounts hold 0.0700031 fETH in all; the rest sits with the factory and the reward-pool contracts.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x13806cde4d60a62c342878dbb7df144e7527f350.
