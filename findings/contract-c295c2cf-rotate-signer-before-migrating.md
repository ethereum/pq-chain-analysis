---
id: contract-c295c2cf-rotate-signer-before-migrating
format: 2
title: Oxide name registry's domain owner key must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the domain owner key moves to real code; the contract owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  name: NameRegistry
  code: verified
  code_url: https://etherscan.io/address/0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6#code
  copies: 5
  family: 301e717e3ead24a0657f5f64bc8ebfc4
  upgradeable: 'no'
  admin: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the domain owner with updateDomainOwner before that key's account moves to real code.
evidence_level: source
checks:
- id: src-sigcheck
  source: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  file: src/periphery/NameRegistry.sol
  lines:
  - 103
  - 105
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), domainAuth.signature) != domainOwner) { revert Errors.NameRegistry__InvalidDomainSignature(); }
  says: the code recovers the signer with ECDSA and reverts unless it equals the stored domain owner
  for:
  - evidence-1
  - justification
  - what
- id: domain-owner
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: domainOwner()(address)
  is: '0x078987244486FF338f74db48530AFBd3abA60fD5'
  says: the stored domain owner at the block
  for:
  - what
- id: no-1271
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: src-rotate
  source: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  file: src/periphery/NameRegistry.sol
  lines:
  - 39
  - 42
  has: function updateDomainOwner(address newDomainOwner) external onlyOwner { emit DomainOwnerUpdated(domainOwner, newDomainOwner); domainOwner = newDomainOwner; }
  says: updateDomainOwner is owner-only and writes the stored domain owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: owner()(address)
  is: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  min: 673
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: src-controller-gate
  source: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  file: src/periphery/NameRegistry.sol
  lines:
  - 34
  - 35
  has: require(msg.sender == registrationController, Errors.NameRegistry__CallerNotRegistrationController(msg.sender));
  says: the signed functions require the caller to be the registration controller
  for:
  - what
- id: controller-unset
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: registrationController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no registration controller is set at the block
  for:
  - what
- id: src-set-controller
  source: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  file: src/periphery/NameRegistry.sol
  line: 56
  has: function updateRegistrationController(address controller) external onlyOwner {
  says: an owner-only function sets the registration controller
  for:
  - evidence-2
  - what
- id: src-zero-owner
  source: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  file: src/periphery/NameRegistry.sol
  line: 97
  has: if (domainOwner != address(0)) {
  says: a zero domain owner would switch the signature check off; the stored one is non-zero
  for:
  - notes
- id: name
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Oxide NameRegistry
  - '1'
  - 1
  - '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it Oxide NameRegistry
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c295c2cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Oxide name registry (unverified): claims and changes need the stored domain owner''s ECDSA signature;
    the owner can replace it with updateDomainOwner. Closed today (no controller set), reopenable by the owner.
    PQ-17 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode (decompiled lead) shows ecrecover compared to the stored domain owner, no 1271; the owner, a live code-less account, can call updateDomainOwner. Closed today with a setter for the controller, stated as such. PQ-17 INFORMATIONAL fits."
  claims: "af106365d05e46e01d681ba7f289705aff939eb6b1ed1345b060759d85df9eae"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the verified source recovers with ECDSA.recover against the stored domain owner, the owner key is live and can rotate it, and the closed controller gate is read on chain."
  claims: "78b066d39e1003737f6a66ae2168923547c37b15896700c1e97d102d2f594423"
related: []
---

## What happens

This Oxide name registry lets names be claimed or changed only with a signature from its stored domain owner. If that key's account moves to real code, the check fails; an EIP-7702 delegation keeps working. Claims are closed today: no registration controller is set; the owner can set one.

## Evidence

- The [contract's verified source](https://etherscan.io/address/0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6#code) recovers the signer with ECDSA and reverts unless it equals the stored domain owner.
- The [owner](https://etherscan.io/address/0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601) can replace the domain owner and set the registration controller.

## Reviewer notes

### Mechanism

The signed functions claimName (lines 62-76) and changeName (lines 78-94) sit behind onlyRegistrationController (lines 34-37). Their shared _consumeDomainAuth (lines 96-109) runs only when the domain owner is not zero (line 97): it checks the deadline and the nonce, recovers the signer with ECDSA.recover and reverts unless it equals the stored domain owner (lines 103-105); on success it marks the nonce used and the caller writes the name. updateDomainOwner (lines 39-42) and updateRegistrationController (lines 56-60) are owner-only. At the block the controller is zero, so no call reaches the signature check; the owner EOA (nonce 673) can set a controller and reopen it, and could also set the domain owner to zero, which switches the signature check off (line 97; updateDomainOwner has no zero guard).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a domain owner with code: the ERC-1271 selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin (ECDSA.sol line 190), which compiles to the all-remaining-gas staticcall to address 1 seen in the bytecode.
- Ruled out: the copy 0xa9863b8f573d62377d987ccb9af6e0000f99d14a runs the same code with its own state (another domain owner and a set controller); its replay is about that address, not this one, and is not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
