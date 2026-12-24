---
id: contract-10a1caa8-signed-shortcut-lost
format: 2
title: Wallet owner whose account takes real code loses signed user operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  code: bytecode
  code_url: https://etherscan.io/address/0x10a1caa8cb12992920e3b7416f81d3263ffbca00#code
  proxy_of: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac65b30d780c0ee4eada66993565d98a98a89c0c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, make sure that code can call this wallet, or move ownership
  with transferOwner.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fb375e254b525633c485f7e8e89c0cb7175de22c'
  says: the proxy runs the account implementation 0xfb375e25
  for:
  - evidence-1
  - what
- id: ethsign
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the user operation hash is wrapped with the Ethereum signed-message prefix before recovery
  for:
  - what
- id: ecrec
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 5b6000546001600160a01b039081169116146110fb5760019150506104cb56
  says: validateUserOp compares the recovered address with slot 0 (owner) and returns 1 (failed) when they differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: gate
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 336001600160a01b037f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161480610d5357506000546001600160a01b031633145b
  says: a caller is accepted when it is the EntryPoint or the owner in slot 0
  for:
  - evidence-2
  - what
- id: owner
  call: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  fn: owner()(address)
  is: '0xac65b30d780c0ee4eada66993565d98a98a89c0c'
  says: the wallet's owner key at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0xac65b30d780c0ee4eada66993565d98a98a89c0c'
  is: empty
  says: the owner is a key with no code at the block
  for:
  - whose
- id: direct
  call: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  from: '0xac65b30d780c0ee4eada66993565d98a98a89c0c'
  data: '0xb61d27f6000000000000000000000000ac65b30d780c0ee4eada66993565d98a98a89c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f6000000000000000000000000ac65b30d780c0ee4eada66993565d98a98a89c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from any other caller reverts
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  call: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  from: '0xac65b30d780c0ee4eada66993565d98a98a89c0c'
  data: '0x4fb2e45d000000000000000000000000ac65b30d780c0ee4eada66993565d98a98a89c0c'
  is: 0x
  says: transferOwner called directly by the owner succeeds at the block
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  is: 100000000000000
  says: the wallet holds 0.0001 crvUSD
  for:
  - what
- id: validate-sel
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x10a1caa8cb12992920e3b7416f81d3263ffbca00'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r11-10a1caa8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 account proxy of 0xfb375e25 (unverified), in use: user operations accept only the owner''s
    ECDSA signature, no ERC-1271; the owner keeps direct execute and transferOwner. Moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL from HIGH; bytecode, candidate. Same judgment as contract-e1b9c0df-signed-shortcut-lost.
    Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ecrecover with the slot-0 owner, no 1271; owner's direct execute and transferOwner succeed at the block"
  claims: "5e04cdb8376c25865065c239652fb5662c11a596da7d7f620d6d7b3be17bcd16"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "2201ac55b482d8b32a37818fe7e9c2ad649e6e12d1ad37896748e9b8ceada096"
related: []
---

## What happens

This ERC-4337 wallet runs a user operation when its ECDSA signature recovers to the stored owner key; the owner can also call it directly. It holds no ETH. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [wallet code](https://etherscan.io/address/0xfb375e254b525633c485f7e8e89c0cb7175de22c#code) compares the signer of a user operation with the stored owner and has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0x10a1caa8cb12992920e3b7416f81d3263ffbca00) runs execute when called by its EntryPoint or by its owner, and refuses other callers.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the unverified account implementation 0xfb375e25 (ERC-4337 v0.6, EntryPoint 0x5ff137d4). validateUserOp wraps the userOpHash with the Ethereum signed-message prefix, recovers it through the ecrecover precompile with all remaining gas, and compares the result with slot 0 (owner, here 0xac65b30d, a codeless key with nonce 1); a mismatch returns 1. No isValidSignature call is made to the owner. execute and transferOwner accept a call from the EntryPoint or the owner; transferOwner writes slot 0. resetOwner writes slot 0 when called by the security module in slot 1 (0xb9c8699d), whose owner 0xf613cb76 (codeless, nonce 2) can call its function 0x35c8a6ab for this wallet. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations stop; that code can still call execute or transferOwner directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the ecrecover staticcall forwards GAS (bytecode 60019060a0...855afa), no constant.
- Ruled out: an ERC-1271 path: the implementation holds no 0x1626ba7e selector.
- Ruled out: unused address: this proxy is initialized with owner 0xac65b30d (slot 0) and security module 0xb9c8699d (slot 1); the implementation itself was settled as not in use.
- Ruled out: a key replaceable only by a setter: the owner can call execute directly, so the act itself stays open (direct call), not only rotation.
- Ruled out: locked funds: a direct execute by the owner succeeds at the block, and the security module's owner can reset the owner.
- Ruled out: copies: 0xe1b9c0df runs the same implementation and has its own card; other proxies of 0xfb375e25 are separate rows.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
