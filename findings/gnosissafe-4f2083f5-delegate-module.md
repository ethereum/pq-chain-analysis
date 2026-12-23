---
id: gnosissafe-4f2083f5-delegate-module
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
  for: [project, whose]
- id: member-mgr
  storage: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  slot: "0x90a3724056760d7c80739f4e837b09764f1d36aba8166c6eda1032d063d144dd"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the manager Safe is a member of the MANAGER role in the module's storage
  for: [what, evidence-2]
- id: member-submod
  storage: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  slot: "0xde04e4c9a237fffd694820fdae122ac2a7d2bda8fed1a34cb14dc0c01ab6f299"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a second roles module is also a member of the MANAGER role
  for: [what, notes]
- id: submod-code
  code: "0x48dc0d88766a59e119e3f2585bc1dc5436ee6ce0"
  is: contract
  says: the second MANAGER member is a contract, a minimal proxy of the same roles mastercopy
  for: [notes]
- id: submod-owner
  call: "0x48dc0d88766a59e119e3f2585bc1dc5436ee6ce0"
  fn: owner()(address)
  is: "0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978"
  says: the manager Safe owns the second roles module
  for: [notes]
- id: submod-modules
  call: "0x48dc0d88766a59e119e3f2585bc1dc5436ee6ce0"
  data: "0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012c"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  says: no module is enabled on the second roles module, so nothing can act through it at the block
  for: [notes]
- id: target-weeth
  storage: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  slot: "0xf419306062b0318a6d2c1c6e131901fa66df90549a8fdab1f9ddca54e6d31a2e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the weETH entrypoint is a scoped target of the MANAGER role (function clearance)
  for: [what, evidence-2]
- id: header-weeth
  storage: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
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
  logs: "0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59"
  topic: "0x05e4ec9b54e94ad676ef61d57214f6d57d752ed2022dea5e5f956d5df7ccb250"
  from: 25941653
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
  note: "tools/verify_card.py, another model, from --prepare: the scope claims hold: the module's full event history and all 128 entry headers re-read at the block, the weETH entry pinned by three checks, and no AllowTarget in 71 log windows"
  claims: "fd4e54b7b7ba42920d8fa91949e7c53f7349c1da3650106e3893dd220f46cef6"
related:
- gnosissafe-4f2083f5-allowance-delegate
---

## What happens

This Safe lets a manager account act through a roles module without its owners. The manager is a Safe of ECDSA keys; a quantum attacker who forges enough of them acts as the manager within the role's scope, none of whose entries moves the Safe's tokens to a chosen recipient.

## Evidence

- The Safe enables the [roles module](https://etherscan.io/address/0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59), owned by the Safe, at block 26,646,000; the [manager](https://etherscan.io/address/0xb423e0f6e7430fa29500c5cc9bd83d28c8bd8978), a 2-of-6 Safe of keys, and a dormant second roles module are its MANAGER members.
- The role's [weETH entry](https://etherscan.io/address/0xcfc6d9bd7411962bfe7145451a7ef71a24b6a7a2) is wildcarded, may carry ETH, and takes the recipient as a parameter; no target was ever allowed wholesale.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, minimal proxy of mastercopy 0xf2964ce6) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead passes membership and fails the scope with ConditionViolation; from another account it fails at once (NotAuthorized). The manager is a 2-of-6 Safe of keys with no code. The Safe owns the module, so its owners (1 signature) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47).

The MANAGER scope, from the event history since deployment (25,941,653) and storage at the block: 151 scoped targets; 128 live wildcarded entries with no parameter conditions (staking and liquidity operations; 15 may send ETH, including weETH's depositETHForWeETH(address), whose parameter credits a chosen address with the ETH sent; one delegatecall). No entry calls a token transfer, transferFrom or approve, so a forged manager key can strand or convert the Safe's tokens inside the scoped protocols but cannot send them to a chosen address. The second MANAGER member (0x48dc0d88…) is a roles module owned by the manager Safe with no modules enabled, so nothing acts through it today; its owner could enable one.

The Safe also enables the allowance module with one delegate, a 2-of-4 Safe, that may send 30 ETH every 25 days (20.15 spent in the current period at the block) — a second path the owners should include when they migrate.

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; Sourcify/Blockscout/Routescan: the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 0.00 ETH + 8 priced tokens = $7,916,376
- the module is a minimal proxy of 0xf2964ce6161ce0e75964fe7927ce114cb0b283d5
- event history from deployment to the block in 10,000-block windows: 151 ScopeTarget, 128 AllowFunction, no ScopeFunction, no AllowTarget, no SetAllowance; two AssignRoles at deployment; the module was set up for 0xc01318bab7ee1f5ba734172bf7718b5dc6ec90e1 and moved to this Safe by AvatarSet, TargetSet and OwnershipTransferred in the same block; all 128 (target, selector) headers re-read from storage, options matching the events
- the second MANAGER member's owner, code and module list read at the block
- the allowance module's delegate list, its allowance, and the delegate's threshold and owners read at the block

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): the scope read from the module's history and storage at the block; the second MANAGER member and the allowance module on the same Safe added.
