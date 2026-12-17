---
id: gnosissafe-58e6c7ab-delegate-module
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
  address: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  name: "GnosisSafe"
  project: kpk
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2609386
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
  call: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  fn: isModuleEnabled(address)(bool)
  args: ["0xb89e3f01ead1906806597488ee5e089a0037f50c"]
  is: true
  says: the Safe has this roles module enabled
  for: [what, evidence-1]
- id: mod-owner
  call: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  fn: owner()(address)
  is: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  says: the roles module is owned by the Safe itself
  for: [justification, evidence-1]
- id: mod-avatar
  call: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  fn: avatar()(address)
  is: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  says: the roles module acts on this Safe
  for: [what]
- id: member-module
  call: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  fn: isModuleEnabled(address)(bool)
  args: ["0xe697903dc6ca014d3e17ba61f4daf657afd51561"]
  is: true
  says: the manager account may call through the roles module
  for: [what, evidence-2]
- id: member-passes
  call: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe697903dc6ca014d3e17ba61f4daf657afd51561"
  reverts_with: "0xd0a9bf5800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: a call from the manager passes the membership gate and stops at the role scope (ConditionViolation)
  for: [what, evidence-2]
- id: other-fails
  call: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  data: "0xc6fe8747000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000004d414e414745520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000beef"
  says: the same call from another account is refused at once
  for: [notes]
- id: mgr-code
  code: "0xe697903dc6ca014d3e17ba61f4daf657afd51561"
  is: contract
  says: the manager is a contract account
  for: [what, evidence-2]
- id: mgr-threshold
  call: "0xe697903dc6ca014d3e17ba61f4daf657afd51561"
  fn: getThreshold()(uint256)
  is: 2
  says: the manager is a Safe needing 2 signatures
  for: [what, evidence-2]
- id: mgr-owners
  call: "0xe697903dc6ca014d3e17ba61f4daf657afd51561"
  fn: getOwners()(address[])
  is: ["0x296c88b2148943a60a0e2101badca75ae6e3a1f7", "0xdbf1fc5736dbfbd30c72f0ceb31cb040146d5a7c", "0xcbc2a6b29a20ce5ac2629b21f6805ffab67ff5c3", "0x6b186451c1eb2d4797150313683dfb1afa15b5ba", "0x5c0c70b3c15fd6ab2fec2c1ee3dfb5ffe765ae43", "0x10b98d1c635721bb204f1f890f8c979eb7c6c5b3", "0x0ee54951f58819092730decfb3f8b0be1f909759"]
  says: the manager Safe has 7 owners
  for: [what, notes]
- id: mgr-key-296c88b2
  code: "0x296c88b2148943a60a0e2101badca75ae6e3a1f7"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-dbf1fc57
  code: "0xdbf1fc5736dbfbd30c72f0ceb31cb040146d5a7c"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-cbc2a6b2
  code: "0xcbc2a6b29a20ce5ac2629b21f6805ffab67ff5c3"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-6b186451
  code: "0x6b186451c1eb2d4797150313683dfb1afa15b5ba"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-5c0c70b3
  code: "0x5c0c70b3c15fd6ab2fec2c1ee3dfb5ffe765ae43"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-10b98d1c
  code: "0x10b98d1c635721bb204f1f890f8c979eb7c6c5b3"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: mgr-key-0ee54951
  code: "0x0ee54951f58819092730decfb3f8b0be1f909759"
  is: empty
  says: the manager Safe's owner is a key with no code
  for: [what, notes]
- id: threshold
  call: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for: [notes]
- id: reverse-name
  call: "0x231b0ee14048e9dccd1d247744d114a4eb5e8e63"
  fn: name(bytes32)(string)
  args: ["0xb2828ff045efc36a30337cfa6a820fd61f7e34c6075b992c06df701a2da83c3b"]
  is: "treasury.kpk.eth"
  says: the Safe's own reverse record names it treasury.kpk.eth
  for: [project]
- id: second-module
  call: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  fn: isModuleEnabled(address)(bool)
  args: ["0x8c33ee6e439c874713a9912f3d3debff1efb90da"]
  is: true
  says: the Safe enables a second module, whose members were not read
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

- The Safe enables [roles module](https://etherscan.io/address/0xb89e3f01ead1906806597488ee5e089a0037f50c), owned by the Safe, at block 26,646,000.
- The [manager](https://etherscan.io/address/0xe697903dc6ca014d3e17ba61f4daf657afd51561), a 2-of-7 Safe of keys, passes the module's membership check.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, mastercopy 0xf2964ce6) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead passes membership and fails the scope with ConditionViolation; the same call from another account fails at once. The manager is a 2-of-7 Safe of keys with no code. The Safe owns the module, so its owners (3 signatures) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the manager cannot replace the owners or take the whole wallet; it is bounded by the role's scope.

### Checks

- eth_getCode at block 26,646,000: 171 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 25.35 ETH + 11 priced tokens = $2,609,386
- A second module, 0x8c33ee6e, is also enabled; its roles and members were not read.
- Not read: the role's scope, so no claim is made that the manager can move value out.

### Questions

- What the manager's role allows: which targets and functions, and whether any of them can move value out of the Safe.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
