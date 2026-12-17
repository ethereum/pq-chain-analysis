---
id: rolemanagerupgradeable-5990c735-rotate-signer-before-migrating
format: 2
title: Signer-role accounts must be replaced before they take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder takes real code; the role's admin can replace holders.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  name: RoleManagerUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x834df052f097c19977bd755d42c4b42b6d918b84#code
  proxy_of: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  copies: 2
  family: 91a6229d0aeea0443ba03362236545ca
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer-role holder through its admin's revokeRole and grantRole before that holder's account takes
  real code.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000834df052f097c19977bd755d42c4b42b6d918b84'
  says: the proxy's implementation slot holds the verified implementation
  for:
  - proxy_of
- id: name
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/RoleManagerUpgradeable.sol
  has: contract RoleManagerUpgradeable is
  says: the implementation's contract declaration
  line: 14
  for:
  - name
- id: verify-hdr
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/SignatureVerifierUpgradeable.sol
  has: function verifyExchange(
  says: the signed-check function header
  line: 49
  for:
  - what
- id: verify-body
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/SignatureVerifierUpgradeable.sol
  has: hasRole(SIGNER_ROLE, recoveredAddress)
  says: the whole function body returns false when a recovered address lacks the signer role
  lines:
  - 49
  - 75
  for:
  - what
- id: recover
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/SignatureVerifierUpgradeable.sol
  has: ECDSAUpgradeable.tryRecover(digest, signs_[i].v, signs_[i].r, signs_[i].s);
  says: each signature is recovered with tryRecover
  line: 59
  for:
  - evidence-1
  - what
- id: role-line
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/SignatureVerifierUpgradeable.sol
  has: if (!hasRole(SIGNER_ROLE, recoveredAddress)) return false;
  says: the recovered address must hold the signer role
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: len-line
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/SignatureVerifierUpgradeable.sol
  has: if (length < _threshHold) return false;
  says: fewer signatures than the threshold return false
  line: 52
  for:
  - what
- id: role-const
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/libraries/Constants.sol
  has: bytes32 constant SIGNER_ROLE = 0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the signer role id
  line: 7
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the implementation's runtime code
  for:
  - notes
- id: thresh
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: threshHold()(uint8)
  is: 1
  says: the threshold the proxy reads
  for:
  - what
- id: count
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 2
  says: the proxy reads two signer-role holders
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - what
- id: m0
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0xe8899aa92587289b48a76dfdf78d1174eb74a8f5'
  says: the first signer-role holder
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  for:
  - evidence-2
  - what
- id: m1
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0xeec5915a21da64a58de1e9a3d7dd7b8bff775cf0'
  says: the second signer-role holder
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 1
  for:
  - evidence-2
  - what
- id: has0
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: hasRole(bytes32,address)(bool)
  is: true
  says: the first holder has the signer role
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xe8899aa92587289b48a76dfdf78d1174eb74a8f5'
  for:
  - what
- id: has1
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: hasRole(bytes32,address)(bool)
  is: true
  says: the second holder has the signer role
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xeec5915a21da64a58de1e9a3d7dd7b8bff775cf0'
  for:
  - what
- id: code0
  code: '0xe8899aa92587289b48a76dfdf78d1174eb74a8f5'
  is: empty
  says: the first holder's account has no code
  for:
  - evidence-2
  - what
- id: code1
  code: '0xeec5915a21da64a58de1e9a3d7dd7b8bff775cf0'
  is: empty
  says: the second holder's account has no code
  for:
  - evidence-2
  - what
- id: nonce0
  nonce: '0xe8899aa92587289b48a76dfdf78d1174eb74a8f5'
  is: 0
  says: the first holder has sent no transaction
  for:
  - what
- id: nonce1
  nonce: '0xeec5915a21da64a58de1e9a3d7dd7b8bff775cf0'
  is: 0
  says: the second holder has sent no transaction
  for:
  - what
- id: members-hdr
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/internal-upgradeable/AccessControlEnumerableUpgradeable.sol
  has: function getRoleMember(bytes32 role, uint256 index)
  says: the holder getter's header
  line: 39
  for:
  - notes
- id: grant-hdr
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  line: 151
  for:
  - action
  - justification
- id: revoke-hdr
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  line: 166
  for:
  - action
  - justification
- id: role-admin
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: getRoleAdmin(bytes32)(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role reads the zero id
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - action
  - justification
- id: default-decl
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: the zero id is the default admin role
  line: 64
  for:
  - notes
- id: admin-hdr
  source: '0x834df052f097c19977bd755d42c4b42b6d918b84'
  file: contracts/RoleManagerUpgradeable.sol
  has: function admin() public view override returns (address)
  says: the admin getter's header
  line: 42
  for:
  - notes
- id: admin
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: admin()(address)
  is: '0x888e8d03b377ca8e81678b5642236a6b1b56f636'
  says: the account admin() reads
  for:
  - action
- id: admin-has
  call: '0x5990c7353ab2db823956c450c110a3f8ae5b6f88'
  fn: hasRole(bytes32,address)(bool)
  is: true
  says: that account holds the default admin role
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x888e8d03b377ca8e81678b5642236a6b1b56f636'
  for:
  - action
  - justification
- id: admin-code
  code: '0x888e8d03b377ca8e81678b5642236a6b1b56f636'
  is: empty
  says: that account has no code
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
- who: r-0x5990c735, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless a holder takes real code; the role''s admin can replace
    holders. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyExchange (SignatureVerifierUpgradeable.sol:59,65) needs SIGNER_ROLE; two code-less holders, threshold 1; grantRole/revokeRole guarded by admin role read held by admin()."
  claims: "d76ab77dd9506bac2281ab08ddef23b5282bfb72f140454f080340b775f25a00"
related: []
---

## What happens

verifyExchange recovers each signature with tryRecover and returns false unless the recovered address holds the signer role. Two accounts hold the role, both with no code and no transaction sent; the threshold reads 1. A holder that takes real code stops counting until the role is changed.

## Evidence

- [verifyExchange](https://etherscan.io/address/0x834df052f097c19977bd755d42c4b42b6d918b84#code) recovers with tryRecover at line 59 and requires the signer role at line 65.
- [The proxy](https://etherscan.io/address/0x5990c7353ab2db823956c450c110a3f8ae5b6f88#code) reads two signer-role holders, both accounts with no code.

## Reviewer notes

### Mechanism

verify-hdr, verify-body, recover, role-line: the function recovers with tryRecover and requires hasRole of the signer role. count, m0, m1, has0, has1: the holders read through the proxy. code0, code1, nonce0, nonce1: both are accounts with no code that sent no transaction. grant-hdr, revoke-hdr, role-admin, default-decl, admin, admin-has: the guard is the role's admin role, the zero id.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271: the final ERC-1271 selector is absent from the implementation's runtime code, and verify-body shows tryRecover then hasRole.

### Questions

- Which contract calls verifyExchange and relies on its result is not read here: the dossier lists no dependents.
- Whether the two holders are the only signers ever accepted is not read; the count read is the holders at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
