---
id: contract-9c637a9b-rotate-signer-before-migrating
format: 2
title: Signing role holders must rotate keys before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a role holder moves to real code; the admin can grant the role to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  code: bytecode
  code_url: https://etherscan.io/address/0x9c637a9b66c533277a75ee0c8fed713e4e4ab176#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd2c366cc94268352c575b611e3e369d75c538'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signing role to a new key and revoke it from any holder's account before that account moves to
  real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  bytecode: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  has: 6001600160a01b03165f9081527ff9c002f57bb53b4d861ae1ef1369a8087d06c8210e4846f897918d0e534663ce602052604090205460ff161561
  says: after recovery, the code turns the signer into a storage slot keccak(signer . role slot) and reverts if
    it is not set
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - justification
  - what
- id: ownerrole
  storage: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  slot: '0x6a83d38eca8cd2f9913ecacdc85cb687c90421258b8a21cf154c9126141864fb'
  is: '0x1'
  says: the owner holds the role the signer needs (slot keccak(owner . keccak(role . 0)))
  for:
  - evidence-2
  - justification
  - what
- id: grant
  selector: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: grantRole(bytes32,address)
  says: grantRole exists
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: revokeRole(bytes32,address)
  says: revokeRole exists
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the signer's role is role 0
  for:
  - action
  - justification
  - what
- id: adminrole
  call: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x09fd2c366cc94268352c575b611e3e369d75c538'
  is: true
  says: the owner holds role 0, the admin of the signer's role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: owner()(address)
  is: '0x09fd2c366cc94268352c575b611e3e369d75c538'
  says: the contract's owner is 0x09fd...
  for:
  - what
- id: ownercode
  code: '0x09fd2c366cc94268352c575b611e3e369d75c538'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x09fd2c366cc94268352c575b611e3e369d75c538'
  is: 17
  says: the owner account has sent 17 transactions
  for:
  - evidence-2
- id: paused
  call: '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c637a9b66c533277a75ee0c8fed713e4e4ab176'
  is: 301695895871012
  says: the contract holds 0.0003 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified role-gated signing contract (function 0x498131d2 builds an EIP-712 digest that includes
    msg.sender, recovers with OpenZeppelin tryRecover, all gas forwarded, and requires the recovered key to hold
    a role; the owner, a plain account, holds the admin role and the signer role and can grantRole/revokeRole; unpaused;
    no ERC-1271 selector; holds about 0.0003 ETH): INFORMATIONAL PQ-17 notice, candidate (unverified). Refuter unsure:
    whose empty and dormancy not stated (same call as on ccdea297: header shows 0 transactions in 90 days), and
    direct-path could not be checked without source; the author''s open questions (other role holders need RoleGranted
    logs; what a successful call gives the caller) stay under Questions on the card.'
related: []
---

## What happens

The contract accepts an ECDSA-signed message from any account holding one of its roles. A holder whose account takes real code stops counting; EIP-7702 delegations keep working. The owner holds the admin role and can grant and revoke it. It is unpaused and holds 0.0003 ETH.

## Evidence

- [The bytecode](https://etherscan.io/address/0x9c637a9b66c533277a75ee0c8fed713e4e4ab176#code) recovers the signer with ecrecover and requires it to hold the role; it never asks the signer's account (no ERC-1271).
- [The owner](https://etherscan.io/address/0x09fd2c366cc94268352c575b611e3e369d75c538) is an account with no code that holds both the admin role and the role the signer needs.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The function with selector 0x498131d2 (payable, five arguments and a bytes signature) is paused-gated, requires a deadline not passed and a one-use number unused, builds an EIP-712 digest that includes msg.sender, and recovers the 65-byte signature with OpenZeppelin-style tryRecover: one STATICCALL to precompile 1 with all gas (the only recovery site). If the recovered address is zero the call reverts (ECDSAInvalidSignature); otherwise the address must hold role 0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122 in the AccessControl table (roles mapping at slot 0, members at keccak(account . keccak(role . 0)) = keccak(account . f9c002f57bb53b4d861ae1ef1369a8087d06c8210e4846f897918d0e534663ce)), else it reverts. Under EIP-8151 a holder whose account has real code recovers as zero, so its messages revert; others still work. grantRole and revokeRole are the standard OpenZeppelin ones: the caller must hold the role's admin, here role 0 (getRoleAdmin = 0), held by the owner, who also holds the signing role. The owner is an account with no code and 17 sent transactions. What a successful call gives the caller (it updates internal per-address balances and emits an event) is not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selector isValidSignature(bytes32,bytes) is absent and the only recovery site does not check the signer's code.
- Ruled out: A second recovery site or a fixed gas amount: the precompile call appears once and is given all gas (GAS opcode), so no fixed-gas issue.
- Ruled out: A proxy, delegatecall or child contract: code has no proxy slots (tool: upgradeable no), the scanner counts 0 delegatecalls, and the account nonce is 1 (it created nothing). One address runs this code (no copies).
- Ruled out: A path that is closed: not paused, and the owner holds the admin role, so the role can still be changed.
- Ruled out: A direct, no-signature route to the same act, or a rated issue beside this notice (fixed gas, sender gas limit): none seen in the bytecode, but not proven absent.
- Ruled out: Dormancy: the study counts 0 calls in the 90 days to the block and the contract holds 0.0003 ETH (about $0.54); the reader decides whether the drop rule for an address that holds nothing and was not called applies.

### Questions

- Who holds role 0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122 besides the owner? Only RoleGranted/RoleRevoked logs show it.
- Was selector 0x498131d2 ever called, and what does a successful call give the caller? The code is unverified and the bytecode does not name it.
- Does the 0.0003 ETH and no call in 90 days put this address under the drop rule of AGENTS.md (nothing held, not called)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
