---
id: contract-3a00f40d-rotate-signer-before-migrating
format: 2
title: Wrapped USDT contract refuses its signer once that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a00f40dfc3f9bb919b486132f4f0876a64322b9#code
  proxy_of: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  copies: 2
  family: 998fb46af1561727055daac73c8f37d9
  upgradeable: 'yes'
  admin: '0xd29596e65861a0cef17944e8943e557d90afe284'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  says: the EIP-1967 implementation slot holds 0x904a9141b63c66c5dcbb32cda1a48baa60998cfd
  for:
  - what
- id: underlying
  call: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  fn: underlying()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: underlying() returns the USDT token
  for:
  - what
- id: disp
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 63eb82e0bf146109be57
  says: the dispatcher routes selector 0xeb82e0bf to offset 0x09be
  for:
  - what
- id: load
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 61010054601f89018390048302850183019093528784529350611e90926001600160a01b0390921691849189908990819084018382808284376000920191909152506126c092
  says: the code loads slot 0x100 with the signature bytes and jumps to the routine at 0x26c0
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 5b60006126d46126ce846127aa565b83612915565b90506001600160a01b038116158015906126ff5750836001600160a01b0316816001600160a01b0316145b61138657
  says: the routine at 0x26c0 recovers an address and continues only if it is nonzero and equal to the address passed
    in
  for:
  - evidence-1
  - justification
  - what
- id: errmsg
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 784d49503731323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text MIP712: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no1271
  selector: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecgas
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to address 1 passes GAS, forwarding all gas
  for:
  - notes
- id: signer
  call: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  fn: signer()(address)
  is: '0xE812A44Ac0715084F9fC2Ed690e56e24ab5Aa7c5'
  says: signer() returns 0xe812a44ac0715084f9fc2ed690e56e24ab5aa7c5
  for:
  - what
- id: slot-signer
  storage: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  slot: '0x100'
  is: '0x000000000000000000000000e812a44ac0715084f9fc2ed690e56e24ab5aa7c5'
  says: slot 0x100 holds 0xe812a44ac0715084f9fc2ed690e56e24ab5aa7c5
  for:
  - what
- id: signer-eoa
  code: '0xe812a44ac0715084f9fc2ed690e56e24ab5aa7c5'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: rotate
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 5b6000611a2f816123f0565b506101008054
  says: updateSigner's body checks role 0x00 through the routine at 0x23f0, then rewrites slot 0x100
  for:
  - action
  - evidence-2
  - justification
- id: rotate-disp
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 63a7ecd37e146108ca57
  says: the dispatcher routes updateSigner(address), selector 0xa7ecd37e
  for:
  - action
  - evidence-2
- id: checkrole
  bytecode: '0x904a9141b63c66c5dcbb32cda1a48baa60998cfd'
  has: 5b6110b18133612884565b
  says: the routine at 0x23f0 checks the role against CALLER
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb'
  is: 'true'
  says: hasRole returns true for role 0x00 and 0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb'
  is: empty
  says: 0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb has no code
  for:
  - action
  - evidence-2
  - justification
- id: proxyadmin
  call: '0xd29596e65861a0cef17944e8943e557d90afe284'
  fn: owner()(address)
  is: '0x9bc81293DCd3a8CF6112e6c0442c4Db403c205cb'
  says: owner() of 0xd29596e65861a0cef17944e8943e557d90afe284 returns 0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb
  for:
  - notes
- id: tx1
  tx: '0xd4e10997e7f7564492814e9dc4f6f3caaa2ceba0c15c3fb862bb251c9cf75533'
  to: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  ok: true
  says: a transaction to this proxy succeeded
  for:
  - what
- id: tx2
  tx: '0x2e71c537a7b094e3fbf51fd05547be43efa29cc1f22e1891e72fd148ea585e2a'
  to: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  ok: true
  says: a transaction to this proxy succeeded
  for:
  - evidence-3
  - what
- id: supply
  call: '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply() returns 0
  for:
  - whose
- id: bal-a
  call: '0x23878914efe38d27c4d67ab83ed1b93a74d4086a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  is: '4234'
  says: aEthUSDT balanceOf this proxy returns 4234
  for:
  - whose
- id: bal-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a00f40dfc3f9bb919b486132f4f0876a64322b9'
  is: '100000000000000'
  says: TUSD balanceOf this proxy returns 100000000000000
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a00f40d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: wrapped-USDT proxy''s signed batch call is checked
    against one stored key, which role 0x00 can replace with updateSigner. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7da3392afe4616e9a27693fe1692aaf600d7f78113ae9369591d56b79149cbd9"
related: []
---

## What happens

This wrapped-USDT proxy makes calls of its own when one stored signer key signs them, checked with ECDSA only. Once that key's account takes real code it stops counting; an EIP-7702 delegation keeps working. The signer is set and the path is open: a signed call succeeded at block 23,820,467.

## Evidence

- The [code it runs](https://etherscan.io/address/0x904a9141b63c66c5dcbb32cda1a48baa60998cfd#code) compares the ECDSA-recovered address with the stored signer and asks no ERC-1271 check.
- [updateSigner](https://etherscan.io/address/0x3a00f40dfc3f9bb919b486132f4f0876a64322b9) is open to the default admin, 0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb, an account without code.
- [A signed call](https://etherscan.io/tx/0x2e71c537a7b094e3fbf51fd05547be43efa29cc1f22e1891e72fd148ea585e2a) to this contract succeeded at block 23,820,467.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points at 0x904a9141b63c66c5dcbb32cda1a48baa60998cfd (unverified). Selector 0xeb82e0bf (targets, values, calldatas, deadline, signature) builds a digest, loads the signer from slot 0x100 and jumps to a routine at 0x26c0 that recovers the address with ECDSA over the eth-signed digest and reverts with MIP712: INVALID_SIGNATURE unless it is nonzero and equal to the signer; the runtime code has no ERC-1271 selector. The precompile call forwards all gas. The signer at the block is 0xe812a44ac0715084f9fc2ed690e56e24ab5aa7c5, an account without code; one key signs each call. updateSigner (0xa7ecd37e) runs the AccessControl role check for role 0x00 against the caller and writes slot 0x100. 0x9bc81293dcd3a8cf6112e6c0442c4db403c205cb holds that role and owns the ProxyAdmin 0xd29596e65861a0cef17944e8943e557d90afe284, so one key can rotate the signer or upgrade the code today. Signed calls in 2024 and 2025 supplied the contract's USDT to Aave; at the block the wrapper's supply is 0 and it holds 4,234 units of aEthUSDT and 1e14 units of TUSD.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the precompile call passes GAS, so the call forwards all gas (bytes 0x2aef-0x2b05).
- Ruled out: a signature another party holds and relies on later: each signature is checked in the same call that uses it.
- Ruled out: a failing transaction at its sender's gas limit: the dossier lists no replay for this code, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
