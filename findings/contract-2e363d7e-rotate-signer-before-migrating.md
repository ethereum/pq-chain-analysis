---
id: contract-2e363d7e-rotate-signer-before-migrating
format: 2
title: KECHIEN lot settlement stops if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the role admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e363d7e8843387897c6d71eb7b3297a652dfd14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 161
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile (0x01) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-role
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 6118257fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7082610ebc565b61184257604051638baa579f60e01b81
  says: the recovered address must hold SIGNER_ROLE, else the call reverts with 0x8baa579f
  for:
  - evidence-1
  - justification
  - what
- id: user-entry
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 5b6001600160a01b0316336001600160a01b0316146109615760405162c2ae1f60e61b8152
  says: the user entry requires the caller to be the user named in the call
  for:
  - what
- id: treasury-entry
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 5b7fe1dcbdb91df27212a29bc27177c840cf2f819ecf2187432e1fac86c2dd5dfca9610f1f8161121956
  says: the second entry is limited to holders of TREASURY_ROLE
  for:
  - what
- id: lot-owner
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 5b60018201546001600160a01b03908116911614
  says: the lot's stored owner is compared with the user named in the call
  for:
  - what
  - whose
- id: mint
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 35156109f35760018201546109f3906001600160a01b031660a087013561153556
  says: a non-zero payout amount is passed with the lot's owner to the internal mint
  for:
  - what
  - whose
- id: mint-fn
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 5b6001600160a01b03821661155e5760405163ec442f0560e01b81525f6004820152602401610eae565b6115695f8383612153565b505056
  says: 'the internal routine is a mint: it rejects the zero receiver and updates balances from the zero address'
  for:
  - what
- id: no-1271
  bytecode: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-holder
  call: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: true
  says: 0x6a7a… holds SIGNER_ROLE at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
  - what
- id: grant-log
  logs: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26147137
  to: 26149136
  count: 8
  has: 6a7a22116621e786b3a4b73309b1c637a363f59d
  says: the roles were granted right after deployment, SIGNER_ROLE to 0x6a7a…
  for:
  - evidence-2
- id: role-admin
  call: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-holder
  call: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: true
  says: 0x48a2… holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-live
  nonce: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  min: 1
  says: the admin key has sent a transaction, so it is in use
  for:
  - action
- id: grant
  selector: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: grantRole(bytes32,address)
  says: the code has AccessControl's grantRole
  for:
  - action
- id: revoke
  selector: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: revokeRole(bytes32,address)
  says: the code has AccessControl's revokeRole
  for:
  - action
- id: not-paused
  call: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e363d7e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; live admin can grant SIGNER_ROLE to a new key; candidate on bytecode; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers via ecrecover and requires SIGNER_ROLE (0x8baa579f revert); 0x6a7a holds it with no code; live admin 0x48a2 holds DEFAULT_ADMIN_ROLE with grant/revokeRole"
  claims: "35d1239d6039c09d7ab31d7a9cc1b95cc86d5e299259a0937a0187c67e2f867f"
related: []
---

## What happens

This KECHIEN token lets a lot's holder settle the lot and mints their payout when a key with the signer role has signed; a treasury function needs it too. The signature is checked with ECDSA alone; if that key's account takes real code, settlement stops. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x2e363d7e8843387897c6d71eb7b3297a652dfd14#code) recovers the signer with ECDSA and requires the signer role, else it reverts.
- The signer role was [granted](https://etherscan.io/tx/0x6dab31ee34e08eaa0b23eae032a96e793385b8fd5c4e3bd9f36769db3d0c444e) to 0x6a7a22116621e786b3a4b73309b1c637a363f59d, which still holds it and has no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x23a8cf0b (caller must be the user named in the call, offset 0x0931) and 0x96152b63 (caller must hold TREASURY_ROLE, offset 0x0ef5) both enter one routine (0x156d, mode 1 or 2). It checks the lot id, deadline, an unused id, the user's nonce, that the lot belongs to the user, its amount and that its status is 0, then hashes the EIP-712 message (domain KechienRwaPosition, version 4), recovers the signer with OpenZeppelin ECDSA (precompile 0x01 with all remaining gas, offset 0x26b1) and requires hasRole(SIGNER_ROLE, signer), else reverts 0x8baa579f. Selector 0x23a8cf0b then sets the lot's status to 1 and, when the payout amount is non-zero, mints it to the lot's owner (internal mint at 0x1535, ERC20InvalidReceiver guard, then _update from zero). SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE; grantRole and revokeRole are OpenZeppelin AccessControl. At the block the signer role is held by 0x6a7a22116621e786b3a4b73309b1c637a363f59d (no code, nonce 0, signs off chain) and the admin role by 0x48a2a023e10e921dc833c78bb1ab896b4e02df4b (no code, one transaction); the deployer 0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8 no longer holds it. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has one STATICCALL (to the precompile) and no CALL, and no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a path without the signature: the treasury entry runs the same routine, which always checks the signer role; the minter role (held by 0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c, which makes the 161 recent calls) mints without a signature through another function, which this card does not cover.
- Ruled out: a proxy or copies: the address runs its own code, no proxy points here and the dossier lists no copies.
- Ruled out: a dormant path: the contract is not paused at the block; whether any lot is still open with status 0 was not read, and the latest traced calls made no recovery here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
