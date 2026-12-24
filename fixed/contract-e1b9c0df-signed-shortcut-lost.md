---
id: contract-e1b9c0df-signed-shortcut-lost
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
  address: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  code: bytecode
  code_url: https://etherscan.io/address/0xe1b9c0df920ef51b31d54ff91c95dc576c78b234#code
  proxy_of: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  copies: 11
  family: 4d522c0e81116f67ecdcba72bf0171b9
  upgradeable: 'yes'
  admin: '0x930712c537ecf667a07f31ca7a31ddbb21e517bd'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 0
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
- id: owner
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  fn: owner()(address)
  is: '0x930712c537ecf667a07f31ca7a31ddbb21e517bd'
  says: the wallet's owner key at the block
  for:
  - what
  - whose
- id: direct
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  from: '0x930712c537ecf667a07f31ca7a31ddbb21e517bd'
  data: '0xb61d27f6000000000000000000000000930712c537ecf667a07f31ca7a31ddbb21e517bd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f6000000000000000000000000930712c537ecf667a07f31ca7a31ddbb21e517bd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from any other caller reverts
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  from: '0x930712c537ecf667a07f31ca7a31ddbb21e517bd'
  data: '0x4fb2e45d000000000000000000000000930712c537ecf667a07f31ca7a31ddbb21e517bd'
  is: 0x
  says: transferOwner called directly by the owner succeeds at the block
  for:
  - action
- id: module
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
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
  data: '0x35c8a6ab000000000000000000000000e1b9c0df920ef51b31d54ff91c95dc576c78b234000000000000000000000000930712c537ecf667a07f31ca7a31ddbb21e517bd'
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
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
  is: 13391979
  says: the wallet holds about 13.39 USDT of its owner's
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
  call: '0xe1b9c0df920ef51b31d54ff91c95dc576c78b234'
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
- who: r-e1b9c0df, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In-use ERC-4337 account, proxy of unverified 0xfb375e25 (13.39 USDT). The owner can still call execute,
    transferOwner and upgradeTo directly, and resetOwner via the security module also replaces the owner, so only
    the signed user-operation shortcut is lost: signed-shortcut-lost, INFORMATIONAL PQ-19, not signer-upgrade-only
    HIGH. Refuter agrees with the pattern choice (direct call before PQ-17). Bytecode evidence, so the card stays
    a candidate. The 10 other proxies of 0xfb375e25 added as rows under rotate-signer should be judged the same
    way.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the proxy runs 0xfb375e25; validateUserOp compares the eth-signed ecrecover result with the owner in slot 0 and has no ERC-1271; a direct execute and transferOwner from the owner succeed and a stranger is refused; the owner has no code. No other card covers this address."
  claims: "1a5cad5a53007af65accfc18ac807e1db1e161f8750b580b724b8c0a562ffcd2"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "0c8ea90ec09293c92b81df85b5699200165722a86e43edfba38d6cad8213ce25"
related: []
---

## What happens

This ERC-4337 wallet runs a user operation when its ECDSA signature recovers to the stored owner key; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [wallet code](https://etherscan.io/address/0xfb375e254b525633c485f7e8e89c0cb7175de22c#code) compares the signer of a user operation with the stored owner and has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0xe1b9c0df920ef51b31d54ff91c95dc576c78b234) runs execute when called by its EntryPoint or by its owner, and refuses other callers.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified account implementation (ERC-4337 v0.6, EntryPoint 0x5ff137d4). validateUserOp hashes the userOpHash with the Ethereum signed-message prefix, recovers it through the ecrecover precompile with all remaining gas, and compares the result with slot 0 (owner); a mismatch returns 1 (signature failed). No isValidSignature call is made to the owner. execute, executeBatch, transferOwner and upgradeSecurityModule accept a call from the EntryPoint or from the owner (bytecode at 0xd13). transferOwner writes slot 0. resetOwner writes slot 0 when called by the security module in slot 1 (0xb9c8699d...); that module's function 0x35c8a6ab, owner-only, calls resetOwner on an account. Its owner 0xf613cb76... is a codeless key with nonce 2. upgradeTo is owner-or-self. Under EIP-8151, an owner whose account takes real code no longer recovers, so user operations stop; the owner's code can still call execute or transferOwner directly, and the security module's owner can reset the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: fixed gas: the ecrecover staticcall forwards GAS (bytecode 60019060a0...855afa), no constant.
- Ruled out: an ERC-1271 path: the implementation has no 0x1626ba7e selector; its only staticcalls are balanceOf, proxiableUUID and the precompile.
- Ruled out: unused implementation: this address is the proxy itself, initialized with owner 0x930712c5... (slot 0) and holding USDT; the row's old claim that only an upgrade replaces the key is wrong (transferOwner and resetOwner replace it).
- Ruled out: locked funds: execute from the owner succeeds by a direct call at the block, and the security module's owner can reset the owner, so nothing is locked by migrating.
- Ruled out: copies: the dossier says 10 more addresses run this code; they were not read here and each needs its own row.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
