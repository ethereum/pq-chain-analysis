---
id: contract-8f49ded5-rotate-signer-before-migrating
format: 2
title: Signed requests stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the admin can grant the signer role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f49ded5493257287b5e3b353b33c6d71a7c09e0#code
  proxy_of: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8ee4a38e48af212c7a6cdde226d4e8ee174df88e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: '600186828585604051'
  says: the signature routine pushes the ecrecover precompile address and calls it
  for:
  - evidence-1
  - what
- id: rolecmp
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 7fc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495826117c956
  says: the recovered address is passed with the signer role to the internal hasRole
  for:
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: '61075833'
  says: the signed hash is built with the caller's address (CALLER)
  for:
  - what
- id: no1271
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: signer-has
  call: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  - '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: 'true'
  says: 0x4c18d1af holds the signer role
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-2
  - what
- id: exec-has
  call: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9fcfe18f00d66963b8821a1c72c59f3dbc3c45fb2df2f5245c93cde6b24e4f69'
  - '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: 'true'
  says: the same key holds the executor role
  for:
  - what
- id: exec-tx
  tx: '0xc0beb14724bb8b20844e7a7e501915991d5f7aefa9559582f1bec70574671c9e'
  to: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  ok: true
  says: the key calls the executor function directly, without a signature
  for:
  - what
- id: roleadmin
  call: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - evidence-3
  - justification
- id: admin-has
  call: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x626e17fa84d61413307c2f942e2ace7128c2a2e2'
  is: 'true'
  says: 0x626e17fa holds the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: grant
  selector: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  selector: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: revokeRole(bytes32,address)
  says: the implementation has revokeRole
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-8f49ded5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; BRRR minter proxy accepts signed requests only from a signer-role
    holder (EOA 0x4c18d1af); the live admin 0x626e17fa can rotate it. Live, mintEnabled. Bytecode, candidate with
    open questions on other role holders. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode signed requests recover and check signer role (EOA holder), admin rotates; live, mintEnabled; candidate"
  claims: "68efaf2c767eae358bfdf762da354228e31be1cdf3080d0cc79e9b7fed250664"
related: []
---

## What happens

This proxy accepts a signed request from its caller when ECDSA recovers an address holding its signer role; an EOA holds that role. If that account takes real code, these requests fail; an EIP-7702 delegation keeps working, and so do the key's direct executor calls.

## Evidence

- The [implementation code](https://etherscan.io/address/0x0a180cf0b2feccd7520867128a6f4ce5bed9c487#code) recovers the signer with ECDSA and requires the signer role; it has no ERC-1271 path.
- The [signer key](https://etherscan.io/address/0x4c18d1af4261dbb9e497e3dd883024e5eb51272b) holds the signer role and has no code.
- The [admin key](https://etherscan.io/address/0x626e17fa84d61413307c2f942e2ace7128c2a2e2) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified implementation 0x0a180cf0. Its signature routine at pc 0x31d1 requires a 65-byte signature, splits r, s, v and calls the ecrecover precompile with all remaining gas. Both callers (pc 0x27a7, 0x30be) pass the recovered address with role 0xc1a83095... (getter 0x43e0b1a5) to the internal hasRole at pc 0x17c9 (OpenZeppelin AccessControl mapping at slot 0x65) and revert 'wrong sig' when it fails, then reject signatures older than the stored timespan ('old sig'). One caller builds the signed hash from msg.sender (pc 0x73e). The admin of the signer role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), held by 0x626e17fa at the block, which is also the owner of the ProxyAdmin 0x8ee4a38e; grantRole and revokeRole are present. The signer 0x4c18d1af also holds role 0x9fcfe18f (getter 0x3283e9b2), which calls function 0x5b6719fe directly without a signature; that key sent such calls up to block 26,200,107.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code.
- Ruled out: a fixed gas amount: the precompile call passes GAS, not a constant (pc 0x3283).
- Ruled out: an unused implementation: this address is the proxy users call; its signer and executor sent transactions to it, the last at block 26,200,107.
- Ruled out: a rated finding: the signature is checked when the request is sent, not later against a party that already acted on it.

### Questions

- Which other addresses hold the signer role (0xc1a83095...) at block 26,438,999? Only the first 2,000 blocks after deployment (23,138,419) were read: one RoleGranted to 0x4c18d1af.
- Are the signed functions in use? The only transactions read (blocks 26,198,108 to 26,200,107) call the executor function 0x5b6719fe, not a signed one.
- Which project runs this contract? The code is unverified; it mints the BRRR token (0x000008759c99...11111), on which this proxy holds MINTER_ROLE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
