---
id: contract-0750ad8b-rotate-signer-before-migrating
format: 2
title: Signer-role keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; four admins can grant the signer role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4#code
  proxy_of: '0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  copies: 2
  family: 6df441a6eb634dcb6299e90899a5b9f5
  upgradeable: 'yes'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Grant the signer role only to keys that stay without real code, and replace a signer before its account
  takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  says: the proxy runs the code at 0xed5e…931b
  for:
  - notes
- id: sel1271
  selector: '0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: roleslot
  bytecode: '0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  has: 7fbc6704768de17ac743a4c41122099f7a3464fc20363467b8527e22c7572f5d3a
  says: isValidSignature looks the recovered address up in the signer role's membership map, keccak(ROLE_SIGNER,
    AccessControl storage slot)
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b'
  has: 630b135d3f60e11b
  says: on a match it returns the ERC-1271 value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: nosigner
  call: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0'
  says: no account holds the signer role at the block
  for:
  - evidence-2
  - what
- id: admins
  call: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  is: '4'
  says: four accounts hold the admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xc1dc95d9f8094bce7169da7bd5638f994c915c20'
  is: empty
  says: an admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0xc1dc95d9f8094bce7169da7bd5638f994c915c20'
  min: 67
  says: that admin has sent transactions
  for:
  - notes
- id: grant-ok
  call: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  data: '0x2f2ff15d2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc1dc95d9f8094bce7169da7bd5638f994c915c20'
  is: 0x
  says: an admin can grant the signer role (grantRole succeeds from it)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-denied
  call: '0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4'
  data: '0x2f2ff15d2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0808341856754610a29f2dd7b865b847fcd5faaa'
  reverts_with: '0xe2517d3f0000000000000000000000000808341856754610a29f2dd7b865b847fcd5faaadf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: 'a non-admin (the operator) cannot: grantRole requires the admin role'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0750ad8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified proxy: its ERC-1271 isValidSignature recovers an ECDSA signer and accepts only signer-role
    holders; four admins (no code, one live) can grant and revoke the role. INFORMATIONAL PQ-17 notice, not LOW;
    no account holds the signer role at the block, so the path is dormant but can be reopened. Bytecode evidence,
    so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has isValidSignature, ecrecover STATICCALL and the hasRole slot keccak(ROLE_SIGNER, AccessControl slot) (recomputed); node: 0 signers, 4 ROLE_ADMIN members, grantRole ok from admin"
  claims: "71013d10c5ee963f4a3c530472ddc69ff6203e51666f8e62f4186be4ce2c5abb"
related: []
---

## What happens

It approves signatures made in its name (ERC-1271) when an ECDSA signature recovers to a holder of its signer role. No account holds that role at this block; its admins can grant it. A signer whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xed5ea2797a9f6b63f9f1ebed0d1ab5736e63931b#code) recovers the signature with ecrecover and accepts it only if the signer holds the signer role.
- [The contract](https://etherscan.io/address/0x0750ad8bf425d266de049f1aad4d46f8dae8f5b4#readProxyContract) lists no signer at this block; four admin accounts may call grantRole.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code at 0xed5e…931b. Its isValidSignature(bytes32,bytes) handler (dispatch at 0x0334, body at 0x0467) transforms the hash (internal 0x213c), splits a 65-byte signature and calls OpenZeppelin's tryRecover (0x2e89), whose STATICCALL to precompile 1 at 0x2ed9 is the code's only ecrecover and forwards all gas. An invalid signature reverts with ECDSAInvalidSignature (0xf645eedf). The recovered address is looked up in the mapping at slot 0xbc67…5d3a, which is keccak(ROLE_SIGNER, OpenZeppelin AccessControl's namespaced slot 0x02dd…6800), i.e. hasRole(ROLE_SIGNER, signer); if set, the function returns 0x1626ba7e. No ERC-1271 call is made to the signer itself. grantRole and revokeRole are gated by ROLE_ADMIN (an eth_call of grantRole(ROLE_SIGNER, x) from an admin returns, from the operator it reverts with AccessControlUnauthorizedAccount for ROLE_ADMIN). At block 26,438,999 ROLE_SIGNER has no members and ROLE_ADMIN has four EOAs, so the signed path is off and can be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the only recovery site is the one ecrecover at 0x2ed9, and its result is only compared with the signer-role mapping.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL passes GAS (all remaining gas).
- Ruled out: a closed path: the signer role is empty at the block, but ROLE_ADMIN holders (EOAs with nonces 67 to 211) can grant it again.
- Ruled out: the latest calls (selector 0x25356bc7, a swap through the 1inch router by an operator) recovered nothing at this address; they do not use isValidSignature here.

### Questions

- Whose money does this contract hold (about 8 USD in tokens at the block), and which protocol relies on its ERC-1271 signatures (needs logs)?
- Which team runs it? The code is unverified and no check names a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
