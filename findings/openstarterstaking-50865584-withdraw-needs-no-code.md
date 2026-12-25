---
id: openstarterstaking-50865584-withdraw-needs-no-code
format: 2
title: 'A staker whose account has code cannot unstake its APE tokens'
status: confirmed
severity: INFORMATIONAL
justification: 'unstake, the only payout, refuses an account with code; 1 staker already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x508655849fd2c5640e40ca6e2ce84eba3cbf7090"
  name: "OpenStarterStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x508655849fd2c5640e40ca6e2ce84eba3cbf7090#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Unstake before the account moves to code; a delegated account can clear its delegation first and then unstake.'
evidence_level: onchain
checks:
- id: gate
  source: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  file: /contracts/OpenStarterStaking.sol
  line: 105
  has: require(!address(msg.sender).isContract(), "No contracts");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  file: /contracts/lib/Address.sol
  line: 33
  has: size := extcodesize(account)
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  file: /contracts/OpenStarterStaking.sol
  line: 118
  has: ERC20(stakingTokens[stakeTokenIndex]).transfer(msg.sender, _amount);
  says: unstake pays the caller
  for:
  - what
  - notes
- id: their-code
  code: '0x64977acf5dec2754d59f7fa7ae96ce564d969b85'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-amount
  call: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  data: '0x9e2c8a5b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ac7230489e80000'
  from: '0x64977acf5dec2754d59f7fa7ae96ce564d969b85'
  override:
    '0x4d224452801aced8b2f0aebe155379bb5d594381':
      code: '0x5f3560e01c8063a9059cbb1461004b57806323b872dd1461004b57806342842e0e1461004b578063b88d4fde1461004b57806340c10f191461004b57678ac7230489e800005f5260205ff35b365f5f37365ffd'
    '0x64977acf5dec2754d59f7fa7ae96ce564d969b85': &id001
      code: 0x
  reverts_with: '0xa9059cbb00000000000000000000000064977acf5dec2754d59f7fa7ae96ce564d969b850000000000000000000000000000000000000000000000008ac7230489e80000'
  says: 'unstake sends 0x64977acf 10 APE: a token that echoes its call returns that transfer'
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  data: '0x9e2c8a5b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ac7230489e80000'
  from: '0x64977acf5dec2754d59f7fa7ae96ce564d969b85'
  reverts_with: No contracts
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  data: '0x9e2c8a5b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ac7230489e80000'
  from: '0x64977acf5dec2754d59f7fa7ae96ce564d969b85'
  override:
    '0x64977acf5dec2754d59f7fa7ae96ce564d969b85': *id001
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x508655849fd2c5640e40ca6e2ce84eba3cbf7090'
  is: 10000000000000000000
  says: the contract holds 10 APE
  for:
  - whose
  - notes
- id: head-code
  code: '0x64977acf5dec2754d59f7fa7ae96ce564d969b85'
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
  note: "tools/verify_card.py, another model, from --prepare: unstake refuses a coded caller and pays an uncoded one; the stakers array has two addresses, and getUserBalances shows 0x64977acf holds 10 APE (coded), 0x18c6a47a none."
  claims: "331d9616cefdab269a55ac126b3bc2a317c69bbd135dbf99d5bb6d0b65454cf1"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "91c1b2972ba48dc20e8cf6313a87ce363266cb758f91aca4e9ad42cb1fe4eccc"
related: []
---

## What happens

This staking contract gives a stake back only in unstake, which refuses a caller that has code. If its one staker's account moves to code, that account can no longer take its APE tokens out.

## Evidence

- [unstake](https://etherscan.io/address/0x508655849fd2c5640e40ca6e2ce84eba3cbf7090#code) refuses a caller that has code, with "No contracts".
- [The only staker](https://etherscan.io/address/0x64977acf5dec2754d59f7fa7ae96ce564d969b85) that is owed 10 APE already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

unstake refuses a caller that has code and pays the caller up to its recorded stake of one token.

At the block, 1 staker has a stake of 10 APE; 1 of them has code. The contract holds 10 APE. APE has no price source here, so the value on this card leaves it out. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x64977acf is refused as it is, and its call goes through once its delegation is cleared.
- The stakers array has two addresses; getUserBalances at the block shows 0x64977acf holds 10 APE and 0x18c6a47a holds none. unstake was run for 0x64977acf with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 1 account; at 26,699,774, 1 has an EIP-7702 delegation: 0x64977acf5dec2754d59f7fa7ae96ce564d969b85.
