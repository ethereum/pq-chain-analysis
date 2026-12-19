---
id: gctransferexecutionrouter-1bab950f-rotate-signer-before-migrating
format: 2
title: The route signer's key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the route signer's account takes real code; the admin can grant a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  name: GcTransferExecutionRouter
  code: bytecode
  code_url: https://etherscan.io/address/0x1bab950f51ca0b11b73e29b197df247e23ea7fdc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Grant a new key the route signer role and revoke the old one before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - GcTransferExecutionRouter
  - '1'
  - 1
  - '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it GcTransferExecutionRouter at this address
  for:
  - name
- id: ecrecover-all-gas
  bytecode: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  has: 60015afa
  says: the code's single ecrecover call forwards all remaining gas
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check exists for a signer that is a contract
  for:
  - notes
- id: signer-role
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  - '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: true
  says: the route signer role is held by 0x9d7ed470…ee64 at the block
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the route signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - what
- id: admin-role
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: true
  says: the admin role is held by 0x1bbe7309…7d85 at the block
  for:
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  min: 1
  says: the admin account has sent transactions and is live
  for:
  - what
- id: grant-ok
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: grantRole(bytes32,address)()
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  - '0x3759d686ddb684914ad35e125805334477225839'
  from: '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: 0x
  says: the admin can grant the route signer role to a new key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke-ok
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  - '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  from: '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: 0x
  says: the admin can revoke the current signer's role
  for:
  - action
  - evidence-3
  - what
- id: refused
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  data: '0xa53f09e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001bab950f51ca0b11b73e29b197df247e23ea7fdc0000000000000000000000000000000000000000000000000000000000000a110000000000000000000000000000000000000000000000000000000000000b0b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000083b09ed10fc779322022175cbbda0d0e2e384fc4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000411861f16d4218bdd52c3da774c1b51e1bffd6c6224e23b0cef19cf5ba783df7524710be142e3b595ce69f6f06fc09910cde74a42799e8ec520a554ce38fdb29a71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000a11'
  reverts_with: '0x8baa579f'
  says: a valid signature from an address without the role is refused as invalid
  for:
  - evidence-1
  - what
- id: past-role
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  data: '0xa53f09e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001bab950f51ca0b11b73e29b197df247e23ea7fdc0000000000000000000000000000000000000000000000000000000000000a110000000000000000000000000000000000000000000000000000000000000b0b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000083b09ed10fc779322022175cbbda0d0e2e384fc4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000411861f16d4218bdd52c3da774c1b51e1bffd6c6224e23b0cef19cf5ba783df7524710be142e3b595ce69f6f06fc09910cde74a42799e8ec520a554ce38fdb29a71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000a11'
  override:
    '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc':
      stateDiff:
        '0x685361468e10ce72ffb361cad6b50a963994eabdfccc0dddffef48099fcf0c71': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x677606af'
  says: with the role granted, the same signature passes the role check and stops at the amount check
  for:
  - what
- id: signer-code
  code: '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: empty
  says: the route signer key has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: 0
  says: the route signer key has never sent a transaction
  for:
  - evidence-2
- id: paused
  call: '0x1bab950f51ca0b11b73e29b197df247e23ea7fdc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bab950f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The router executes a caller''s transfer only when the signature recovers to an account holding ROUTE_SIGNER_ROLE;
    the current route signer 0x9d7ed470... has no code, and grantRole and revokeRole from the admin key 0x1bbe...
    write the same role slot. INFORMATIONAL, PQ-17: nothing fails unless that signer''s account takes real code,
    and the admin can grant the role to a new key first. Candidate: the code is unverified and the card rests on
    calls, bytecode and a role override. Only five transactions, all configuration, so the path is open but unused;
    the card claims neither use nor dormancy. Refuter agreed, reproducing the refused/past-role pair.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code recovers the signer and looks up the route-signer role for that address; without the role the call reverts. The role is held by 0x9d7ed470..., an account with no code, and the admin 0x1BBe...7D85 can grant and revoke it. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "94ba5805450f6d4e75bac4c3994e66557b6d124c823ba17474bb0d1b919636ab"
related: []
---

## What happens

The contract forwards a caller's transfer when a route signer's signature checks out. The route signer is a key stored in a role the contract's admin can grant and revoke. If its account takes real code, its signatures no longer recover, so its routes fail until a new key is granted.

## Evidence

- [The code](https://etherscan.io/address/0x1bab950f51ca0b11b73e29b197df247e23ea7fdc#code) recovers the signer and looks up the route signer role for that address; without the role the call reverts.
- The role is held by [0x9d7ed470…ee64](https://etherscan.io/address/0x9d7ed470d3573d1e7e9d795be447d9881b19ee64), a key with no code and no transactions.
- [0x1BBe…7D85](https://etherscan.io/address/0x1BBe7309c1299BCb9E03c67e2C631547d8367D85) holds the admin role; granting a new signer and revoking the old one from it both succeed.

## Reviewer notes

### Mechanism

The signed entry point (selector 0xa53f09e0) checks that the caller is the route's sender, that the chain id and verifying contract match and that the nonce is unused, then hashes the route as EIP-712 typed data (domain name GcTransferExecutionRouter, version 1, chain id 1, this address) and calls ECDSA.recover, the code's only ecrecover, with all remaining gas. The recovered address is looked up in _roles[ROUTE_SIGNER_ROLE].members (storage slot 0, role hash 0xc7f265dd…e5d1ca); a zero entry reverts InvalidSignature (0x8baa579f). That role's admin role is DEFAULT_ADMIN_ROLE (0x00), held by 0x1bbe7309…7d85: grantRole and revokeRole from that address succeed, from any other address they revert AccessControlUnauthorizedAccount (0xe2517d3f). The same signed call with the membership set in a state override passes the signature check and stops at the next one (0x677606af), so the role membership is what the signature is compared with. paused() is false and the role is held, so the path is open. No ERC-1271 call exists, so a signer contract cannot be asked instead.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount (PQ-14): the ecrecover call forwards all remaining gas (PUSH1 0x01 GAS STATICCALL, the only such sequence in the code), so no gas budget is set in code.
- Ruled out: A signature another party holds and acts on later (PQ-15): the signature is checked in the same call that uses it.
- Ruled out: A signed shortcut beside a direct call (PQ-19): the route signer has no direct call that does the same act; the transfer needs its signature.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e or 0x20c13b0b) in the runtime code, so a signer account with real code cannot be asked through it.
- Ruled out: The path closed: paused() is false, the route signer role is held, and the contract's allowed tokens (WETH, USDC) and platforms are set; nothing closes it.
- Ruled out: A signer with real code today: 0x9d7ed470…ee64 has no code at the block, so the path works today.
- Ruled out: Whether any route has ever executed through this address: I read no event logs for it, so the card does not claim it is in use or unused.
- Ruled out: Other copies: the dossier lists one address for this code and no proxy, so this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
