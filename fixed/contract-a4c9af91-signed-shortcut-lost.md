---
id: contract-a4c9af91-signed-shortcut-lost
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
  address: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4c9af91ecb2ee90647541f328662e7d6b60000a#code
  proxy_of: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9a4c47f3013fde5355c2fbead74eb957f0b893e7'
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
- id: ethsign
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the user operation hash is wrapped with the Ethereum signed-message prefix before recovery
  for:
  - evidence-1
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
- id: impl
  storage: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fb375e254b525633c485f7e8e89c0cb7175de22c'
  says: the proxy's EIP-1967 implementation is 0xfb375e25
  for:
  - notes
- id: owner
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  fn: owner()(address)
  is: '0x9a4c47f3013fde5355c2fbead74eb957f0b893e7'
  says: the wallet's owner key at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0x9a4c47f3013fde5355c2fbead74eb957f0b893e7'
  is: empty
  says: the owner is a key with no code at the block
  for:
  - notes
- id: direct
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  from: '0x9a4c47f3013fde5355c2fbead74eb957f0b893e7'
  data: '0xb61d27f60000000000000000000000009a4c47f3013fde5355c2fbead74eb957f0b893e7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f60000000000000000000000009a4c47f3013fde5355c2fbead74eb957f0b893e7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from any other caller reverts
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  from: '0x9a4c47f3013fde5355c2fbead74eb957f0b893e7'
  data: '0x4fb2e45d0000000000000000000000009a4c47f3013fde5355c2fbead74eb957f0b893e7'
  is: 0x
  says: transferOwner called directly by the owner succeeds at the block
  for:
  - action
- id: module
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  data: '0x380ef3fe'
  is: '0x000000000000000000000000b9c8699dd66f34e81c99a4950f8cdf30c60a2f15'
  says: the wallet's security module, which may call resetOwner
  for:
  - notes
- id: reset
  bytecode: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  has: 6001546001600160a01b03163314610d9f57
  says: resetOwner accepts only the security module stored in slot 1
  for:
  - notes
- id: modreset
  call: '0xb9c8699dd66f34e81c99a4950f8cdf30c60a2f15'
  from: '0xf613cb76fee30a0d3a36eb6f31fee656e73eb891'
  data: '0x35c8a6ab000000000000000000000000a4c9af91ecb2ee90647541f328662e7d6b60000a0000000000000000000000009a4c47f3013fde5355c2fbead74eb957f0b893e7'
  is: 0x
  says: the security module's owner can reset this wallet's owner at the block
  for:
  - notes
- id: modowner
  call: '0xb9c8699dd66f34e81c99a4950f8cdf30c60a2f15'
  fn: owner()(address)
  is: '0xf613cb76fee30a0d3a36eb6f31fee656e73eb891'
  says: the security module's owner key
  for:
  - notes
- id: modownerlive
  nonce: '0xf613cb76fee30a0d3a36eb6f31fee656e73eb891'
  is: 2
  says: the security module's owner has sent transactions
  for:
  - notes
- id: tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
  is: 100000000000000
  says: the wallet holds 0.0001 TUSD, its owner's
  for:
  - whose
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
  call: '0xa4c9af91ecb2ee90647541f328662e7d6b60000a'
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
- who: r11-a4c9af91, the row's refuter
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
  claims: "bca15af88c28a43a02dfa76a296ffb5607158e8021c85223a70eeae84d109dd2"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "69139adfe779ffd647bb70a27929ec745087b50718d48ab804e2e48120dc1b04"
related: []
---

## What happens

This ERC-4337 wallet runs a user operation when its ECDSA signature recovers to the stored owner key; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [wallet code](https://etherscan.io/address/0xfb375e254b525633c485f7e8e89c0cb7175de22c#code) compares the signer of a user operation with the stored owner and has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0xa4c9af91ecb2ee90647541f328662e7d6b60000a) runs execute when called by its EntryPoint or by its owner, and refuses other callers.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) delegates to the unverified account implementation 0xfb375e25 (ERC-4337 v0.6, EntryPoint 0x5ff137d4). validateUserOp wraps the userOpHash with the Ethereum signed-message prefix, recovers it through the ecrecover precompile forwarding all remaining gas, and compares the result with slot 0 (owner, 0x9a4c47f3..., a key with no code and nonce 0, presumed live); a mismatch returns 1. No isValidSignature call is made to the owner. execute, executeBatch and transferOwner accept a call from the EntryPoint or from the owner. resetOwner writes slot 0 when called by the security module in slot 1 (0xb9c8699d...), whose owner 0xf613cb76... (nonce 2) can call its reset function for this wallet at the block. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations stop; that code can still call execute or transferOwner directly, and the module owner can reset the owner. The proxy itself is initialized (owner set) and holds 0.0001 TUSD.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the ecrecover staticcall forwards GAS (bytecode 60019060a0...855afa), no constant.
- Ruled out: an ERC-1271 path: the implementation has no 0x1626ba7e selector.
- Ruled out: unused address: this proxy is initialized with its own owner in slot 0 and a security module in slot 1; it is not the uninitialized implementation that was removed.
- Ruled out: the row's old root issue (rotate the signer through a setter): the owner can do the same act by a direct call to execute, so the signed shortcut is what is lost; transferOwner and resetOwner also replace the key.
- Ruled out: locked funds: execute from the owner succeeds by a direct call at the block, and the security module's owner can reset the owner.
- Ruled out: copies: other proxies run 0xfb375e25 (one filed card, 0xe1b9c0df); they were not read here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
