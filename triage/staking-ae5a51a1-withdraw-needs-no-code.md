---
id: staking-ae5a51a1-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their BONES back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 3 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xae5a51a160d896cd24f96f270ea5569cb3211038"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae5a51a160d896cd24f96f270ea5569cb3211038#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c"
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
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 527
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 535
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  lines:
  - 672
  - 674
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  lines:
  - 696
  - 698
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 683
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000001eea9f2464254fdc0000'
  from: '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f'
  is: 0x
  says: an account without code can call withdraw for 145,999 BONES
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000001eea9f2464254fdc0000'
  from: '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f'
  override:
    '0xe00e41f0eceff30d6707c71e9afd49418b6d5a7f':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  fn: balanceOf(address)(uint256)
  args:
  - '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  is: 1000000000000000000
  says: 0x253d51ed has 1 BONES in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd'
  override:
    '0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xe7c8537f92b4feefdc19bd6b4023dfe79400cb30'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  is: 478344828123426021613001
  says: the contract holds 478,344.83 BONES
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xae5a51a160d896cd24f96f270ea5569cb3211038'
  file: Staking.sol
  line: 775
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

This BONES staking pool keeps the BONES that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its BONES back. 3 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xae5a51a160d896cd24f96f270ea5569cb3211038#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x253d51ed1f82fa31c949680e4bfd29ccad3c5cfd) with 1 BONES in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 43 accounts have a stake, 146,041 BONES in all; 3 of them have code, EIP-7702 delegations, with 3 BONES. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe00e41f0, which has no code, can call withdraw, and is refused once it has one byte of code. 0x253d51ed is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
