---
id: contract-62052b74-withdraw-needs-no-code
format: 2
title: 'Node buyers whose account has code cannot take their node token out'
status: candidate
severity: INFORMATIONAL
justification: 'The contract keeps every sold node; only its buyer can take it out, and the call refuses an account with code.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x62052b7457b521ca8a87ce8c8423107a71a83796"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Accept a buyer''s account that has code, or let the buyer name a recipient; buyers should take the node out before migrating.'
evidence_level: onchain
checks:
- id: exit
  selector: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: withdrawToken(uint256)
  says: the code has withdrawToken(uint256), the buyer's exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: gate
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: 333b1580
  says: the code reads the caller's code size (CALLER, then EXTCODESIZE)
  for:
  - what
  - evidence-1
- id: owner
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: tokenOwner(uint256)(address)
  args:
  - 1
  is: '0x98f768c9dc9e8ab298375d422c2ea3818dd4c8b2'
  says: node 1 is recorded for 0x98f768c9
  for:
  - notes
  - evidence-2
- id: held
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: balanceOf(address)(uint256)
  args:
  - '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  is: 3912
  says: the contract itself holds 3912 node tokens
  for:
  - evidence-2
  - whose
  - notes
- id: locked
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x50baa6220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x98f768c9dc9e8ab298375d422c2ea3818dd4c8b2'
  reverts_with: Withdrawal locked
  says: withdrawals are locked at the block, for everyone
  for:
  - evidence-2
  - notes
- id: plain
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x50baa6220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x98f768c9dc9e8ab298375d422c2ea3818dd4c8b2'
  override:
    '0x62052b7457b521ca8a87ce8c8423107a71a83796': &id001
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000015': '0x00000000000000000000000096543839261b98b6da4da72d7ae5361e59c792d9'
  is: 0x
  says: with the lock opened, a buyer without code takes out its node
  for: &id002
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x50baa6220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x98f768c9dc9e8ab298375d422c2ea3818dd4c8b2'
  override:
    '0x62052b7457b521ca8a87ce8c8423107a71a83796': *id001
    '0x98f768c9dc9e8ab298375d422c2ea3818dd4c8b2':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id002
- id: their-node
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: tokenOwner(uint256)(address)
  args:
  - 92
  is: '0xe23e1e4bb85943645d59aa3d5264a9e4e709231e'
  says: node 92 is recorded for 0xe23e1e4b
  for:
  - notes
- id: their-code
  code: '0xe23e1e4bb85943645d59aa3d5264a9e4e709231e'
  is: delegation
  says: that buyer's account already has code
  for:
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

MUMUBIT sells node tokens and keeps each one in the contract for its buyer. When the owner opens withdrawals, only the buyer can take its node out, and that call refuses an account that has code. A buyer whose account moves to code can no longer get its node.

## Evidence

- [withdrawToken](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) refuses any caller that has code, before it looks at the token.
- [The contract](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) holds 3,912 sold nodes. Withdrawals are still locked for everyone; with the lock opened, 0x98f768c9 can take out node 1, but not once its account has code.

## Reviewer notes

### Mechanism

The source is not verified. withdrawToken(uint256) (0x50baa622) checks in turn that the caller has no code ("Contract not allowed"), that it is the transaction's sender, that tokenOwner names it, and that the owner has opened withdrawals (setLocked). It then hands over the token. transferFrom only works for the token's holder, which is the contract until then.

At the block: 3,912 nodes, one per buyer; 46 are recorded for accounts that already have code. Withdrawals are locked (bit 160 of slot 21 is set) and only the owner can open them, so nobody can take a node out yet. The owner's emergencyWithdraw(address,address,uint256) can move a token out by hand; nothing obliges it to.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block with the lock bit cleared: 0x98f768c9 takes out node 1, and is refused once it has one byte of code.
- tokenOwner was read for ids 1 to 4,199, with each buyer's code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
