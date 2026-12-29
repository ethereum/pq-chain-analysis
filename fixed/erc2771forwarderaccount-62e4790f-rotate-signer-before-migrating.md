---
id: erc2771forwarderaccount-62e4790f-rotate-signer-before-migrating
format: 2
title: Ensuro forwarder refuses executors whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant; breaks only if an executor moves to real code, and the managing Safe can register a new
  executor first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  name: ERC2771ForwarderAccount
  project: ensuro
  code: verified
  code_url: https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code
  proxy_of: '0x101deab893c3eef3e705e771edc2a0245addec73'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If this forwarder is used again, have the Safe add a new executor before an executor's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  line: 84
  has: return ECDSA.recover(hash, userop.signature);
  says: the signer of the user operation is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  line: 113
  has: return signer == expectedSigner && $.targets[signer] == ERC2771Context(target);
  says: the recovered signer must be the named executor and have the called target registered
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  lines:
  - 143
  - 146
  has: return SIG_VALIDATION_FAILED;
  says: validation fails when the recovered signer is not authorized
  for:
  - evidence-1
- id: forward
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  line: 166
  has: Address.functionCallWithValue(call.target, abi.encodePacked(call.data, expectedSigner), call.value);
  says: the call goes to the target with the executor appended as its ERC-2771 sender
  for:
  - what
