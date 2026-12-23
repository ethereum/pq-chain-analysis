---
id: withdrawalmanager-ec8978ee-rotate-signer-before-migrating
format: 2
title: User withdrawal permits stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the permit signer's account takes real code; the default admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  name: WithdrawalManager
  code: verified
  code_url: https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code
  proxy_of: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ac4a12233ccc758c52e497e8e22d619105d032b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the permit signer role to a new key and revoke the old one before the signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: project/contracts/WithdrawalManager.sol
  line: 180
  has: address signer = ECDSA.recover(
  says: userWithdraw recovers the permit's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: project/contracts/WithdrawalManager.sol
  line: 184
  has: if (!hasRole(PERMIT_SIGNER_ROLE, signer)) {
  says: the recovered address must hold the permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x24a3818a7acb4b0eabcb40e14b621200302d36230167d1d515c4059076de54ec'
  - '0x727c761c4335d2f96c0d5040ab0cc0219a51b41b'
  is: true
  says: 0x727c…b41b holds the permit signer role at the block
  for:
  - what
- id: adminpath
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: project/contracts/WithdrawalManager.sol
  lines:
  - 133
  - 138
  has: external onlyRole(ADMIN_ROLE) whenNotPaused nonReentrant {
  says: adminWithdraw pays a request by a direct call of the admin role, with no signature
  for:
  - what
- id: adminkey
  call: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x727c761c4335d2f96c0d5040ab0cc0219a51b41b'
  is: true
  says: the same key holds the admin role at the block
  for:
  - what
- id: roleadmin
  call: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x24a3818a7acb4b0eabcb40e14b621200302d36230167d1d515c4059076de54ec'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the permit signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: grant
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol
  line: 141
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol
  line: 156
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke it from the old key
  for:
  - action
  - evidence-2
- id: defadmin
  call: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0a0cf031b76de93e425caef2f922cf7805cf19c1'
  is: true
  says: 0x0a0c…19c1 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: hotkey
  source: '0xa23c633cf0f11b42e26f22101fda63b740bbdd4b'
  file: project/contracts/WithdrawalManager.sol
  line: 105
  has: '@param permitSigner Hot backend key that signs user withdrawal permits.'
  says: the permit signer is the team's own backend key
  for:
  - action
- id: paused
  call: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  fn: paused()(bool)
  is: false
  says: withdrawals are not paused at the block
  for:
  - notes
- id: init
  storage: '0xec8978ee9442c56f369f5825bd3c235b790074e6'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: signernonce
  nonce: '0x727c761c4335d2f96c0d5040ab0cc0219a51b41b'
  is: 0
  says: the signer and admin key has sent no transaction
  for:
  - notes
- id: defnonce
  nonce: '0x0a0cf031b76de93e425caef2f922cf7805cf19c1'
  is: 0
  says: the default admin has sent no transaction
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
- who: r-ec8978ee, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the permit signer moves its account to code, and the default
    admin can replace it; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userWithdraw requires an ECDSA permit from a PERMIT_SIGNER_ROLE holder (WithdrawalManager.sol:180-184); the default admin, holding role admin, can rotate the signer."
  claims: "8eae76781830d5d876c8b4df1076667d8704e453d977cbc3678b8ebe0faf64fb"
related: []
---

## What happens

This proxy pays out withdrawals; a user claims one with a permit that the holder of the permit signer role signs with ECDSA. If that key's account takes real code, permits stop; an EIP-7702 delegation keeps working, and the admin role still pays withdrawals directly.

## Evidence

- [userWithdraw](https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code) recovers the permit's signer with ECDSA and requires that it holds the permit signer role.
- The [default admin](https://etherscan.io/address/0x0a0cf031b76de93e425caef2f922cf7805cf19c1) can grant the permit signer role to a new key and revoke the old one.

## Reviewer notes

### Mechanism

The proxy runs WithdrawalManager (initialized, version 1 in the Initializable slot). userWithdraw (lines 165-191) checks the deadline, recovers the signer of the EIP-712 WithdrawalPermit over msg.sender with OpenZeppelin ECDSA.recover (line 180) and reverts unless the recovered address holds PERMIT_SIGNER_ROLE (line 184). At the block that role is held by 0x727c761c4335d2f96c0d5040ab0cc0219a51b41b, which also holds ADMIN_ROLE and can pay any request by adminWithdraw (lines 133-140) with a direct call. The role admin of PERMIT_SIGNER_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), held by 0x0a0cf031b76de93e425caef2f922cf7805cf19c1, which also holds RECOVERY_ROLE; grantRole and revokeRole (AccessControlUpgradeable lines 141 and 156) replace the signer. The contract is not paused. Both role holders are accounts with no code that have sent no transaction (nonce 0), presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: userWithdraw uses ECDSA.recover only (line 180), with no isValidSignature call.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards the gas it needs.
- Ruled out: the code not in use here: the proxy is initialized (Initializable slot 1) with all four roles granted and is not paused.
- Ruled out: a direct path for users: without a permit a user cannot claim; only ADMIN_ROLE settles directly, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
