---
id: gnosissafe-0efccbb9-delegate-module
format: 2
title: "Safe lets an outside manager's keys act via a roles module without its owners"
status: candidate
severity: LOW
justification: "Forged manager keys can call what the role allows; the Safe can revoke the role or disable the module, one setting."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0x0efccbb9e2c09ea29551879bd9da32362b32fc89"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0efccbb9e2c09ea29551879bd9da32362b32fc89#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2947256
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the manager move to post-quantum signers, or revoke its role or disable the roles module."
evidence_level: source
checks:
- id: member-gate
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "contracts/PermissionChecker.sol"
  line: 35
  has: "if (!role.members[sentOrSignedByModule()]) {"
  says: a call runs only for a member of the role
  for: [what, notes]
- id: sig
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 64
  has: "return (hash, ecrecover(hash, v, r, s));"
  says: a member may also act by an appended ECDSA signature
  for: [what, notes]
- id: assign
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "contracts/Roles.sol"
  line: 73
  has: ") external onlyOwner {"
  says: the roles module's owner assigns and revokes members
  for: [justification, action]
- id: disable
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/ModuleManager.sol"
  line: 47
  has: "function disableModule(address prevModule, address module) public authorized {"
  says: only the Safe itself, by its owners' quorum, can disable a module
  for: [justification, action]
- id: enabled
  call: "0x0efccbb9e2c09ea29551879bd9da32362b32fc89"
  fn: isModuleEnabled(address)(bool)
  args: ["0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"]
  is: true
  says: the Safe has this roles module enabled
  for: [what, evidence-1]
- id: mod-owner
  call: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  fn: owner()(address)
  is: "0x0efccbb9e2c09ea29551879bd9da32362b32fc89"
  says: the roles module is owned by the Safe itself
  for: [justification, evidence-1]
- id: mod-avatar
  call: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  fn: avatar()(address)
  is: "0x0efccbb9e2c09ea29551879bd9da32362b32fc89"
  says: the roles module acts on this Safe
  for: [what]
- id: member-module
  call: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  fn: isModuleEnabled(address)(bool)
  args: ["0x60716991acda9e990bfb3b1224f1f0fb81538267"]
  is: true
  says: the manager account may call through the roles module
  for: [what, evidence-2]
- id: member-passes
  call: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x60716991acda9e990bfb3b1224f1f0fb81538267"
  reverts_with: "0xd0a9bf5800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: a call from the manager passes the membership gate and stops at the role scope (ConditionViolation)
  for: [what, evidence-2]
- id: other-fails
  call: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000beef"
  says: the same call from another account is refused at once
  for: [notes]
- id: mgr-code
  code: "0x60716991acda9e990bfb3b1224f1f0fb81538267"
  is: contract
  says: the manager is a contract account
  for: [what, evidence-2]
- id: mgr-threshold
  call: "0x60716991acda9e990bfb3b1224f1f0fb81538267"
  fn: getThreshold()(uint256)
  is: 2
  says: the manager is a Safe needing 2 signatures
  for: [what, evidence-2]
- id: mgr-owners
  call: "0x60716991acda9e990bfb3b1224f1f0fb81538267"
  fn: getOwners()(address[])
  is: ["0x1181c4e62797ec51d95cea652eb9b7b788ff8c40", "0x43323a09a1d6b008d4cc3af578376f55619244a3", "0x6578183a203b41c419b93df9121b5e3b26561ac5", "0xa1593879376ecb3dbebc6f2dad5e9e4b69c41d7d", "0x7819c24e976b36a35e550b73786541530d942b19", "0x783836f86b082fdc31610d44e446867e3d681565", "0x85d73c3ba5a50dc308cc9d32d9c6e92a0fa5ae38", "0x0d4c4766327c8e248ef421599b31c8d5ee15c68a"]
  says: the manager Safe has 8 owners
  for: [what, notes]
- id: mgr-key-1181c4e6
  code: "0x1181c4e62797ec51d95cea652eb9b7b788ff8c40"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-43323a09
  code: "0x43323a09a1d6b008d4cc3af578376f55619244a3"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-6578183a
  code: "0x6578183a203b41c419b93df9121b5e3b26561ac5"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-a1593879
  code: "0xa1593879376ecb3dbebc6f2dad5e9e4b69c41d7d"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-7819c24e
  code: "0x7819c24e976b36a35e550b73786541530d942b19"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-783836f8
  code: "0x783836f86b082fdc31610d44e446867e3d681565"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-85d73c3b
  code: "0x85d73c3ba5a50dc308cc9d32d9c6e92a0fa5ae38"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-0d4c4766
  code: "0x0d4c4766327c8e248ef421599b31c8d5ee15c68a"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: threshold
  call: "0x0efccbb9e2c09ea29551879bd9da32362b32fc89"
  fn: getThreshold()(uint256)
  is: 5
  says: the Safe needs 5 owner signatures
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Safe enables a roles module that lets a manager account call it without the owners, within the role's limits. The manager is a Safe whose owners sign with ECDSA. A quantum attacker who forges enough of them acts as the manager; what that can move depends on the role's scope, not read here.

## Evidence

- The Safe enables [roles module](https://etherscan.io/address/0x13c61a25db73e7a94a244bd2205adba8b4a60f4a), owned by the Safe, at block 26,646,000.
- The [manager](https://etherscan.io/address/0x60716991acda9e990bfb3b1224f1f0fb81538267), a 2-of-8 Safe of keys, passes the module's membership check.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, mastercopy 0xf2964ce6) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead passes membership and fails the scope with ConditionViolation; the same call from another account fails at once. The manager is a 2-of-8 Safe of keys with no code. The Safe owns the module, so its owners (5 signatures) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the manager cannot replace the owners or take the whole wallet; it is bounded by the role's scope.

### Checks

- eth_getCode at block 26,646,000: 171 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0x0efccbb9e2c09ea29551879bd9da32362b32fc89: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 0.00 ETH + 7 priced tokens = $2,947,256
- Not read: the role's scope, so no claim is made that the manager can move value out.

### Questions

- What the manager's role allows: which targets and functions, and whether any of them can move value out of the Safe.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
