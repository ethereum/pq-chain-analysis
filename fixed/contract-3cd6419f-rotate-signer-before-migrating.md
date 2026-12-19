---
id: contract-3cd6419f-rotate-signer-before-migrating
format: 2
title: Vault's signatures stop counting if its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner moves its account to real code; the owner can hand ownership to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  code: bytecode
  code_url: https://etherscan.io/address/0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640#code
  copies: 3
  family: da47f798bb55a4fa2116f20b3de332ef
  upgradeable: 'no'
  admin: '0xec980cacfc723965cad983a30ccbe572478b2d9a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that keeps signing before the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b6001546001600160a01b03838116911614806105d15750600454600160a01b900460ff1680156105d157506004546001600160a01b038381169116145b156105e85750630b135d3f60e11b91506105f6905056
  says: the recovered address must equal slot 1 (owner), or slot 4's address (manager) when slot 4's flag byte is
    set, to return 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b60008082516041036110a25760208301516040840151606085015160001a6110968782858561151e565b945094505050506110d356
  says: a 65-byte signature is split into r, s and v and recovered with ECDSA (OpenZeppelin tryRecover)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile at address 1 with all remaining gas
  for:
  - what
- id: config
  call: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  data: '0x79502c55'
  is: '0x00000000000000000000000066e5958ab7511e01f1723471405de366bf21ec9f000000000000000000000000d441d35227626b14256b29ebebaae9a60298c7d40000000000000000000000003f57268f07c36af1e707aaca94a370072e8ef0010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the getter returns slots 2, 3 and 4: the manager is 0x3f57...f001 and the manager-signature flag is false'
  for:
  - what
- id: owner
  call: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  fn: owner()(address)
  is: '0xec980cacfc723965cad983a30ccbe572478b2d9a'
  says: the owner whose signature the vault accepts
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xec980cacfc723965cad983a30ccbe572478b2d9a'
  is: empty
  says: the owner is an account without code, so it signs today
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xec980cacfc723965cad983a30ccbe572478b2d9a'
  is: 5
  says: the owner key has sent transactions
  for:
  - action
- id: xfer
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b6001546001600160a01b03163314610ffb57
  says: transferOwnership first requires the caller to be the owner in slot 1
  for:
  - action
  - evidence-2
  - justification
- id: xfer-store
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b600180546001600160a01b038381166001600160a01b031983168117909355
  says: the ownership transfer writes the new owner into slot 1
  for:
  - evidence-2
- id: sel-xfer
  selector: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
- id: mgr-set
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b6001546001600160a01b031633146106275760405162461bcd60e51b815260040161040590611e07565b600480546001600160a01b0319166001600160a01b038316908117909155
  says: assignManager is owner-only and writes the manager into slot 4
  for:
  - what
- id: flag-set
  bytecode: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  has: 5b6001546001600160a01b03163314610b305760405162461bcd60e51b815260040161040590611e07565b60048054821515600160a01b0260ff60a01b19909116179055
  says: setAllowManagerSignature is owner-only and writes the flag byte of slot 4
  for:
  - what
- id: owner-not-manager
  call: '0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640'
  data: '0xa6afeb42000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xec980cacfc723965cad983a30ccbe572478b2d9a'
  reverts_with: '0x06429774'
  says: the manager's call function reverts with CallerIsNotManager when the owner calls it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3cd6419f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault: isValidSignature recovers with OpenZeppelin 4.x ECDSA.tryRecover and accepts
    the owner (or the manager when a flag allows; off at the block), never asking a signer with code; the owner,
    a plain account, can transferOwnership. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode).
    Refuter agrees; verify_card accepted. Open: who asks the vault for signatures and what they authorise.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the ECDSA signer with the owner, manager flag off (sel1271, compare, recover, flag-set); owner, a plain account, can transferOwnership (owner-eoa, xfer)"
  claims: "6f0550faeed8ab4d5cc46919a8ce6b4803aa25018d619a59c52d81fef82e7f96"
related: []
---

## What happens

This vault answers ERC-1271 checks by recovering the signer with ECDSA and accepting its owner, or its manager when allowed; manager signatures are off at this block. Once the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640#code) compares the ECDSA signer with the owner and, if a flag is set, the manager; it never asks a signer with code.
- [transferOwnership](https://etherscan.io/address/0x3cd6419ffebf989b9bcee7bd7a7cc8ab689e5640#code) lets the owner, an account without code, hand the vault to a new key.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. isValidSignature(bytes32,bytes) (selector 0x1626ba7e) runs OpenZeppelin 4.x ECDSA.tryRecover on the hash as given (65-byte and 64-byte signatures, s and v bounds), calling the precompile with all remaining gas. On a recovery error it returns 0xffffffff. Otherwise it returns 0x1626ba7e when the recovered address equals slot 1 (owner) or when bit 160 of slot 4 is set (allowManagerSignature) and the address equals the low 20 bytes of slot 4 (manager); else 0xffffffff. transferOwnership (Ownable, single step, owner-only) writes slot 1; assignManager and setAllowManagerSignature (owner-only) write slot 4. At the block the owner 0xec98...2d9a has no code and nonce 5; the manager 0x3f57...f001 has no code, and the manager flag is false, so only the owner's signature counts today.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature only compares recovered addresses with storage, with no call to the signer.
- Ruled out: a fixed gas amount: the recovery call passes GAS to the precompile, so nothing breaks at activation with nobody migrating.
- Ruled out: a direct path for the owner (signed-shortcut pattern): the owner-only functions read (transferOwnership, assignManager, setAllowManagerSignature) only set roles, and the manager's call function reverts with CallerIsNotManager when the owner calls it.
- Ruled out: a signature re-checked later: the vault answers at the moment another contract asks, with nothing stored.
- Ruled out: dormancy: the owner is set and has no code, and the check has no pause or flag of its own; the manager path is off until the owner enables it.

### Questions

- Which contracts ask this vault for signatures, and what an owner signature authorises there, is not established: no transaction to it was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
