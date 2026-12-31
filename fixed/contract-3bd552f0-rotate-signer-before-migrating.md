---
id: contract-3bd552f0-rotate-signer-before-migrating
format: 2
title: Swap authorizer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed swap-outs stop if the authorizer key takes real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7#code
  proxy_of: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  copies: 2
  family: 1788e089a9e0476010ef05f517b23c34
  upgradeable: 'yes'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Grant the VIP authorizer role to a new key and revoke the old one before moving the authorizer's account
  to real code.
evidence_level: bytecode
checks:
- id: role-digest
  bytecode: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  has: 7f4570957740bf69978590b7f380e2797070a1069cae9a385c01719035097d4589611d91611d8a858560405161190160f01b8152
  says: the VIP authorizer role constant is pushed right before the EIP-712 digest of the order is built and recovered
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: unauth
  bytecode: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  has: 614154828261224c565b611aaa5760405163e2517d3f
  says: the role check reverts with AccessControlUnauthorizedAccount when the account lacks the role
  for:
  - evidence-1
  - justification
  - what
- id: vip-role
  call: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  fn: VIP_AUTHORIZER_ROLE()(bytes32)
  is: '0x4570957740bf69978590b7f380e2797070a1069cae9a385c01719035097d4589'
  says: the VIP authorizer role is the constant the signature path checks
  for:
  - notes
- id: signer-role
  call: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4570957740bf69978590b7f380e2797070a1069cae9a385c01719035097d4589'
  - '0xcdc54b28e6dd32db4d4891bc9e16a60845dc4858'
  is: true
  says: the key recovered in a real swap-out holds the VIP authorizer role
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xcdc54b28e6dd32db4d4891bc9e16a60845dc4858'
  is: empty
  says: the authorizer key has no code at the block
  for:
  - evidence-2
- id: tx-vip
  tx: '0xe0ecc8060236cbbb0f3d98ad9b3f128ace3de6ff0dbf6a6e004e0028c1f145b2'
  to: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  ok: true
  says: a signed VIP swap-out (swapOutVipMin) to this address succeeded
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x4570957740bf69978590b7f380e2797070a1069cae9a385c01719035097d4589'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the VIP authorizer role
  for:
  - action
- id: admin
  call: '0x3bd552f03c52005bcb10fc9aefe1532f7d5fcbe7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf68615652d2c0b3a6d1806411e36a21efdef6627'
  is: true
  says: an account holds the default admin role at the block
  for:
  - action
  - justification
- id: admin-live
  nonce: '0xf68615652d2c0b3a6d1806411e36a21efdef6627'
  is: 31
  says: the admin account has sent transactions and is live
  for:
  - justification
- id: grant
  selector: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  fn: grantRole(bytes32,address)
  says: the code has grantRole to give the role to a new key
  for:
  - action
  - justification
- id: revoke
  selector: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole to remove the old key
  for:
  - action
- id: no1271
  selector: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x85f15fb3192a45c020de8ca0abab4317e8bc2c95'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bd552f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy (unverified implementation 0x85f1…): swapOutVipMin recovers an EIP-712 signer that must
    hold VIP_AUTHORIZER_ROLE, no ERC-1271; a live admin holds DEFAULT_ADMIN_ROLE and can grant the role to a new
    key. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the order digest is ecrecovered and needs VIP_AUTHORIZER_ROLE (0xe2517d3f revert), with no ERC-1271; role-holder EOA, live admin, grantRole/revokeRole read on node"
  claims: "2ff392e2d11d515876a6ec3b69ba0d13a4a7eb6d73cb73e87053822311698ccb"
related: []
---

## What happens

This upgradeable swap contract pays out a VIP swap-out only when the order carries an ECDSA signature from a key holding its VIP authorizer role. If that key's account takes real code, its signatures stop counting and VIP swap-outs fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x85f15fb3192a45c020de8ca0abab4317e8bc2c95#code) recovers the order's signer and reverts unless it holds the VIP authorizer role.
- [A signed swap-out](https://etherscan.io/tx/0xe0ecc8060236cbbb0f3d98ad9b3f128ace3de6ff0dbf6a6e004e0028c1f145b2) succeeded with a signature from an authorizer key that has no code.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. swapOutVipMin(order, signature) builds an EIP-712 digest (0x1901 prefix, offset 0x1d6f) right after pushing the VIP_AUTHORIZER_ROLE constant (offset 0x1d43), recovers the signer with the standard tryRecover (s bound check at 0x5386, STATICCALL to precompile 1 with all gas at 0x53fd), then jumps to the role check at 0x414a, which reverts with AccessControlUnauthorizedAccount (0xe2517d3f) unless hasRole(VIP_AUTHORIZER_ROLE, signer). It then marks the order hash used in mapping slot 9 (offset 0x1d96). The role's admin is DEFAULT_ADMIN_ROLE, held at the block by an EOA with 31 transactions, which can grantRole and revokeRole. The contract is not paused and VIP swap-out is enabled for USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an authorizer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all gas (GAS opcode before STATICCALL at 0x53fc), so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: the row's address is the proxy, called by 29 transactions in the 90 days to the block, including signed swap-outs.
- Ruled out: a direct path: ordinary swapOut and swapOutMin exist without a VIP signature, gated by a per-token setting (setOrdinarySwapOutEnabled) that I could not decode from tokenConfig, so the card claims no alternative path.
- Ruled out: the dossier's one other address running this code is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the contract runs new code (0xf847297b) since block 26,751,700. It still recovers signers with ecrecover and never asks a signer with code (ERC-1271) (#209).
