---
id: contract-f87f8c0b-signed-shortcut-lost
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
  address: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  code: bytecode
  code_url: https://etherscan.io/address/0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8#code
  proxy_of: '0xfb375e254b525633c485f7e8e89c0cb7175de22c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x30b4569af5ea96fbe1250654c531995bf1a8514d'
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
  storage: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fb375e254b525633c485f7e8e89c0cb7175de22c'
  says: the proxy runs implementation 0xfb375e25
  for:
  - evidence-1
  - what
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
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  fn: owner()(address)
  is: '0x30b4569af5ea96fbe1250654c531995bf1a8514d'
  says: the wallet's owner key at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0x30b4569af5ea96fbe1250654c531995bf1a8514d'
  is: empty
  says: the owner is a key with no code at the block
  for:
  - whose
- id: direct
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  from: '0x30b4569af5ea96fbe1250654c531995bf1a8514d'
  data: '0xb61d27f600000000000000000000000030b4569af5ea96fbe1250654c531995bf1a8514d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f600000000000000000000000030b4569af5ea96fbe1250654c531995bf1a8514d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from any other caller reverts
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  from: '0x30b4569af5ea96fbe1250654c531995bf1a8514d'
  data: '0x4fb2e45d00000000000000000000000030b4569af5ea96fbe1250654c531995bf1a8514d'
  is: 0x
  says: transferOwner called directly by the owner succeeds at the block
  for:
  - action
- id: used
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  - '0'
  is: '1'
  says: the EntryPoint has run one user operation for this wallet
  for:
  - notes
- id: module
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  data: '0x380ef3fe'
  is: '0x000000000000000000000000b9c8699dd66f34e81c99a4950f8cdf30c60a2f15'
  says: the wallet's security module, which may call resetOwner
  for:
  - notes
- id: modreset
  call: '0xb9c8699dd66f34e81c99a4950f8cdf30c60a2f15'
  from: '0xf613cb76fee30a0d3a36eb6f31fee656e73eb891'
  data: '0x35c8a6ab000000000000000000000000f87f8c0b5107387bbafbb42b89d0d8933cc7e2c800000000000000000000000030b4569af5ea96fbe1250654c531995bf1a8514d'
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
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
  is: '0'
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8'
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
- who: r11-f87f8c0b, the row's refuter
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
  claims: "084f7c8e31950f8c1eb1fbbfc9c9a4d96a4971d719654d14a6a1b2f6bd54c47f"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "cd32fc5c773df8835e2ec319a73804aa5d884f6f275f9b353a39da73fc370162"
related: []
---

## What happens

This wallet runs a user operation when its ECDSA signature recovers to the stored owner key; the owner can also call the wallet directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [wallet code](https://etherscan.io/address/0xfb375e254b525633c485f7e8e89c0cb7175de22c#code) compares the signer of a user operation with the stored owner and has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0xf87f8c0b5107387bbafbb42b89d0d8933cc7e2c8) runs execute when called by its EntryPoint or by its owner, and refuses other callers.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified account implementation 0xfb375e25 (ERC-4337 v0.6, EntryPoint 0x5ff137d4). validateUserOp wraps the userOpHash with the Ethereum signed-message prefix, recovers it through the ecrecover precompile with all remaining gas, and compares the result with slot 0 (owner, 0x30b4569a..., a codeless key); a mismatch returns 1 (signature failed). No isValidSignature call is made to the owner. execute, executeBatch and transferOwner accept the EntryPoint or the owner. resetOwner writes slot 0 when called by the security module in slot 1 (0xb9c8699d...), whose owner-only function 0x35c8a6ab resets an account's owner; that module's owner 0xf613cb76... is a codeless key with nonce 2. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations stop; its code can still call execute or transferOwner directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the ecrecover staticcall forwards GAS (bytecode 60019060a0...855afa), no constant.
- Ruled out: an ERC-1271 path for an owner with code: the implementation holds no 0x1626ba7e selector.
- Ruled out: unused address: this proxy is initialized with owner 0x30b4569a... in slot 0, and its EntryPoint nonce is 1 (one user operation ran).
- Ruled out: the row's old claim (rotate the signer before migrating): the owner keeps the direct execute path, so the direct-call pattern decides; transferOwner and the security module's resetOwner also replace the owner.
- Ruled out: locked funds: the address holds no ETH and no USDT or USDC at the block; the owner's direct execute succeeds.
- Ruled out: copies: the same implementation runs at 0xe1b9c0df... (filed card) and other proxies; this card is this address's state only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
