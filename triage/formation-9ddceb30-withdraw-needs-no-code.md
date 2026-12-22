---
id: formation-9ddceb30-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; 3 accounts with a deposit already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9ddceb30515ed297c1b72ff8f848f254104b7a12"
  name: "Formation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ddceb30515ed297c1b72ff8f848f254104b7a12#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 768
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
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 677
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 488
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 494
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000001cd8bf10eb907d3056'
  from: '0x97275075a5461e1dde3f18fab487e244b34a59c9'
  is: '0x00000000000000000000000000000000000000000000001cd8bf10eb907d305600000000000000000000000000000000000000000000001cd8bf10eb907d3056'
  says: an account without code can call withdraw for 532.127 DAI
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000001cd8bf10eb907d3056'
  from: '0x97275075a5461e1dde3f18fab487e244b34a59c9'
  override:
    '0x97275075a5461e1dde3f18fab487e244b34a59c9':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  is: 10000000000000000000
  says: 0x5853ed4f has 10 DAI in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008ac7230489e80000'
  from: '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008ac7230489e80000'
  from: '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  override:
    '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85':
      code: 0x
  is: '0x0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000000000000000000000000000008ac7230489e80000'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  is: 768446190417284938531
  says: the contract holds 768.446 DAI
  for:
  - whose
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

This DAI vault keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back. 3 accounts with a deposit already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x9ddceb30515ed297c1b72ff8f848f254104b7a12#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85) with 10 DAI in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 42 accounts have a deposit, 768.446 DAI in all; 3 of them have code, EIP-7702 delegations, with 10.0028 DAI. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x97275075, which has no code, can call withdraw, and is refused once it has one byte of code. 0x5853ed4f is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
