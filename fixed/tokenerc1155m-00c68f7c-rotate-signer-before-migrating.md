---
id: tokenerc1155m-00c68f7c-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed mint trusts a minter-role holder, and a role admin can replace that holder.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c68f7c4eb16da4e9fe20db0d22af12e4dba781'
  name: TokenERC1155M
  code: verified
  code_url: https://etherscan.io/address/0xe43af51b5bb0b196328a1f02c5b8722b680fa314#code
  proxy_of: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  copies: 3
  family: 33d95ef0fc3a596459d27457b02e1790
  admin: '0x15d51e51caf5585a40cb965080098bfb68af3336'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke it from the old one before that account moves to real code.
evidence_level: source
checks:
- id: cname
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  line: 47
  has: contract TokenERC1155M is
  says: the contract is named TokenERC1155M
  for:
  - name
- id: mws
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  line: 298
  has: function mintWithSignature(MintRequest calldata _req, bytes calldata _signature)
  says: mintWithSignature takes a mint request and a signature
  for:
  - what
- id: vreq
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  line: 299
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature calls verifyRequest with the request and signature
  for:
  - what
- id: vreq2
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  line: 496
  has: (bool success, address signer) = verify(_req, _signature);
  says: verifyRequest calls verify with the request and signature
  for:
  - what
- id: verify
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  lines:
  - 250
  - 253
  has: hasRole(MINTER_ROLE, signer)
  says: verify requires the recovered signer to hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: contracts/prebuilts-migration/token/TokenERC1155M.sol
  line: 467
  has: .recover(_signature)
  says: the signer is recovered from the signature
  for:
  - evidence-1
  - what
- id: grant
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole requires the role's admin role
  for:
  - action
  - justification
- id: revoke
  source: '0xe43af51b5bb0b196328a1f02c5b8722b680fa314'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole requires the role's admin role
  for:
  - action
  - justification
- id: count
  call: '0x00c68f7c4eb16da4e9fe20db0d22af12e4dba781'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: the minter role has one member read
  for:
  - what
- id: member
  call: '0x00c68f7c4eb16da4e9fe20db0d22af12e4dba781'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x15d51e51CAF5585a40cB965080098Bfb68AF3336'
  says: the first minter-role member
  for:
  - what
- id: sgcode
  code: '0x15d51e51caf5585a40cb965080098bfb68af3336'
  is: delegation
  says: that account's code is an EIP-7702 delegation
  for:
  - what
- id: roleadmin
  call: '0x00c68f7c4eb16da4e9fe20db0d22af12e4dba781'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role reads as the zero role
  for:
  - action
  - justification
- id: admin
  call: '0x00c68f7c4eb16da4e9fe20db0d22af12e4dba781'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x15d51e51caf5585a40cb965080098bfb68af3336'
  is: 'true'
  says: the minter-role holder also holds the zero role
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
- who: r-0x00c68f7c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint trusts a minter-role holder, and a role admin can replace
    that holder.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mintWithSignature\u2192verifyRequest\u2192verify (299, 496) recovers (467) and needs MINTER_ROLE (250-253); one holder read, a 7702 delegation; grant/revoke need role admin, held."
  claims: "cb09ceb05638bc3f822340ef1c21f8f532205d65fdc28da9c002444280a1d99c"
related: []
---

## What happens

mintWithSignature mints when a request is signed by an account that holds the minter role. The one minter-role holder read is an account whose code is an EIP-7702 delegation.

## Evidence

- [verify](https://etherscan.io/address/0xe43af51b5bb0b196328a1f02c5b8722b680fa314#code) recovers the signer and requires the minter role.

## Reviewer notes

### Mechanism

mintWithSignature (mws) calls verifyRequest (vreq), which calls verify (vreq2, verify); verify recovers the signer (recover) and checks hasRole for the minter role. The role member count (count) reads 1 and getRoleMember (member) returns the holder; its code (sgcode) is read. grantRole and revokeRole (grant, revoke) require the role admin, which reads as the zero role (roleadmin) that the holder also has (admin).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
