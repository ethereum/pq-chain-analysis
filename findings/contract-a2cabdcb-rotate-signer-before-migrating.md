---
id: contract-a2cabdcb-rotate-signer-before-migrating
format: 2
title: Route-signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the role admin can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2cabdcb8c76f545759f225ff4f80708f491282a#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Grant the route-signer role to a new key and revoke the old key before that key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  has: 60015afa15610bde575f5160016001
  says: the code staticcalls address 1 (ecrecover) with all gas and reads the address back
  for:
  - evidence-1
  - justification
  - what
- id: eip712
  bytecode: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  has: 61190160f01b
  says: the EIP-712 digest prefix 0x1901 is built
  for:
  - what
- id: roleslot
  bytecode: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  has: 7f2bf1fbd0478d3a18825ac9ec4dbc6bf5674a5c2b587a13e6738677fab8119adf
  says: the role-membership slot of ROUTE_SIGNER_ROLE is the lookup after recovery
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  - '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: true
  says: one address holds the route-signer role
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the role's admin is the default admin role
  for:
  - action
  - justification
- id: grant
  selector: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  fn: grantRole(bytes32,address)
  says: grantRole exists
  for:
  - action
  - justification
- id: dadmin
  call: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: true
  says: one address holds the default admin role
  for:
  - action
  - justification
- id: revoke
  selector: '0xa2cabdcb8c76f545759f225ff4f80708f491282a'
  fn: revokeRole(bytes32,address)
  says: revokeRole exists
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Route-signing key must be rotated before its account takes real code. PQ-17 INFORMATIONAL (a
    migration notice), was LOW. Filed as candidate. The refuter answered unsure (an unverified router: bytecode
    could not show whether a direct unsigned call exists or what six library delegatecalls do); the card claims
    neither; a reviewer accepted.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover (all gas), EIP-712 prefix and the ROUTE_SIGNER_ROLE slot; hasRole, getRoleAdmin and grant/revokeRole back a replaceable signer, which fits PQ-17."
  claims: "dc8aa40e7f953a5ec24ded228b0112dba459de360a6dbe57164d1ba0f1ea5d11"
related: []
---

## What happens

This contract recovers an ECDSA signature over an EIP-712 message and checks that the signer holds the route-signer role. A signer whose account takes real code stops matching; an EIP-7702 delegation keeps working.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0xa2cabdcb8c76f545759f225ff4f80708f491282a#code) calls ecrecover, then reads the role membership of the recovered address.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. The EIP-712 digest (0x1901 prefix) is recovered with a staticcall to address 1 giving all gas; the recovered address is looked up in the role-membership mapping of ROUTE_SIGNER_ROLE (slot keccak(role,0) = 2bf1fbd0...). One address holds the role at the block, an EOA with nonce 0. The role admin is DEFAULT_ADMIN_ROLE, held by an EOA, which can call grantRole and revokeRole.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, so a signer with real code is not asked.
- Ruled out: Fixed gas: the recovery passes all gas, so no PQ-14 card.
- Ruled out: I did not read what the contract holds or its rescue and sweep functions, so the card says nothing about holdings.
- Ruled out: Six delegatecalls to library addresses were not read.
- Ruled out: Who holds the keys and which team runs this is unknown (project left empty).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
