---
id: contract-c18483ba-rotate-signer-before-migrating
format: 2
title: Deposit agent's stored signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until its signer takes real code; the admin can then replace that key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  code: bytecode
  code_url: https://etherscan.io/address/0xc18483bad1918e5579ad9983d80895e691a6cbe5#code
  proxy_of: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  copies: 8
  family: 2dd212e5d3bcc4c60a02ba64d7fcbb39
  upgradeable: 'yes'
  admin: '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  has: 60015afa156113e2575f516001600160a01b0381161561249c
  says: the code calls the ecrecover precompile with all gas and treats a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  has: 5f51602061279d5f395f51905f52546001600160a01b03918216911681036114215750
  says: after recovery the code loads the stored signer slot and requires the recovered address to equal it
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  bytecode: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  has: decc10ed9839d667adc3f42f5fd75ba1b56a626b40fe968068a1dfb422fd4474
  says: the signer is kept in this namespaced storage slot
  for:
  - evidence-1
  - what
- id: entry
  bytecode: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  has: 637d4f15c8
  says: the dispatcher routes selector 0x7d4f15c8, the signed function
  for:
  - what
- id: no1271
  bytecode: '0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signer-unset
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - evidence-2
  - what
- id: signer-unset-slot
  storage: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  slot: '0xdecc10ed9839d667adc3f42f5fd75ba1b56a626b40fe968068a1dfb422fd4474'
  is: '0x0'
  says: the signer slot is zero
  for:
  - what
- id: caller-role
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x39ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  is: []
  says: no account holds the role the signed function requires of its caller
  for:
  - evidence-2
  - what
- id: setter-admin
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
  is: 0x
  says: the admin can call setSigner at the block
  for:
  - action
  - admin
  - justification
  - what
- id: setter-guard
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: setSigner refuses an account without the admin role
  for:
  - action
- id: admin-roles
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
  says: the one holder of DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: upgrade-admin
  call: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  data: '0x4f1ef286000000000000000000000000c6f9f1af2ee82177fce28bc649fe0af97bdb909e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
  is: 0x
  says: the admin can upgrade the proxy at the block
  for:
  - admin
- id: admin-live
  nonce: '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
  is: 16
  says: the admin is an account that has sent transactions
  for:
  - what
- id: admin-eoa
  code: '0x1350b1e5d8342f26ec8048a787c02901957bd59d'
  is: empty
  says: the admin account has no code
  for:
  - admin
- id: no-children
  nonce: '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  is: 1
  says: the proxy has created no deposit address
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc18483bad1918e5579ad9983d80895e691a6cbe5'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c18483ba, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified deposit-agent proxy (implementation 0xc6f9f1af, bytecode): its signed request runs only
    with an ECDSA signature equal to one stored signer, no ERC-1271 path; setSigner replaces it, and the live codeless
    admin (0x1350b1e5, ROLE_ADMIN and DEFAULT_ADMIN_ROLE) can call it. Dormant at the block: signer zero, no account
    holds the caller role, a second stored address unset; the admin can set all. PQ-17, INFORMATIONAL. The family''s
    replay ran on another proxy with another implementation, so it is not cited. Refuter agreed on every part. Candidate:
    bytecode evidence. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode recovers with all gas and requires the namespaced signer slot; signer zero and the caller role empty at the block (dormant); the live admin can call setSigner and upgrade"
  claims: "40d251587d448b2c828911aafceaba0f2b82d70233e0dbbdaa0a65d3020463ec"
related: []
---

## What happens

This proxy runs a deposit-address request when an ECDSA signature from its one stored signer approves it. It is dormant: no signer and no caller are set; its admin can set them. A signer whose account takes real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0xc6f9f1af2ee82177fce28bc649fe0af97bdb909e#code) recovers the signer with ECDSA, compares it with one stored address and has no ERC-1271 path.
- [The proxy](https://etherscan.io/address/0xc18483bad1918e5579ad9983d80895e691a6cbe5#readProxyContract) returns the zero address as signer, and no account holds the role that may call it.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code (bytecode only). Function 0x7d4f15c8 first requires the caller to hold role 0x39ba2c7e..., then a reentrancy lock and the pause flag, builds an EIP-712 digest, and recovers it with OpenZeppelin-style ECDSA (precompile 0x01 with all gas; a zero result reverts with ECDSAInvalidSignature). It compares the recovered address with the address in namespaced slot 0xdecc10ed...fd4474 (the value signer() returns) and reverts if it differs; it then checks a deadline and a second stored address, creates or reuses a deposit address by CREATE2 and calls it. setSigner (0x6c19e783) writes that slot and requires ROLE_ADMIN (0xdf8b4c52...); an eth_call from 0x1350b1e5... succeeds and one from another address reverts with AccessControlUnauthorizedAccount. 0x1350b1e5... is an EOA with nonce 16 that holds ROLE_ADMIN and DEFAULT_ADMIN_ROLE, which also guards the UUPS upgradeToAndCall (an eth_call from it succeeds). At the block the signer slot is zero, the caller role has no members, the proxy's nonce is 1 (it has created no deposit address) and it holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector appears in the code.
- Ruled out: a path closed for good: the signer is unset, but a live admin EOA can set it with setSigner and grant the caller role, so the contract is dormant, not closed.
- Ruled out: the family's replay (tx 0x8e61c302...) is on another proxy, 0x2f478c7b..., which runs a different implementation (0x8e250a34...) and has its own signer; it is not cited for this address.
- Ruled out: a rated issue under EIP-8151 alone: the recovery forwards all gas (GAS before STATICCALL to 0x01), so no fixed gas amount breaks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
