---
id: versioncontroller-0a392245-rotate-signer-before-migrating
format: 2
title: Bytecode registry auditor keys stop counting once they take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an auditor moves to real code; the live admin can then grant the role to a new key. No
  auditor is set today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  name: VersionController
  code: verified
  code_url: https://etherscan.io/address/0xd99b694ca80800a92ca30ca4e13233c82dee58cf#code
  proxy_of: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  copies: 5
  family: 0c1402e19e6ebd7f862549812051d7bb
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant AUDITOR_ROLE to a new key and revoke the old one before an auditor's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: contracts/VersionController.sol
  line: 360
  has: address author = ECDSA.recover(_hashTypedDataV4(reportHash), _signature);
  says: verifyBytecode recovers the auditor's EIP-712 signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: contracts/VersionController.sol
  line: 362
  has: _checkRole(AUDITOR_ROLE, author);
  says: the recovered address must hold the auditor role
  for:
  - evidence-1
  - justification
  - what
- id: verified
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: contracts/VersionController.sol
  line: 370
  has: if (!auditStatus.verified) auditStatus.verified = true;
  says: an accepted report marks the bytecode as verified
  for:
  - what
- id: ozzero
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature, and recover reverts
  for:
  - what
- id: grant
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role
  for:
  - action
  - justification
- id: revoke
  source: '0xd99b694ca80800a92ca30ca4e13233c82dee58cf'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke a role
  for:
  - action
- id: roleadmin
  call: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x59a1c48e5837ad7a7f3dcedcbe129bf3249ec4fbf651fd4f5e2600ead39fe2f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the auditor role is administered by the default admin role
  for:
  - action
  - justification
- id: admin
  call: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x480905619075F892304c470057c0De9BEe38f899'
  says: this address holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x480905619075f892304c470057c0de9bee38f899'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation, which still signs and calls
  for:
  - action
  - justification
- id: auditors0
  call: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x59a1c48e5837ad7a7f3dcedcbe129bf3249ec4fbf651fd4f5e2600ead39fe2f5'
  is: '0'
  says: no account holds the auditor role at the block
  for:
  - evidence-2
  - justification
  - what
- id: keydev0
  call: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x3ed1a275777be6139857c3aca0d0eae3b8efd2e855c7b43b9d9af99c130ba5c6'
  is: '0'
  says: no account holds the key developer role at the block
  for:
  - evidence-2
  - what
- id: subdev0
  call: '0x0a392245f7e0870daa2f1bd04b637fdc1724e656'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x98b2340b35cb20bf88da022036d98087e1604808e93a6696f166efb98d78ec5a'
  is: '0'
  says: no account holds the sub developer role at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0a392245, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VersionController proxy (verified implementation 0xd99b...): verifyBytecode recovers an auditor''s
    ECDSA signature and requires AUDITOR_ROLE, with no ERC-1271 path; the default admin, a live account with an
    EIP-7702 delegation, grants and revokes that role. Re-rated LOW to INFORMATIONAL PQ-17. Dormant at the block
    (no auditor or developer roles held, no contract types registered), reopenable by the admin or guardian. Whose
    and project left empty. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: verifyBytecode recovers with ECDSA and requires AUDITOR_ROLE, no ERC-1271 path, the live admin can grant and revoke the role, and no auditor or developer is set at the block. INFORMATIONAL PQ-17 fits."
  claims: "50924199d92ca6995a805bd263244e7c28afa19f74294927c4048f3d658a96a3"
related: []
---

## What happens

This registry marks stored bytecode as audited when a developer submits an auditor's ECDSA signature from an auditor-role holder. An auditor whose account takes real code stops counting; an EIP-7702 delegation keeps working. No auditor or developer is set at the block.

## Evidence

- [verifyBytecode](https://etherscan.io/address/0xd99b694ca80800a92ca30ca4e13233c82dee58cf#code) recovers the auditor's signature with ECDSA and requires the signer to hold the auditor role.
- On [the registry](https://etherscan.io/address/0x0a392245f7e0870daa2f1bd04b637fdc1724e656#readProxyContract) the auditor and developer roles have no members; one admin holds the default admin role.

## Reviewer notes

### Mechanism

The proxy runs VersionController. verifyBytecode (lines 349-373) can be called only by a key or sub developer of the contract type (checkDeveloper, lines 119-126). It recovers the EIP-712 audit report signature with OpenZeppelin ECDSA.recover (line 360), which reverts when ecrecover returns zero (ECDSA.sol lines 148-150, 173), then requires the recovered address to hold AUDITOR_ROLE (line 362) and sets the bytecode as verified (line 370). getVerifiedBytecode and getVerifiedInitCodeHash serve only verified bytecode. Under EIP-8151 an auditor whose account has real code recovers to nothing, so its reports revert. AUDITOR_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin), held by one EOA with an EIP-7702 delegation and 677 transactions, which can grantRole and revokeRole (AccessControlUpgradeable lines 143, 158). At the block AUDITOR_ROLE, KEY_DEVELOPER_ROLE and SUB_DEVELOPER_ROLE have no members, so the path is dormant until the admin or guardian assigns developers and the admin grants an auditor.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for auditors with code: verifyBytecode has none (lines 349-373).
- Ruled out: a way to mark bytecode verified without a signature: only verifyBytecode sets verified (line 370); the admin could still upgrade the implementation (line 622).
- Ruled out: path closed for good: the admin is a live EOA (an EIP-7702 delegation, nonce 677) and can grant AUDITOR_ROLE, so the dormant path can reopen.
- Ruled out: something that breaks with nobody migrating: the recovery is through Solidity's ecrecover with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
