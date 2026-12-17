---
id: gnosissafe-0efccbb9-delegate-module
format: 2
title: "Safe lets an outside manager's keys act via a roles module without its owners"
status: confirmed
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
  whose: operator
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
- id: member-mgr
  storage: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  slot: "0x819ce263ab772e891661961a1084541e4f64379f28e80c8f9605895ba1328d13"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the manager Safe is a member of the MANAGER role in the module's storage
  for: [what, evidence-2]
- id: member-submod
  storage: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  slot: "0x8cfb6e70370521d970da483ef64adee548095d2d277634de79588e852cabacc1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a second roles module is also a member of the MANAGER role
  for: [what, notes]
- id: submod-code
  code: "0xae7ee392fd7c8ae7391b4fc10fc4b942a994545c"
  is: contract
  says: the second MANAGER member is a contract, a minimal proxy of the same roles mastercopy
  for: [notes]
- id: submod-owner
  call: "0xae7ee392fd7c8ae7391b4fc10fc4b942a994545c"
  fn: owner()(address)
  is: "0x60716991acda9e990bfb3b1224f1f0fb81538267"
  says: the manager Safe owns the second roles module
  for: [notes]
- id: submod-modules
  call: "0xae7ee392fd7c8ae7391b4fc10fc4b942a994545c"
  data: "0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012c"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  says: no module is enabled on the second roles module, so nothing can act through it at the block
  for: [notes]
- id: usdc-transfer-header
  storage: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  slot: "0x324eadae5c4e15ea1f02b059a78e5738cf87252ef59c18abb201504025d6a72c"
  is: "0x000300000000000000000000b5b5424d0badbb2bddbd2080f9978326802da267"
  says: the role's USDC.transfer entry carries 3 condition nodes held at the pointer
  for: [what, evidence-2]
- id: usdc-transfer-blob
  bytecode: "0xb5b5424d0badbb2bddbd2080f9978326802da267"
  has: "0x555344435f4b504b2d46454553"
  says: the conditions reference the USDC fee allowance and pin the transfer recipient (EqualTo) and cap the amount (WithinAllowance)
  for: [what, justification, whose]
- id: target-weeth
  storage: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  slot: "0xf419306062b0318a6d2c1c6e131901fa66df90549a8fdab1f9ddca54e6d31a2e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the weETH entrypoint is a scoped target of the MANAGER role (function clearance)
  for: [what, evidence-2]
- id: header-weeth
  storage: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  slot: "0x0749168b0829e6363c7fbd3d8ac1e8713be22e2267c35114842c7c982618f312"
  is: "0x0000000101000000000000000000000000000000000000000000000000000000"
  says: its depositETHForWeETH(address) entry is wildcarded and may carry ETH (options Send)
  for: [what, evidence-2]
- id: sel-weeth
  selector: "0xe774e19f087523ea316fccb4b156169153f18b9d"
  fn: depositETHForWeETH(address)
  says: the allowed function names its recipient in a parameter (read on the implementation behind the proxy)
  for: [what, evidence-2]
- id: no-allow-target
  logs: "0x13c61a25db73e7a94a244bd2205adba8b4a60f4a"
  topic: "0x05e4ec9b54e94ad676ef61d57214f6d57d752ed2022dea5e5f956d5df7ccb250"
  from: 19790827
  count: 0
  says: no target was ever allowed wholesale (no AllowTarget event); only scoped functions are callable
  for: [what, justification]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the scope claims hold: the event history, the 47 live wildcarded entries, the pinned and allowance-capped USDC transfer decoded from its blob, and the dormant second member, all re-read at the block"
  claims: "59af3eef3aa2c13ad329d6d74802af1e01694fbb1f4cfd281ce6fcab6bff767b"
related: []
---

## What happens

This Safe lets a manager account act through a roles module without its owners. The manager is a Safe of ECDSA keys; a quantum attacker who forges enough of them acts as the manager within the role's scope, which pins its token transfers to fixed payees and caps them by allowance.

## Evidence

- The Safe enables the [roles module](https://etherscan.io/address/0x13c61a25db73e7a94a244bd2205adba8b4a60f4a), owned by the Safe, at block 26,646,000; the [manager](https://etherscan.io/address/0x60716991acda9e990bfb3b1224f1f0fb81538267), a 2-of-8 Safe of keys, and a dormant second roles module are its MANAGER members.
- The role's [weETH entry](https://etherscan.io/address/0xcfc6d9bd7411962bfe7145451a7ef71a24b6a7a2) is wildcarded, may carry ETH, and takes the recipient as a parameter; the USDC transfer is pinned and allowance-capped.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, minimal proxy of mastercopy 0x9646fdad) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead passes membership and fails the scope with ConditionViolation; from another account it fails at once (NotAuthorized). The manager is a 2-of-8 Safe of keys with no code. The Safe owns the module, so its owners (5 signatures) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47).

The MANAGER scope, from the event history since deployment (19,790,827) and storage at the block: 150 scoped targets; 47 live wildcarded entries (staking and liquidity operations; 8 may send ETH, including weETH's depositETHForWeETH(address), whose parameter credits a chosen address with the ETH sent; one delegatecall); plus a conditioned USDC transfer with the recipient pinned (EqualTo) and the amount WithinAllowance of the USDC_KPK-FEES allowance (100,000 USDC per 90 days, 26,900 left at the block), and approve entries with the spender pinned to lists. No entry calls an unpinned token transfer. The Safe holds no ETH, so the chosen-recipient entry moves nothing today; a forged manager key can strand or convert the Safe's tokens inside the scoped protocols and push allowance-capped USDC to the pinned payee, but cannot send the Safe's tokens to a chosen address.

The second MANAGER member (0xae7ee392…) is another roles module owned by the manager Safe with no modules enabled, so nothing acts through it today; its owner could enable one.

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; Sourcify/Blockscout/Routescan: the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 0.00 ETH + 7 priced tokens = $2,947,256
- the module is a minimal proxy of 0x9646fdad06d3e24444381f44362a3b0eb343d337
- event history from deployment to the block in 10,000-block windows: 150 ScopeTarget, 51 AllowFunction, 275 ScopeFunction, 28 RevokeFunction, 10 RevokeTarget, no AllowTarget, 1 SetAllowance, 2 AssignRoles; the 47 live wildcarded entries re-read from storage, options matching the events; the conditioned USDC.transfer entry decoded from its condition blob; the allowance balance read with the module's getter; the second module's owner and module list read at the block

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): the scope read from the module's history and storage at the block; the dormant second MANAGER member added.
