---
id: contract-12617f31-rotate-signer-before-migrating
format: 2
title: Discount settlements stop if the role signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can give the role
  to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12617f31a29dccff3790e4767239a7b00928d43b'
  code: bytecode
  code_url: https://etherscan.io/address/0x12617f31a29dccff3790e4767239a7b00928d43b#code
  proxy_of: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  copies: 2
  family: e195b6e9d03e17264e89ad4ee2bc2c25
  upgradeable: 'yes'
  admin: '0xeb5e772919661f455619a4cabd9b2b64715505e6'
value:
  usd: 15371
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give the discount role to a new key with grantRole and revoke the old key before the signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: disc
  bytecode: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  has: 496e76616c696420646973636f756e74207369676e6174757265
  says: the implementation's code contains the revert text 'Invalid discount signature'
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  has: 86e06a81f01a5803309ffea927e305343c0aaa5d99b2b3ff58f1917e3a50f55a
  says: the implementation's code contains the role id that the discount check tests
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the implementation's code has the secp256k1 half-order limit constant of OpenZeppelin's ECDSA recovery
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - what
- id: holds
  call: '0x12617f31a29dccff3790e4767239a7b00928d43b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x86e06a81f01a5803309ffea927e305343c0aaa5d99b2b3ff58f1917e3a50f55a'
  - '0x7868f7fdd256a048006e7035a751163852dd660e'
  is: true
  says: at the block the account 0x7868...660e holds the discount role
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x7868f7fdd256a048006e7035a751163852dd660e'
  is: empty
  says: 'the role holder has no code at the block: it is a plain account'
  for:
  - evidence-2
  - what
- id: adminrole
  call: '0x12617f31a29dccff3790e4767239a7b00928d43b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x86e06a81f01a5803309ffea927e305343c0aaa5d99b2b3ff58f1917e3a50f55a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the discount role is role 0x00 (the default admin role)
  for:
  - action
  - evidence-3
  - justification
- id: owneradmin
  call: '0x12617f31a29dccff3790e4767239a7b00928d43b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x914b776bf3c8915fd47fd31b960f5f3990aa35b3'
  is: true
  says: the owner holds the default admin role
  for:
  - action
  - evidence-3
- id: grant
  selector: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  fn: grantRole(bytes32,address)
  says: the implementation has a grantRole function
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  selector: '0x919f2936d0de29f56d723db1d35ec239b397083d'
  fn: revokeRole(bytes32,address)
  says: the implementation has a revokeRole function
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12617f31, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified trading contract (implementation bytecode): discount settlements need a signature recovering
    to an account holding a stored role; the signer is a plain account; the owner holds the role admin and rotates
    it with grantRole/revokeRole (selectors and error selector checked); whose left unestablished; candidate INFORMATIONAL
    PQ-17; refuter agreed (the owner is an EIP-7702 account that can still call the contract).'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: discount revert text, role id, OZ ECDSA, no 1271, signer holds role with no code, owner is role admin with grantRole."
  claims: "13474ca6315ea0ce7eba8f6823597ca781203337db9c135b8e9da8dea2c0991d"
related: []
---

## What happens

Discount settlements in this trading contract need a signature that recovers to an account holding a stored role. If that signer's account takes real code, its signature stops counting and those settlements fail; an EIP-7702 delegation keeps working.

## Evidence

- [The implementation's code](https://etherscan.io/address/0x919f2936d0de29f56d723db1d35ec239b397083d#code) holds the "Invalid discount signature" check and the role it tests.
- [The signer holding the role](https://etherscan.io/address/0x7868f7fdd256a048006e7035a751163852dd660e) is a plain account with no code.
- [The owner](https://etherscan.io/address/0x914b776bf3c8915fd47fd31b960f5f3990aa35b3) holds the role admin, so it can grant the role to a new key.

## Reviewer notes

### Mechanism

Unverified code (a decompiler's reading, cross-checked against the bytecode). Several settlement functions of the implementation take a discount signature, hash it with the order id, run it through the OpenZeppelin ECDSA recovery (the 0x01 precompile is called with all gas; no fixed gas amount) and then call the contract's own hasRole body (the function the hasRole selector runs, 0x20c5 in the runtime code) with role 0x86e06a81...f55a and the recovered address; false reverts with 'Invalid discount signature'. Under EIP-8151 an account with real code recovers nothing, so a signer that moved to real code fails the role test. grantRole needs the role admin's role, here role 0x00 (getRoleAdmin), which owner() 0x914b..35b3 holds at the block; revokeRole is the matching setter. Other roles and other signature paths (an order party's own signature in a different function, which names the order's seller or buyer) are not covered by this card.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector (0x1626ba7e absent).
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (the opcode before the call is GAS), so not PQ-14.
- Ruled out: a direct call that replaces the signature: the role holder only signs; no function lets it do the same act by calling.
- Ruled out: another signature path (an order party's own signature, checked in a different function against the order's seller or buyer): it is a different issue and not covered here; the reader may open a row for it.
- Ruled out: the proxy admin (0xeb5e...05e6) can upgrade the implementation; that is a separate path and not needed to rotate the role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
