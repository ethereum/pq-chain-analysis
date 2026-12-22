---
id: goldfarmfaas-25481a2a-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their FEG back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 8 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x25481a2a4c2f8a08c57056727a4b8c474e339aa1"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25481a2a4c2f8a08c57056727a4b8c474e339aa1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 692
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 816
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 821
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000298a8c7df7f5d60000'
  from: '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e'
  is: 0x
  says: an account without code can call withdraw for 766,300,000,000 FEG
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000298a8c7df7f5d60000'
  from: '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e'
  override:
    '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  is: 970000000000000000
  says: 0xe3ccc348 has 970,000,000 FEG in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000d7621dc58210000'
  from: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000d7621dc58210000'
  from: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  override:
    '0xe3ccc348542aa666cffa65004ea111a7fc88fc09':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x389999216860ab8e0175387a0c90e5c52522c945'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  is: 1987567113909136913925
  says: the contract holds 1.988 trillion FEG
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

This FEG farm keeps the FEG that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its FEG back. 8 accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x25481a2a4c2f8a08c57056727a4b8c474e339aa1#code) refuses any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xe3ccc348542aa666cffa65004ea111a7fc88fc09) with 970,000,000 FEG in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The farm has no owner left (owner() is the zero address), so nobody can repay a refused user by hand.

At the block, 55 accounts have a stake, 1.129 trillion FEG in all; 8 of them have code, EIP-7702 delegations, with 970,000,001.84 FEG. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xcd379dcb, which has no code, can call withdraw, and is refused once it has one byte of code. 0xe3ccc348 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
