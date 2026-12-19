---
id: contract-7672466b-rotate-signer-before-migrating
format: 2
title: Signer keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Authorizations stop counting once the signer's account takes real code; the registry owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7672466b988f93ed311ee35d8a33add06f915404'
  code: bytecode
  code_url: https://etherscan.io/address/0x7672466b988f93ed311ee35d8a33add06f915404#code
  copies: 2
  family: f16edbfa32e4446332c8ec2c3e045678
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace any signer key through the registry's owner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x7672466b988f93ed311ee35d8a33add06f915404'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: noerc1271
  selector: '0x7672466b988f93ed311ee35d8a33add06f915404'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - justification
  - what
- id: reg
  bytecode: '0x7672466b988f93ed311ee35d8a33add06f915404'
  has: a702274166088cae6390c76766ff89a84e6d0e84
  says: the registry address is a constant of the code
  for:
  - what
- id: role
  bytecode: '0x7672466b988f93ed311ee35d8a33add06f915404'
  has: 63cd03e43d60e01b
  says: the code calls the registry's role check (selector 0xcd03e43d)
  for:
  - evidence-1
  - what
- id: regowner
  call: '0xa702274166088cae6390c76766ff89a84e6d0e84'
  fn: owner()(address)
  is: '0xbd8de2c2100c62938d4aece7d7922cdeb44409a0'
  says: the registry has a fixed owner
  for:
  - action
  - evidence-2
  - justification
- id: grant
  bytecode: '0xa702274166088cae6390c76766ff89a84e6d0e84'
  has: 7f000000000000000000000000bd8de2c2100c62938d4aece7d7922cdeb44409a06001600160a01b031633036105b9576001600160a01b0316908115801561043f57
  says: the registry's grant function starts with a check that the caller is its owner
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xbd8de2c2100c62938d4aece7d7922cdeb44409a0'
  is: 0
  says: the owner address has sent no transaction at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signer keys must be rotated before their accounts move to real code. This contract accepts a signed
    authorization when the address recovered from its ECDSA signature holds a role in a separate registry contract.
    A signer whose account takes real code stops being recovered, so its authorizations are refused; an EIP-7702
    delegation keeps working. Replace any signer key through the registry''s owner before moving that key''s account
    to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as the
    reader''s notes, none a failing part: direct-path: could not check whether an unsigned path to the same act
    exists; action: omits the registry''s 24h delay and activation step.'
related: []
---

## What happens

This contract accepts a signed authorization when the address recovered from its ECDSA signature holds a role in a separate registry contract. A signer whose account takes real code stops being recovered, so its authorizations are refused; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0x7672466b988f93ed311ee35d8a33add06f915404#code) calls the ecrecover precompile and then asks the registry for a role.
- [The registry](https://etherscan.io/address/0xa702274166088cae6390c76766ff89a84e6d0e84#code) lets its owner grant roles; an address that has sent no transaction owns it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (no source, no decompile). Its only ecrecover is one staticcall to address 1 with all gas, inside an ECDSA tryRecover helper (65-byte signatures, low-s check) that has a single caller. The recovered address goes through the error check and then into a helper that reads the role id from the registry (getter 0xd0e15ba4, value 0x80e0d5d1...) and calls the registry's hasRole(bytes32,address) (selector 0xcd03e43d); a false answer reverts. Nothing between the recovery and that check asks the signer's code. The registry (2,528 bytes) has an immutable owner 0xbd8de2c2...09a0 and a guardian 0xe9c34429...618a. The owner schedules a role grant with a one day delay; a later call to the activation function completes it; the owner or the guardian revokes. The entry functions that reach the recovery are 0x388a0741, 0x40e71067 and 0x00b06160 (static reachability, over-approximate). The owner address has no transactions at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has no isValidSignature selector (0x1626ba7e or 0x20c13b0b), and no code-size branch sits between the recovery and the role check.
- Ruled out: Fixed gas: the recovery forwards all remaining gas, so there is no gas finding.
- Ruled out: Paused registry: paused() on the registry is false at the block.
- Ruled out: The old row named a Maple SyrupRouter. The code has none of its functions; its strings are a Permit2 witness type (SourceAuthorizationV2) with quote, route and payer fields.

### Questions

- Which addresses hold the role 0x80e0d5d171a316247b36ee4416e05afbf13eab996e782bb0c8f651fa3e409b64 in the registry 0xa702274166088cae6390c76766ff89a84e6d0e84 at block 26438999, and are they accounts that could take real code? Needs the registry's role-grant logs.
- The code is unverified. Confirm by decompile or replay that the address recovered from the signature is the one given to the registry's role check, and name the three entry functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
