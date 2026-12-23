---
id: gnosissafe-58e6c7ab-delegate-module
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
  for: [project, whose]
- id: second-module
  call: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  fn: isModuleEnabled(address)(bool)
  args: ["0x8c33ee6e439c874713a9912f3d3debff1efb90da"]
  is: true
  says: the Safe enables a second module, an older Zodiac roles modifier
  for: [notes]
- id: member-mgr
  storage: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  slot: "0x030aa2cafc15515dfaeaf9b282787e377d7d50fe113121954f8294f6be23fcf1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the manager Safe is a member of the MANAGER role in the module's storage
  for: [what, evidence-2]
- id: member-submod
  storage: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  slot: "0xdf5c15c7ef2c502c7e0ca70d238d18822cc2bf83090747d48148d35bea50da7e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a second roles module is also a member of the MANAGER role
  for: [what, notes]
- id: submod-code
  code: "0xec058c0256243069fbe927b1881667561299cb01"
  is: contract
  says: the second MANAGER member is a contract, a minimal proxy of the same roles mastercopy
  for: [notes]
- id: submod-owner
  call: "0xec058c0256243069fbe927b1881667561299cb01"
  fn: owner()(address)
  is: "0xe697903dc6ca014d3e17ba61f4daf657afd51561"
  says: the manager Safe owns the second roles module
  for: [notes]
- id: submod-dis-eoa
  storage: "0xec058c0256243069fbe927b1881667561299cb01"
  slot: "0xbd55096eeee57cea88354f11fb8596512ed978a36e3dd13500e21196823e12ee"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a plain key is a member of the second module's DISASSEMBLER role
  for: [what, notes]
- id: submod-harv-eoa
  storage: "0xec058c0256243069fbe927b1881667561299cb01"
  slot: "0x87a3831f7f1d4df8f882a1bdf9eef71258bd2e4591caca9ba4fa811fcc044b8b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a plain key is a member of the second module's HARVESTER role
  for: [what, notes]
- id: submod-harv-twin
  storage: "0xec058c0256243069fbe927b1881667561299cb01"
  slot: "0x66173e5b3f0419fa9a4b4c93236cee756b6674a463772bcd12a4b5ee9a140ecc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a 1-of-7 Safe with the manager Safe's owner set is a member of the HARVESTER role
  for: [what, notes]
- id: twin-threshold
  call: "0xe8769a076552d109b265a5748bcc8c2c4928efdb"
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe in the HARVESTER role needs one owner signature
  for: [what, notes]
- id: twin-owners
  call: "0xe8769a076552d109b265a5748bcc8c2c4928efdb"
  fn: getOwners()(address[])
  is: ["0x0ee54951f58819092730decfb3f8b0be1f909759", "0x10b98d1c635721bb204f1f890f8c979eb7c6c5b3", "0x296c88b2148943a60a0e2101badca75ae6e3a1f7", "0xcbc2a6b29a20ce5ac2629b21f6805ffab67ff5c3", "0xdbf1fc5736dbfbd30c72f0ceb31cb040146d5a7c", "0x5c0c70b3c15fd6ab2fec2c1ee3dfb5ffe765ae43", "0x6b186451c1eb2d4797150313683dfb1afa15b5ba"]
  says: the HARVESTER Safe's owners are the same seven keys as the manager Safe's
  for: [what, notes]
- id: usdc-transfer-header
  storage: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  slot: "0x324eadae5c4e15ea1f02b059a78e5738cf87252ef59c18abb201504025d6a72c"
  is: "0x000d000000000000000000009d35b23ec0c4d781d6efa288bd2384b7cd945b16"
  says: the role's USDC.transfer entry carries 13 condition nodes held at the pointer
  for: [what, evidence-2]
- id: usdc-transfer-blob
  bytecode: "0x9d35b23ec0c4d781d6efa288bd2384b7cd945b16"
  has: "0x555344435f4b504b2d5041594d454e54532d455448"
  says: the conditions reference the USDC allowance and pin the transfer recipient (EqualTo) and cap the amount (WithinAllowance)
  for: [what, justification]
