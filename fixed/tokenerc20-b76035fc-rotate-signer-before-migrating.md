---
id: tokenerc20-b76035fc-rotate-signer-before-migrating
format: 2
title: Mint signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the minter moves to real code; an admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xae5be6d490c47c7417e91b7911d3a0ce3553438d#code
  proxy_of: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  copies: 235
  family: a066538d4017d2c47d252267ffdc3730
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before moving the current minter's account to
  real code.
evidence_level: source
checks:
- id: verify
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: contracts/token/TokenERC20.sol
  lines:
  - 171
  - 174
  has: hasRole(MINTER_ROLE, signer)
  says: verify accepts a request whose recovered signer holds the minter role and whose uid is unused
  for:
  - evidence-1
  - what
- id: recover
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: contracts/token/TokenERC20.sol
  line: 260
  has: _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature)
  says: the signer is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: contracts/token/TokenERC20.sol
  lines:
  - 242
  - 256
  has: request expired
  says: the signed path checks a validity window, a recipient, a quantity and marks the uid used
  for:
  - notes
- id: grant
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: granting a role needs the role's admin role
  for:
  - action
  - justification
- id: revoke
  source: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revoking a role needs the role's admin role
  for:
  - action
- id: no-1271
  bytecode: '0xae5be6d490c47c7417e91b7911d3a0ce3553438d'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: minter-admin
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - notes
- id: minter-count
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds the minter role
  for:
  - what
- id: minter-has
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x68cc06f70afe62c4da593520b64e3bdf330a61c4'
  is: true
  says: 0x68cc06f70afe62c4da593520b64e3bdf330a61c4 holds the minter role
  for:
  - action
  - what
- id: admin-has
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x68cc06f70afe62c4da593520b64e3bdf330a61c4'
  is: true
  says: the same account holds the default admin role
  for:
  - action
  - justification
- id: minter-nocode
  code: '0x68cc06f70afe62c4da593520b64e3bdf330a61c4'
  is: empty
  says: the minter account has no code
  for:
  - what
- id: admin-count
  call: '0xb76035fca16a4c868332860af67b2ef0e9a39226'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the default admin role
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
- who: r-0xb76035fc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the contract accepts only mint requests signed by the minter key, which
    its admin can replace before the minter moves to real code; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: ECDSA recover + hasRole(MINTER) (source lines 171-174, 260), one minter (count 1) with no code, and one default admin (admin-count 1) who is the minter."
  claims: "047fa79cab948bd68e44f421d4d47fb0a057738d355fd6bd2a7c31e80e66e4fa"
related: []
---

## What happens

A mint request signed with ECDSA by a holder of the minter role is accepted. The one minter reads as an account without code, so a move to real code ends signed mints.

## Evidence

- [verify](https://etherscan.io/address/0xae5be6d490c47c7417e91b7911d3a0ce3553438d#code) recovers the signer with ECDSA and requires it to hold the minter role.

## Reviewer notes

### Mechanism

verify (check verify) recovers the request signer with ECDSA (recover) and tests hasRole for the minter role. verifyRequest (guards) adds the validity window and the used-uid mark. grantRole and revokeRole need the role's admin role (grant, revoke); the minter role's admin role reads as the default admin role (minter-admin) and one account holds it (admin-count) and it is the minter account (admin-has).

### Checks

- Header facts: this address alone, at block 26,438,999; 235 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation code holds no ERC-1271 selector (no-1271) and the recovery is ECDSA only (recover).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
