---
id: onregistrarcontroller-37f75495-rotate-signer-before-migrating
format: 2
title: Name registrations stop if the registrar's signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account moves to real code; the admin can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  name: ONRegistrarController
  code: bytecode
  code_url: https://etherscan.io/address/0x37f754953f7f22f9baf5c23a72d62db0afd397d0#code
  proxy_of: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  copies: 2
  family: 9ad9e780c67726d5768221141d9d263a
  upgradeable: 'yes'
  admin: '0x174c03cb5287471f7766b3904328489e644606a9'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signing role to a new key and revoke the old one before the signing key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: sigcheck
  bytecode: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  has: 611c086000805160206130ae83398151915282610ab2565b6111995760405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e6174757265
  says: after recovery the code checks hasRole of the role copied from offset 0x30ae for the signer, else reverts
    with invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: SIGN_ROLE()(bytes32)
  is: '0xfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d'
  says: the signing role id, the 32 bytes the check copies from the code
  for:
  - evidence-1
  - what
- id: rolebytes
  bytecode: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  has: fbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d
  says: the signing role id is stored in the code
  for:
  - notes
- id: count
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d'
  is: 1
  says: the signing role has one member
  for:
  - evidence-2
- id: member
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d'
  - 0
  is: '0x158a2aa3f1482ec06a568355609f5e31d7f8fd33'
  says: the signing key
  for:
  - evidence-2
- id: membercode
  code: '0x158a2aa3f1482ec06a568355609f5e31d7f8fd33'
  is: empty
  says: the signing key's account has no code
  for:
  - evidence-2
- id: roleadmin
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role manages the signing role
  for:
  - action
  - justification
- id: admin
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x5cc4fc1c19cbf3447b8c30e178898b7a2c4b00dc'
  says: the account holding the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x5cc4fc1c19cbf3447b8c30e178898b7a2c4b00dc'
  min: 93
  says: the admin account has sent transactions
  for:
  - notes
- id: grant
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  data: '0x2f2ff15dfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5cc4fc1c19cbf3447b8c30e178898b7a2c4b00dc'
  is: 0x
  says: the admin can grant the signing role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  data: '0xd547741ffbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d000000000000000000000000158a2aa3f1482ec06a568355609f5e31d7f8fd33'
  from: '0x5cc4fc1c19cbf3447b8c30e178898b7a2c4b00dc'
  is: 0x
  says: the admin can revoke the signing role from the current key
  for:
  - action
  - evidence-2
- id: grantother
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  data: '0x2f2ff15dfbd6b3ad612c81ecfcef77ba888ef41173779a71e0dbe944f953d7c64fd9dc5d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0f1fbc24e347c2796aee95bcf4790460f5401510'
  reverts_with: is missing role
  says: an account without the admin role cannot grant it
  for:
  - notes
- id: withdraw
  bytecode: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  has: 5b60008051602061308e83398151915261076f81611089565b4782111561078f5760405162461bcd60e51b81526004016105fc906128fd565b6040516000903390849083
  says: withdraw checks the role copied from offset 0x308e and sends ETH up to the balance to the caller
  for:
  - whose
- id: wmember
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec'
  - 0
  is: '0x0f1fbc24e347c2796aee95bcf4790460f5401510'
  says: the account holding the withdraw role
  for:
  - whose
- id: nol1271
  selector: '0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: vname
  call: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  fn: VERSION_NAME()(string)
  is: ONRegistrarController
  says: the contract names itself ONRegistrarController
  for:
  - name
- id: tx
  tx: '0xaa669f7d6860b7ba26def1b2d180fc013f2c201f6b49d98f73d688f7f924a05c'
  to: '0x37f754953f7f22f9baf5c23a72d62db0afd397d0'
  ok: true
  says: a signed registration (register, 0xd4380353) succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37f75495, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the ONRegistrarController proxy
    registers names only with an ECDSA signature from the single holder of its signing role (no code); the admin,
    a live account, can grant the role to a new key and revoke the old one. whose operator (withdrawals go to the
    withdraw role). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: every registration path recovers the signer with ECDSA and requires the signing role, the role has one member without code, and the live admin can grant and revoke it. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "b06a6a08286467a06c46109eb6e34ef3ee7b457ab5be7e46eedd3ad63323abda"
related: []
---

## What happens

This registrar controller registers a name when the request carries an ECDSA signature from a key that holds its signing role. If that key's account moves to real code, registrations fail until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x3b81d9d8f387967b617a8b5c8d9a83b56cf1a14d#code) recovers the signer with ECDSA and reverts with "invalid signature" unless it holds the signing role.
- The signing role has one [member](https://etherscan.io/address/0x158a2aa3f1482ec06a568355609f5e31d7f8fd33), an account without code; the admin can grant the role and revoke it.
- A [registration](https://etherscan.io/tx/0xaa669f7d6860b7ba26def1b2d180fc013f2c201f6b49d98f73d688f7f924a05c) through the signed path succeeded.

## Reviewer notes

### Mechanism

Proxy 0x37f7…97d0 (EIP-1967, ProxyAdmin 0x174c…06a9 owned by 0x5cc4…00dc) runs unverified implementation 0x3b81…a14d, read from disassembly. The three payable register functions (0x117ee40d, 0x780af3fb, 0xd4380353) decode the request through internal routines at 0x11a0 and 0x15d2, which call the check at 0x1b73: it hashes the request under an EIP-712 domain, recovers the signer with the ecrecover precompile (staticcall to address 1 with all remaining gas, at 0x23d6), and requires hasRole(SIGN_ROLE, signer) or reverts "invalid signature" (0x1bf1-0x1c39; SIGN_ROLE is copied from the code at offset 0x30ae). SIGN_ROLE has one member, 0x158a…fd33, with no code and nonce 0: an off-chain signing key. The role's admin is DEFAULT_ADMIN_ROLE, held by EOA 0x5cc4…00dc (nonce 93), whose grantRole and revokeRole calls on SIGN_ROLE succeed at the block. Payments collect in the contract; withdraw and withdrawToken (WITHDRAW_ROLE, held by EOA 0x0f1f…1510) send ETH or tokens to the caller, so the funds are the operator's. At the block it holds about 0.00009 ETH and 0.99 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final isValidSignature selector is absent from the implementation.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL at 0x23d5).
- Ruled out: a direct registration without a signature: the other state-changing functions are role management, withdrawals and 0x0eb9368f, a WITHDRAW_ROLE-only token swap.
- Ruled out: an unused implementation: this row is the proxy, initialized, with 215 recoveries up to block 24,636,984 all returning the current signer; no transaction called it in the 90 days to the block, per the study's data.
- Ruled out: copies: the code family counts 2 addresses; the other copy was not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