- id: target-weeth
  storage: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  slot: "0xf419306062b0318a6d2c1c6e131901fa66df90549a8fdab1f9ddca54e6d31a2e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the weETH entrypoint is a scoped target of the MANAGER role (function clearance)
  for: [what, evidence-2]
- id: header-weeth
  storage: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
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
  logs: "0xb89e3f01ead1906806597488ee5e089a0037f50c"
  topic: "0x05e4ec9b54e94ad676ef61d57214f6d57d752ed2022dea5e5f956d5df7ccb250"
  from: 19790654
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
  note: "tools/verify_card.py, another model, from --prepare: the scope claims hold: the event history, the 60 live wildcarded entries, the pinned and allowance-capped USDC/USDT/DAI/GHO transfers decoded from their blobs, and the bot-role entries revoked, all re-read at the block"
  claims: "66d82cdf9ad87acd31a4ccbc6cb7fe5312862d832b2e1ee5bac2f145f293b49a"
related:
- gnosissafe-58e6c7ab-roles-v1-member
---

## What happens

This Safe lets a manager account act through a roles module without its owners. The manager is a Safe of ECDSA keys; a quantum attacker who forges enough of them acts as the manager within the role's scope, which pins its token transfers to fixed payees and caps them by allowance.

## Evidence

- The Safe enables the [roles module](https://etherscan.io/address/0xb89e3f01ead1906806597488ee5e089a0037f50c), owned by the Safe, at block 26,646,000; the [manager](https://etherscan.io/address/0xe697903dc6ca014d3e17ba61f4daf657afd51561), a 2-of-7 Safe of keys, and a second roles module are its MANAGER members.
- The role's [weETH entry](https://etherscan.io/address/0xcfc6d9bd7411962bfe7145451a7ef71a24b6a7a2) is wildcarded, may carry ETH, and takes the recipient as a parameter; token transfers are pinned and allowance-capped.

## Reviewer notes

### Mechanism

The roles module (Zodiac Roles v2, minimal proxy of mastercopy 0x9646fdad) runs a call for a role member that sends it or signs it with ECDSA (SignatureChecker line 64), after the membership gate (PermissionChecker line 35) and the role's scope. A test call from the manager to 0x…dead fails the scope with ConditionViolation; from another account it fails at once (NotAuthorized). The manager is a 2-of-7 Safe of keys with no code. The Safe owns the module, so its owners (3 signatures) can revoke the role (assignRoles is onlyOwner, Roles line 73) or disable the module (Safe ModuleManager line 47).

The MANAGER scope, from the event history since deployment and storage at the block: 209 scoped targets; 60 live wildcarded entries (8 may send ETH, including weETH's depositETHForWeETH(address), whose parameter credits a chosen address with the ETH sent; one delegatecall); plus conditioned entries — USDC, USDT, DAI and GHO transfer with the recipient pinned (EqualTo) and the amount WithinAllowance of the matching allowance, approve with the spender pinned to lists, Aave withdrawals paying out to the Safe itself (EqualToAvatar). Nine monthly allowances bound the pinned payments. No entry calls an unpinned token transfer, so a forged manager key takes the Safe's 25.35 ETH through the weETH entry, but cannot send the Safe's tokens elsewhere.

The second MANAGER member (0xec058c02…) is another roles module owned by the manager Safe; its DISASSEMBLER and HARVESTER roles are held by two plain keys and a 1-of-7 Safe with the manager Safe's seven owners. Their withdrawal and approve entries are revoked; the remaining calls are claims and staking ops, re-checked against the MANAGER scope. The Safe's third module (the older roles modifier) has one plain-key role member, scoped to spender-list approves and pinned entries with no token transfers.

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 25.35 ETH + 11 priced tokens = $2,609,386
- the module is a minimal proxy of 0x9646fdad06d3e24444381f44362a3b0eb343d337
- event history from deployment to the block: 209 ScopeTarget, 99 AllowFunction, 304 ScopeFunction, 33 RevokeFunction, 14 RevokeTarget, no AllowTarget, 9 SetAllowance, 3 AssignRoles; the 60 live wildcarded entries re-read from storage
- the conditioned entries decoded from their condition blobs; the allowance balances read with the module's getter; the second and third modules' roles read at the block

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): the scope read from the module's history and storage at the block; the second module's bot roles and the v1 module added.
