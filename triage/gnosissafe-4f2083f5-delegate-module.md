---
id: gnosissafe-4f2083f5-delegate-module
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
  address: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  name: "GnosisSafe"
  project: ens
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f2083f5fbede34c2714affb3105539775f7fe64#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 7916376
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
  call: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  fn: isModuleEnabled(address)(bool)
  args: ["0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"]
  is: true
  says: the Safe has this roles module enabled
  for: [what, evidence-1]
- id: mod-owner
  call: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  fn: owner()(address)
  is: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  says: the roles module is owned by the Safe itself
  for: [justification, evidence-1]
- id: mod-avatar
  call: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  fn: avatar()(address)
  is: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  says: the roles module acts on this Safe
  for: [what]
- id: member-module
  call: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  fn: isModuleEnabled(address)(bool)
  args: ["0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"]
  is: true
  says: the manager account may call through the roles module
  for: [what, evidence-2]
- id: member-passes
  call: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"
  reverts_with: "0xd0a9bf5800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: a call from the manager passes the membership gate and stops at the role scope (ConditionViolation)
  for: [what, evidence-2]
- id: other-fails
  call: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000beef"
  says: the same call from another account is refused at once
  for: [notes]
- id: mgr-code
  code: "0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"
  is: contract
  says: the manager is a contract account
  for: [what, evidence-2]
- id: mgr-threshold
  call: "0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"
  fn: getThreshold()(uint256)
  is: 2
  says: the manager is a Safe needing 2 signatures
  for: [what, evidence-2]
- id: mgr-owners
  call: "0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"
  fn: getOwners()(address[])
  is: ["0xcb77ca5e517338cdd59a1eebb22e0401b8e06992", "0x6f483546e44097bdd3308f5740aeda192029fb2e", "0x3ac9a6f7b4000a4f721c4f684540e170d7a1046f", "0x4311107dbef39592386ccbc397ff370b68aa3418", "0xc742a3cf80e2dbb05039081c00026aafc01f0edd", "0xec8fdf488806dfa8f88cb52e0e5833700f25a245"]
  says: the manager Safe has 6 owners
  for: [what, notes]
- id: mgr-key-cb77ca5e
  code: "0xcb77ca5e517338cdd59a1eebb22e0401b8e06992"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-6f483546
  code: "0x6f483546e44097bdd3308f5740aeda192029fb2e"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-3ac9a6f7
  code: "0x3ac9a6f7b4000a4f721c4f684540e170d7a1046f"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-4311107d
  code: "0x4311107dbef39592386ccbc397ff370b68aa3418"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-c742a3cf
  code: "0xc742a3cf80e2dbb05039081c00026aafc01f0edd"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-ec8fdf48
  code: "0xec8fdf488806dfa8f88cb52e0e5833700f25a245"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: threshold
  call: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe needs 1 owner signatures
  for: [notes]
- id: reverse-name
  call: "0xf29100983e058b709f3d539b0c765937b804ac15"
  fn: name(bytes32)(string)
  args: ["0x9e019be953f4d1529ae3db5ee3ed3eb02907ceae1cedc221f1060f17d2866b4d"]
  is: "endowment.ensdao.eth"
  says: the Safe's own reverse record names it endowment.ensdao.eth
  for: [project]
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

- The Safe enables [roles module](https://etherscan.io/address/0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59), owned by the Safe, at block 26,646,000.
- The [manager](https://etherscan.io/address/0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978), a 2-of-6 Safe of keys, passes the module's membership check.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, mastercopy 0xf2964ce6) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead passes membership and fails the scope with ConditionViolation; the same call from another account fails at once. The manager is a 2-of-6 Safe of keys with no code. The Safe owns the module, so its owners (1 signatures) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the manager cannot replace the owners or take the whole wallet; it is bounded by the role's scope.

### Checks

- eth_getCode at block 26,646,000: 171 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0x4f2083f5fbede34c2714affb3105539775f7fe64: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 0.00 ETH + 8 priced tokens = $7,916,376
- Not read: the role's scope, so no claim is made that the manager can move value out.

### Questions

- What the manager's role allows: which targets and functions, and whether any of them can move value out of the Safe.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
