---
id: contract-6d0c50e0-rotate-signer-before-migrating
format: 2
title: Withdrawal signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can grant the signer role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a#code
  proxy_of: '0x4457ccc55820cadcd552694df26f41848f79e4b3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 4993
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0x4457ccc55820cadcd552694df26f41848f79e4b3'
  has: '0xabe3a77d'
  says: the implementation's dispatcher has a function at selector 0xabe3a77d, the signed request function
  for:
  - evidence-1
- id: rolecheck
  bytecode: '0x4457ccc55820cadcd552694df26f41848f79e4b3'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7082610ba6565b61155c5760405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e6174757265
  says: the recovered address must hold SIGNER_ROLE, else the call reverts with invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x4457ccc55820cadcd552694df26f41848f79e4b3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the request is hashed as an Ethereum Signed Message, an ECDSA signature
  for:
  - what
- id: count
  call: '0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: one account holds the signer role
  for:
  - what
- id: signer
  call: '0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0xdf716Ec77Ab2CdA8C3A4fa76Ea9dc182D2979b83'
  says: the signer role is held by this account
  for:
  - justification
  - what
- id: signercode
  code: '0xdf716ec77ab2cda8c3a4fa76ea9dc182d2979b83'
  is: empty
  says: the signer is a plain account
  for:
  - what
- id: roleadmin
  call: '0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role grants and revokes the signer role
  for:
  - action
  - justification
- id: admin
  call: '0x6d0c50e0d32faca05c79cdc3cff7ec296ad1603a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x549469C57f336B402565E8aba88dEc437D7c34Df'
  says: an account holds the default admin role
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6d0c50e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-1967 proxy of unverified implementation 0x4457ccc5 (read from bytecode and a decompile):
    a withdrawal pays only when an ECDSA signature recovers the one holder of SIGNER_ROLE, a key account, no ERC-1271,
    all gas; the default admin, a live key account, can grant and revoke the role. Not paused. INFORMATIONAL PQ-17
    (row added at LOW); a candidate on unverified code. The refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed on the node: the signer role check and its revert in the bytecode, one signer with no code, and the default admin role that can grant a new signer. INFORMATIONAL PQ-17 with liveness impact and the action to rotate the key follow the migration-notice rule."
  claims: "dec9cb964cefc5d29027261ba2d6f1b6eb2c72df046609969770e5ea765fd1a0"
related: []
---

## What happens

This contract releases a signed request to its caller only when the signature recovers to the holder of its signer role, one plain account. If that account takes real code, every signed request is refused; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4457ccc55820cadcd552694df26f41848f79e4b3#code) of the implementation reverts with "invalid signature" unless the recovered address holds the signer role.

## Reviewer notes

### Mechanism

Through the ERC-1967 proxy, selector 0xabe3a77d (token, amount, bytes16 request id, signature) is nonReentrant and whenNotPaused, refuses a request id already executed or blocked, builds an Ethereum Signed Message hash over the caller and the request, recovers it (ECDSA library, the ecrecover call forwards all gas), and requires hasRole(SIGNER_ROLE, recovered) else reverts "invalid signature"; it then marks the request executed and transfers to the caller. SIGNER_ROLE has one member, an account with no code; its role admin is DEFAULT_ADMIN_ROLE, held by one account with no code, which can grantRole/revokeRole.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the precompile call is DUP6 GAS STATICCALL, all remaining gas (byte pattern 855afa, once in the code).
- Ruled out: an ERC-1271 path: the only check after recovery is hasRole on the recovered address.
- Ruled out: paused or unset signer: paused() is false and the signer role has one member at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
