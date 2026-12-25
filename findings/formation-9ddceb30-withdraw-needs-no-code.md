---
id: formation-9ddceb30-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: confirmed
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
- id: token
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: token()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the deposit token is DAI
  for:
  - notes
  - what
- id: total
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: totalDeposited()(uint256)
  args: []
  is: 768446190417284881562
  says: the contract records 768.446 DAI for depositors
  for:
  - notes
  - whose
- id: governance
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: governance()(address)
  args: []
  is: '0xc02641c1d1a350b06537010978f6eed220320acf'
  says: governance is the Safe at 0xc02641c1
  for:
  - notes
- id: governance-code
  code: '0xc02641c1d1a350b06537010978f6eed220320acf'
  is: contract
  says: governance is a contract
  for:
  - notes
- id: governance-threshold
  call: '0xc02641c1d1a350b06537010978f6eed220320acf'
  fn: getThreshold()(uint256)
  args: []
  is: 4
  says: the governance Safe needs 4 signatures
  for:
  - notes
- id: governance-owners
  call: '0xc02641c1d1a350b06537010978f6eed220320acf'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xb4247b0010f269ebaf9ad87d3bbb53431a0f333a'
  - '0x8da20785527fe5d0a0d6ae806af274b954e493ab'
  - '0x82b9ea6471608a252427dcaed88aaf8cd53a7139'
  - '0x1471045a24974f425e6070897ef5e7c56afaa9bf'
  - '0x1607fbe649692a920aa9c3916b31e73e6c8342ef'
  says: the governance Safe has five signers
  for:
  - notes
- id: sentinel
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: sentinel()(address)
  args: []
  is: '0xf03474b3c2c8c449362833a7ee4952acf6bf25e0'
  says: the sentinel is the Safe at 0xf03474b3
  for:
  - notes
- id: sentinel-code
  code: '0xf03474b3c2c8c449362833a7ee4952acf6bf25e0'
  is: contract
  says: the sentinel is a contract
  for:
  - notes
- id: sentinel-threshold
  call: '0xf03474b3c2c8c449362833a7ee4952acf6bf25e0'
  fn: getThreshold()(uint256)
  args: []
  is: 1
  says: the sentinel Safe needs 1 signature
  for:
  - notes
- id: sentinel-owners
  call: '0xf03474b3c2c8c449362833a7ee4952acf6bf25e0'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x4c5a334176919e47104b8cb625e53715ccd7eefa'
  - '0x4425461b9e97ec98660255715d8e7e6d5e5c8c04'
  says: the sentinel Safe has two signers
  for:
  - notes
- id: transmuter
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: transmuter()(address)
  args: []
  is: '0x0000000000000000000000003ed6355ad74605c0b09415d6b0b29a294fd31265'
  says: the transmuter is 0x3ed6355a
  for:
  - notes
- id: only-gov
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 692
  has: 'require(msg.sender == governance, "Formation: only governance.");'
  says: only governance can change the settings
  for:
  - notes
- id: limit-setter
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 310
  has: function setCollateralizationLimit(uint256 _limit) external onlyGov {
  says: governance can change the collateralization limit
  for:
  - notes
- id: migrate
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 368
  has: function migrate(IVaultAdapter _adapter) external expectInitialized onlyGov {
  says: governance can change the vault adapter
  for:
  - notes
- id: emergency-exit
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: emergencyExit()(bool)
  args: []
  is: true
  says: emergency exit is on, which stops deposits but not withdrawals
  for:
  - notes
- id: deposit-closed
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 465
  has: require(!emergencyExit, "emergency pause enabled");
  says: deposit is closed by emergency exit
  for:
  - notes
- id: health
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 496
  has: '"Action blocked: unhealthy collateralization ratio"'
  says: withdraw also refuses an unhealthy account
  for:
  - notes
- id: last-deposit
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 490
  has: require(block.number > _cdp.lastDeposit, "");
  says: withdraw refuses a deposit made in the same block
  for:
  - notes
- id: repay
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 506
  has: noContractAllowed
  says: repay carries the same check
  for:
  - notes
- id: liquidate
  source: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  file: contracts/Formation.sol
  line: 531
  has: noContractAllowed
  says: liquidate carries the same check
  for:
  - notes
- id: vault-count
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: vaultCount()(uint256)
  args: []
  is: 2
  says: the contract has two vaults
  for:
  - notes
- id: code-2
  code: '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  is: delegation
  says: one of the 3 depositors with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  is: 2841519660815457
  says: 0x3b15cec2 has 0.00284152 DAI in it
  for:
  - notes
- id: code-3
  code: '0x5ed293d6a1a222918eae9138190183c8b9551018'
  is: delegation
  says: one of the 3 depositors with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x9ddceb30515ed297c1b72ff8f848f254104b7a12'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x5ed293d6a1a222918eae9138190183c8b9551018'
  is: 1
  says: 0x5ed293d6 has 1e-18 DAI in it
  for:
  - notes
- id: head-code
  code: '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, its guards, emergency exit, the DAI total, the governance Safe and the coded depositors re-run at the block; no other function pays the deposit."
  claims: "fdc308e224623f07a7d31f67630eb93cb54d33e9d385418b53d7fb8cf6be63c9"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, its guards, emergency exit, the DAI total, the governance Safe and the coded depositors re-run at the block; no other function pays the deposit."
  claims: "8a9645b13a7c12f6addd8cf546e20dccb842b8b6e0243b7e3dfbed179fb13371"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "afaa6ad9d0b7afdb6448042c16ecf95edea9b34490cbd5c002d88683846e8f16"
related: []
---

## What happens

This DAI vault keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back. 3 accounts with a deposit already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x9ddceb30515ed297c1b72ff8f848f254104b7a12#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85) with 10 DAI in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. withdraw also refuses a deposit made in the same block and one that would leave the account unhealthy. Emergency exit is on, which stops deposits but not withdrawals. Governance, a Safe, can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 42 accounts have a deposit, 768.446 DAI in all; 3 of them have code, EIP-7702 delegations, with 10.0028 DAI. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x97275075, which has no code, can call withdraw, and is refused once it has one byte of code. 0x5853ed4f is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; token, total, governance, emergency exit, guards and every coded depositor added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 42 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85, 0x3b15cec2d922ab0ef74688bcc1056461049f89cb, 0x5ed293d6a1a222918eae9138190183c8b9551018.