- id: add
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  lines:
  - 121
  - 135
  has: function addExecutor(address executor, ERC2771Context target) external {
  says: addExecutor and removeExecutor set or clear an executor's target
  for:
  - action
  - evidence-2
  - justification
- id: gate
  source: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  file: contracts/AccessManagedProxyBase.sol
  line: 65
  has: (immediate, ) = ACCESS_MANAGER().canCall(msg.sender, address(this), selector);
  says: the proxy asks its access manager before running any function not on its pass-through list
  for:
  - action
  - evidence-2
  - justification
- id: am
  call: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  fn: ACCESS_MANAGER()(address)
  is: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  says: the proxy's access manager is set
  for:
  - evidence-2
- id: role
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  - '0x6267e759'
  is: '10132117073579952576'
  says: addExecutor on this proxy needs a restricted role, not the public one
  for:
  - action
  - evidence-2
  - justification
- id: unauth
  call: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  fn: addExecutor(address,address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x068ca9d8000000000000000000000000000000000000000000000000000000000000dead'
  says: an address without the role cannot add an executor
  for:
  - evidence-2
- id: team
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  line: 26
  has: '@author Ensuro'
  says: the verified source names Ensuro as its author
  for:
  - project
  - what
- id: holder
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '10132117073579952576'
  - '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  is:
  - true
  - 64800
  says: the Safe holds the role that gates addExecutor, with an 18-hour execution delay
  for:
  - action
  - evidence-2
  - justification
- id: former
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '10132117073579952576'
  - '0x3385a4dcfec931dcfd185616b1323abf7120674b'
  is:
  - false
  - 0
  says: the other account granted that role no longer holds it
  for:
  - notes
- id: safe
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: VERSION()(string)
  is: 1.4.1
  says: the role holder is a Safe 1.4.1
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owner signatures
  for:
  - action
- id: safe-live
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: nonce()(uint256)
  is: '45'
  says: the Safe has executed 45 transactions
  for:
  - action
- id: reg1
  storage: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  slot: '0x463c3eb637a0e174a689939257f2300db6c2aa281e2ef1f37f75065390acf54a'
  is: '0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6'
  says: executor 0x4f7f106b88688b0808ed3cc15aa88e3966856f44 is registered with the lending target
  for:
  - what
- id: eoa1
  code: '0x4f7f106b88688b0808ed3cc15aa88e3966856f44'
  is: empty
  says: executor 0x4f7f106b88688b0808ed3cc15aa88e3966856f44 has no code
  for:
  - notes
- id: reg2
  storage: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  slot: '0x64f8c68f3ed3cef5b27e41a0c565ee03635bef8d0925892b86b613a37eb16b22'
  is: '0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6'
  says: executor 0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f is registered with the lending target
  for:
  - notes
- id: eoa2
  code: '0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f'
  is: empty
  says: executor 0x5cfe7c8da0ed3842eeea0db8ae4410cb6d17281f has no code
  for:
  - notes
- id: reg3
  storage: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  slot: '0xf5bfbe2d1fb6137a4d3ad74555ec99b6099911d8aea03c63f26c6ab3abcdf1cc'
  is: '0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6'
  says: executor 0xaddb2bd553dfe42903066ed770bfa366ef03af5e is registered with the lending target
  for:
  - notes
- id: eoa3
  code: '0xaddb2bd553dfe42903066ed770bfa366ef03af5e'
  is: empty
  says: executor 0xaddb2bd553dfe42903066ed770bfa366ef03af5e has no code
  for:
  - notes
- id: reg4
  storage: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  slot: '0x6901342981acc6a0c5a0e48dc521efab26424c7da24ddcb0f4bfb09fd80f0a88'
  is: '0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6'
  says: executor 0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5 is registered with the lending target
  for:
  - notes
- id: eoa4
  code: '0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5'
  is: empty
  says: executor 0x8d1ad53a4c554eea3dcb1f7e9b3c85ab41cbaca5 has no code
  for:
  - notes
- id: reg5
  storage: '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  slot: '0x86c7aa54558118e024021fb495a62c2520dc9cef0a5ef61fcbf3feb167d266ff'
  is: '0x0000000000000000000000005fe11f30647899dca35f9f2f62b8c51856ae33e6'
  says: executor 0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53 is registered with the lending target
  for:
  - what
- id: eoa5
  code: '0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53'
  is: empty
  says: executor 0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53 has no code
  for:
  - notes
- id: tf-old
  call: '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  is: true
  at: 24821351
  says: the lending target trusted this account as its forwarder when the executors were added
  for:
  - what
- id: tf
  call: '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  fn: trustedForwarder()(address)
  is: '0x7529abff0f8665a4e7fcd532d0f528090435d10e'
  says: at the block the lending target trusts another forwarder
  for:
  - evidence-3
  - justification
  - what
- id: fwd-role
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9'
  - '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  - '0x33bded3c'
  is:
  - false
  - 0
  says: this account may not call the target's forwardNewPolicy at the block
  for:
  - evidence-3
  - justification
  - what
- id: direct1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x4f7f106b88688b0808ed3cc15aa88e3966856f44'
  - '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  - '0x33bded3c'
  is:
  - false
  - 0
  says: an executor may not call forwardNewPolicy on the target directly
  for:
  - notes
- id: direct5
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x3ca2c6c83d0e0146bc8a879112b87e5ac479dd53'
  - '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  - '0x33bded3c'
  is:
  - false
  - 0
  says: an executor may not call forwardNewPolicy on the target directly
  for:
  - notes
- id: safe-admin
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '0'
  - '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  is:
  - true
  - 345600
  says: the Safe holds the access manager's admin role, which grants roles, with a 4-day delay
  for:
  - action
- id: safe-upg
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '1024083993081396914'
  - '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  is:
  - true
  - 345600
  says: the Safe holds the role that upgrades this account and the target
  for:
  - action
- id: tgt-upg
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x5fe11f30647899dca35f9f2f62b8c51856ae33e6'
  - '0x4f1ef286'
  is: '1024083993081396914'
  says: upgrading the target needs that role
  for:
  - action
- id: remove
  source: '0x101deab893c3eef3e705e771edc2a0245addec73'
  file: contracts/ERC2771ForwarderAccount.sol
  line: 131
  has: function removeExecutor(address executor) external {
  says: removeExecutor clears an executor's target; it has no check of its own and recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-62e4790f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL and dormant: the target now trusts another forwarder, and the role-holding
    Safe can restore this one and replace an executor; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only signer check (ERC2771ForwarderAccount.sol:84,113), Safe-gated addExecutor, and target trusting another forwarder all hold on node; Safe has 4 owners, threshold 3"
  claims: "12eb9d01e80391eb2df2327801872fa0a4e30e0aaa92e5e744aab8042e5fb5a2"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the Safe 0xb809...7aa1, a live 3-of-n Safe (safe-owners, safe-live) holding the access-manager role for addExecutor (role, holder, unauth), calls addExecutor after its 18-hour delay, behind the proxy's caller check through its access manager (gate), to register a replacement executor and to set the old one's target to zero, without any signature being recovered (add, remove)."
related: []
---

## What happens

This Ensuro account forwards a call to an executor's registered lending target in that executor's name, when the executor signs with ECDSA. An executor whose account moves to real code is refused; an EIP-7702 delegation keeps working. It is dormant: the target now trusts another forwarder.

## Evidence

- [_isAuthorized](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) accepts a user operation only if the ECDSA signer is the named executor with that target registered.
- [addExecutor](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) sets an executor's target; on this proxy only a 3-of-4 Safe holds the role to run it, with an 18-hour delay.
- The [lending target](https://etherscan.io/address/0x5fe11f30647899dca35f9f2f62b8c51856ae33e6#readProxyContract) trusts another forwarder at the block; this account may not call its forward functions.

## Reviewer notes

### Mechanism

AccessManagedProxy running ERC2771ForwarderAccount, an ERC-4337 account (EntryPoint v0.7). _validateSignature (lines 138-148) decodes the named executor and target, _getSigner (82-85) recovers the eth-signed userOpHash signer with ECDSA, and _isAuthorized (111-114) requires signer == executor and targets[signer] == target. executeUserOp and erc2771Forward call the target with the executor appended as ERC-2771 sender (166, 182). addExecutor/removeExecutor (121-135) have no check of their own; the proxy's _delegate (AccessManagedProxyBase line 65) asks access manager 0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4 canCall for non-pass-through selectors. Both map to role 10132117073579952576; a call from 0x...dead reverts AccessManagedUnauthorized. hasRole gives (true, 64800) for Safe 1.4.1 0xb809c75914c62da604b1f6f1c4300bac91797aa1 (threshold 3, nonce 45) and (false, 0) for 0x3385a4dcfec931dcfd185616b1323abf7120674b, the other RoleGranted account, an 18-hour delay. Under EIP-8151 an executor whose account takes real code recovers to nothing, so its operations fail validation until another address is registered. Five executors (EOAs) map to target 0x5fe11f30647899dca35f9f2f62b8c51856ae33e6. At block 24,821,351 the target trusted this account; at the block it trusts 0x7529abff0f8665a4e7fcd532d0f528090435d10e and canCall(this, target, forwardNewPolicy) is false: dormant. getNonce() (key 0) is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for executors with code: _getSigner only calls ECDSA.recover and _isAuthorized compares addresses (lines 82-85, 111-114).
- Ruled out: a fixed gas amount: recovery goes through the ECDSA library's ecrecover, with no gas constant in this contract's source.
- Ruled out: an unset proxy: the access manager is set and the role for addExecutor is not the public role.
- Ruled out: the implementation used alone: it holds no ETH and no EntryPoint deposit at the block; this card is about the proxy.
- Ruled out: the EntryPoint's own re-check of pending operations is a separate issue of the EntryPoint, not of this account.
- Ruled out: a direct path for executors: the access manager refuses forwardNewPolicy on the target for executors 0x4f7f106b and 0x3ca2c6c8 at the block, so this is a trusted key, not a signed shortcut.
- Ruled out: closed for good: the Safe holds the admin role and the target's upgrade role (4-day delay), so it could make the target trust this account again and grant it the forward role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addExecutor replaces the key by a direct caller-checked call.
- 2026-12-28: re-read for issue #6132: addExecutor is access-manager-gated to a role a live 3-of-6 Safe holds, already confirmed by an explicit unauthorized-caller test on the card. Holds.
