---
id: contract-62052b74-withdraw-needs-no-code
format: 2
title: 'Node buyers whose account has code cannot take their node token out'
status: confirmed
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
- id: origin
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: '333214'
  says: the code compares the caller with the transaction's sender (CALLER, ORIGIN, EQ)
  for:
  - notes
- id: other-caller
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x50baa6220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x62052b7457b521ca8a87ce8c8423107a71a83796':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000015': '0x00000000000000000000000096543839261b98b6da4da72d7ae5361e59c792d9'
  reverts_with: Not token owner
  says: with the lock opened, another caller without code is refused
  for:
  - what
  - evidence-2
  - justification
- id: lock-slot
  storage: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  slot: '0x15'
  is: '0x00000000000000000000000196543839261b98b6da4da72d7ae5361e59c792d9'
  says: slot 21 holds the flag word with bit 160 set
  for:
  - notes
- id: lock-setter
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x211e28b60000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Controlled: only multisig'
  says: the lock setter refuses a caller other than the controller
  for:
  - notes
- id: controller
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x03306151'
  is: '0x000000000000000000000000e1d719a0ff0ebe65029e1ea4386966f2460781cf'
  says: the contract records 0xe1d719a0 as its controller
  for:
  - notes
- id: owner-address
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: owner()(address)
  is: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  says: the owner is 0xda5fd47d
  for:
  - notes
  - admin
- id: set-controller-owner
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x350a1882000000000000000000000000e1d719a0ff0ebe65029e1ea4386966f2460781cf'
  from: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  is: 0x
  says: the owner can replace the controller
  for:
  - notes
- id: set-controller-other
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x350a1882000000000000000000000000e1d719a0ff0ebe65029e1ea4386966f2460781cf'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Controlled: only multisig or owner'
  says: another caller cannot replace the controller
  for:
  - notes
- id: emergency
  selector: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: emergencyWithdraw(address,address,uint256)
  says: the code has emergencyWithdraw(address,address,uint256)
  for:
  - notes
- id: head-code
  code: '0xe23e1e4bb85943645d59aa3d5264a9e4e709231e'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode gate, the node owner and lock slot, the controller and owner calls, and all 3,912 held nodes' owners' code re-run at the block; 46 buyers have code."
  claims: "93d2a061d69d5a2ab5ba6609ad611096cb039813d3f30e8a7e7f10547ff173bd"
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode gate, the node owner and lock slot, the controller and owner calls, and all 3,912 held nodes' owners' code re-run at the block; 46 buyers have code."
  claims: "995dfe8883eded9bd4038ac1f02a786b1a243efe34bf70fe74e8c2829b9d53d3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "e77b6d55ca910948cebc1d53a221b2d33ef228ccc9375d0e8dd300a7e985a7cb"
related: []
---

## What happens

MUMUBIT sells node tokens and keeps each one in the contract for its buyer. When the controller opens withdrawals, only the buyer can take its node out, and that call refuses an account that has code. A buyer whose account moves to code can no longer get its node.

## Evidence

- [withdrawToken](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) refuses a caller that has code, before it looks at the token.
- [The contract](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) holds 3,912 sold nodes, one for each buyer. Withdrawals are still locked for everyone; with the lock opened, 0x98f768c9 can take out node 1, but not once its account has code.

## Reviewer notes

### Mechanism

The source is not verified. withdrawToken(uint256) (0x50baa622) checks in turn that the caller has no code ("Contract not allowed"), that tx.origin is the caller, that tokenOwner names the caller, and that the withdrawal lock (bit 160 of slot 21) is open; it then hands over the token. The lock can only be opened by the controller 0xe1d719a0 (setLocked(bool), 0x211e28b6, refuses other callers with "Controlled: only multisig"); the owner 0xda5fd47d can replace the controller (0x350a1882). emergencyWithdraw(address,address,uint256) (0xe63ea408) lets the controller move a token out by hand; nothing obliges it to.

At the block: the contract holds 3,912 nodes, one per buyer; 46 of those buyers already have code, all EIP-7702 delegations. Withdrawals are locked, so nobody can take a node out yet. A buyer can clear its delegation with its key before withdrawing. At the head (block 26,691,755), all 46 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block with the lock bit cleared: 0x98f768c9 takes out node 1, and is refused once it has one byte of code; another caller without code is refused as "Not token owner".
- tokenOwner and ownerOf were read for ids 1 to 4,199: 3,912 nodes remain in the contract, one per buyer; each buyer's code was read, and 46 have code, all EIP-7702 delegations.
- The lock setter refuses a caller other than the controller, and the owner can replace the controller; the owner and controller were read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 3912 accounts; at 26,699,774, 46 are refused, all EIP-7702 delegations at 26,691,755; read: 0xe23e1e4bb85943645d59aa3d5264a9e4e709231e (EIP-7702 delegation).
