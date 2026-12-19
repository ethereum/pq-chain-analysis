---
id: contract-bf163165-rotate-signer-before-migrating
format: 2
title: NFT voucher marketplace refuses operators who move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operator moves its account to real code; the admin Safe can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf1631650524b0274ebed78b9dc0548af258840a#code
  proxy_of: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  copies: 1
  upgradeable: 'yes'
  admin: '0x46c2f42df73949ea1446fc2e64c3984dde5b4792'
value:
  usd: 475
  basis: held
activity: {}
impact: liveness
action: Grant OPERATOR_ROLE to a new key and revoke the old one before any operator moves its account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature with a staticcall to address 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 5b80156105aa57506105aa60008051602061496683398151915285610ce5565b80156105c957506105c960008051602061496683398151915283610ce5565b610615
  says: after the maker checks, the code requires two recovered addresses to hold the role stored in its constant,
    else reverts
  for:
  - evidence-1
  - justification
  - what
- id: role-const
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929
  says: the constant the role check reads is OPERATOR_ROLE
  for:
  - evidence-1
  - what
- id: unauth
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 496e76616c6964206f7220756e617574686f72697a656420766f7563686572
  says: the check reverts with 'Invalid or unauthorized voucher'
  for:
  - what
- id: no1271
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xb8953a411ee92566fd2a085955578b514bb5cf77'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: op-role
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: OPERATOR_ROLE()(bytes32)
  is: '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  says: the marketplace names that constant OPERATOR_ROLE
  for:
  - what
- id: op-admin
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: OPERATOR_ROLE is administered by the default admin role
  for:
  - evidence-2
- id: admin-safe
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf43b17a983cc8d6c1e48f780ffea2e2828ebc77d'
  is: true
  says: the Safe 0xf43b17a9 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xf43b17a983cc8d6c1e48f780ffea2e2828ebc77d'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs two owner signatures
  for:
  - action
- id: grant-ok
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: grantRole(bytes32,address)()
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xf43b17a983cc8d6c1e48f780ffea2e2828ebc77d'
  is: 0x
  says: the admin Safe can grant OPERATOR_ROLE to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke-ok
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xf43b17a983cc8d6c1e48f780ffea2e2828ebc77d'
  is: 0x
  says: the admin Safe can revoke OPERATOR_ROLE
  for:
  - action
- id: not-paused
  call: '0xbf1631650524b0274ebed78b9dc0548af258840a'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused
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
- who: r-bf163165, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Niftify marketplace proxy (implementation 0xb8953a41): vouchers need an ECDSA signature from
    an OPERATOR_ROLE holder (current operator 0xaf6e, no code), no ERC-1271; the admin Safe (2 of 5) grants and
    revokes the role. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode near 0x05aa checks makers, then hasRole (0x0ce5, slot 0xcc) with OPERATOR_ROLE from code offset 0x4966; no ERC-1271 selector; the Safe administers the role"
  claims: "96435d06015a6739ea941a50ddf3e25598247cdef1c0f69831433025ec3fa28f"
related: []
---

## What happens

This marketplace settles NFT trades from signed vouchers; each voucher also needs an ECDSA signature from an account holding its operator role. An operator whose account takes real code stops being recognised; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xb8953a411ee92566fd2a085955578b514bb5cf77#code) recovers each voucher signature with ECDSA and requires the operator role.
- The [admin Safe](https://etherscan.io/address/0xf43b17a983cc8d6c1e48f780ffea2e2828ebc77d) holds the role that grants and revokes operators.

## Reviewer notes

### Mechanism

Unverified implementation behind a transparent proxy. The redeem entry point validates two vouchers and a fee voucher. Each voucher's maker signs a merkle root (eth_sign prefix) and a second EIP-712 signature covers the voucher; both go through OpenZeppelin ECDSA tryRecover (staticcall to address 1 with all gas). The code then requires the first recovered address to equal the voucher's maker and both second recovered addresses, and the fee voucher's signer, to pass hasRole(OPERATOR_ROLE, ...) on the roles mapping at slot 0xcc; otherwise it reverts with 'Invalid or unauthorized voucher'. OPERATOR_ROLE's admin is DEFAULT_ADMIN_ROLE, held by a Safe 1.3.0 with threshold 2 of 5, which can call grantRole and revokeRole. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: the makers' own signatures: a maker whose account takes real code loses its signed listings on this marketplace; that is a separate signed-shortcut notice, not this card.

### Questions

- Which accounts hold OPERATOR_ROLE (0x97667070...) at block 26,438,999? Only RoleGranted/RoleRevoked logs of this proxy show it, and whether any is a key at all.
- Is the marketplace still used? No transaction calling it was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
