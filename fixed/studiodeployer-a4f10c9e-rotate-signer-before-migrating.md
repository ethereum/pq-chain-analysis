---
id: studiodeployer-a4f10c9e-rotate-signer-before-migrating
format: 2
title: 'StudioDeployer: replace a manager key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Dormant; breaks only if a manager's account takes real code; whoever initializes can replace the
  manager.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  name: StudioDeployer
  code: verified
  code_url: https://etherscan.io/address/0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then use setManager and unsetManager to move MANAGER_ROLE to a new account before the old
  one takes real code.
evidence_level: source
checks:
- id: code
  code: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  is: contract
  bytes: 11849
  says: the address holds the 11,849-byte verified StudioDeployer code
  for:
  - notes
- id: recover
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  line: 221
  has: address signer = ECDSA.recover(
  says: the voucher signer is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: deploy-mod
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 257
  - 266
  has: validateDeploymentAuth(deploymentAuth, data)
  says: deploy runs the voucher check before cloning
  for:
  - evidence-1
  - what
- id: manager-role
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 159
  - 160
  has: if (signer == address(0) || !hasRole(MANAGER_ROLE, signer)) revert InvalidAuthorizationSignature();
  says: the recovered signer must hold MANAGER_ROLE or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reads the signer through the ecrecover precompile
  for:
  - justification
  - what
- id: zero-check
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is an invalid signature and recover reverts
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: init-src
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 33
  - 35
  has: function initialize(address admin, address blacklist) public initializer
  says: initialize is a public initializer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-roles
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 50
  - 51
  has: _setupRole(DEFAULT_ADMIN_ROLE, msg.sender); _setupRole(MANAGER_ROLE, msg.sender);
  says: initialize gives msg.sender DEFAULT_ADMIN_ROLE and MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-owner
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  line: 41
  has: __Ownable_init();
  says: initialize calls __Ownable_init to set the owner
  for:
  - evidence-2
  - what
- id: ownable
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 33
  - 34
  has: _transferOwnership(_msgSender());
  says: __Ownable_init makes the caller the owner
  for:
  - evidence-2
  - what
- id: slot0
  storage: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  slot: '0x0'
  is: 0
  says: 'the initializer version at slot 0 is zero: initialize has not run'
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - what
- id: admin-count
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: no account holds DEFAULT_ADMIN_ROLE
  for:
  - what
- id: manager-count
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 0
  says: no account holds MANAGER_ROLE
  for:
  - what
- id: init-open
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  data: '0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000009'
  is: 0x
  says: initialize succeeds from an arbitrary caller at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: set-manager
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 73
  - 75
  has: function setManager(address manager) public onlyRole(DEFAULT_ADMIN_ROLE) { grantRole(MANAGER_ROLE, manager);
    }
  says: setManager grants MANAGER_ROLE, callable only by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: unset-manager
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: src/studio/StudioDeployer.sol
  lines:
  - 79
  - 81
  has: function unsetManager(address manager) public onlyRole(DEFAULT_ADMIN_ROLE) { revokeRole(MANAGER_ROLE, manager);
    }
  says: unsetManager revokes MANAGER_ROLE, callable only by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: role-admin
  call: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin role of MANAGER_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: grant-guard
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 150
  - 152
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: AccessControl grantRole requires the role's admin
  for:
  - evidence-3
- id: revoke-guard
  source: '0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 165
  - 167
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: AccessControl revokeRole requires the role's admin
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a4f10c9e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): StudioDeployer is uninitialized and dormant.
    At block 26,438,999 slot 0 is zero, initialize succeeds from any caller and grants owner, DEFAULT_ADMIN_ROLE
    and MANAGER_ROLE, and MANAGER_ROLE has zero members; deploy accepts ECDSA signatures recovered to a holder of
    MANAGER_ROLE, which setManager/unsetManager (role admin) can replace; no ERC-1271 path. A signer account taking
    real code stops recovering until replaced, a 7702 delegation keeps working; the voucher is checked in the same
    call that uses it. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: deploy recovers ECDSA and requires MANAGER_ROLE; initialize is open (slot 0 zero) and grants owner/admin/manager; setManager/unsetManager can rotate; no ERC-1271."
  claims: "7c84fdb896e90b0085aad64ea8a7c765e823e1d69dd5ce1769412376384c2b3a"
related: []
---

## What happens

StudioDeployer deploys a collection clone on a voucher signed with ECDSA by a MANAGER_ROLE account. It is uninitialized: no owner, admin or manager; anyone can call initialize to take those roles. A manager account that takes real code is refused; an EIP-7702 delegation still works.

## Evidence

- [deploy](https://etherscan.io/address/0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7#code) recovers the voucher signer with ECDSA and requires MANAGER_ROLE.
- [initialize](https://etherscan.io/address/0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7#code) is public: slot 0 is zero and it succeeds from any caller, making the caller owner, admin and manager.
- [setManager](https://etherscan.io/address/0xa4f10c9eeb5777d3fec9d67b707240b9132bbfd7#code) and unsetManager grant and revoke MANAGER_ROLE for a DEFAULT_ADMIN_ROLE holder.

## Reviewer notes

### Mechanism

deploy (StudioDeployer.sol lines 257-300) runs the validateDeploymentAuth modifier (lines 192-236): it builds an eth-signed digest of the voucher fields and data, recovers signer = ECDSA.recover(digest, v, r, s) (lines 221-226), then validateVoucher (lines 153-173) reverts InvalidAuthorizationSignature unless signer != 0 and hasRole(MANAGER_ROLE, signer) (lines 159-160), and checks the voucher id and time window. MANAGER_ROLE is the AccessControl role of ManageableUpgradeable.sol line 6; getRoleAdmin(MANAGER_ROLE) returns 0x00 at the block, so DEFAULT_ADMIN_ROLE can grant and revoke it through setManager/unsetManager (StudioDeployer.sol lines 73-81), which call AccessControl grantRole/revokeRole (lines 150-167). initialize (lines 33-35) is public initializer; __StudioDeployer_init_unchained (lines 46-55) gives msg.sender and admin DEFAULT_ADMIN_ROLE and MANAGER_ROLE, and __Ownable_init (line 41; OwnableUpgradeable.sol line 34) makes msg.sender owner. At block 26,438,999 slot 0 is 0, owner() is zero, both getRoleMemberCount values are 0, paused() is false, and initialize from an arbitrary address succeeds (eth_call returns 0x): the signed path is dormant, not closed. No ERC-1271 path exists: both isValidSignature selectors are absent from the runtime code. Under EIP-8151 ecrecover returns empty for an account with real code (a 7702 delegation still recovers), so ECDSA.recover reverts (ECDSA.sol lines 152-155) and deploy refuses that manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the manager: no isValidSignature call appears in the source, and both selectors (0x1626ba7e, 0x20c13b0b) are absent from the runtime code.
- Ruled out: A fixed gas amount for the recovery: ECDSA.recover is called from Solidity with no gas operand, and the only recovery is in validateDeploymentAuth (line 221); nothing fails under EIP-8151 with nobody migrating.
- Ruled out: A live key at the block: owner() is zero, getRoleMemberCount is zero for DEFAULT_ADMIN_ROLE and MANAGER_ROLE, and initialize has not run (slot 0 is zero).
- Ruled out: A closed path: slot 0 is zero and initialize from 0x0000000000000000000000000000000000000009 succeeds at the block, so anyone can become owner, admin and manager and open the signed path; the path is dormant, not closed.
- Ruled out: An implementation behind proxies or clones: the tool read no proxy slots here, and the study's runs table records proxies_here=0, copies_direct=0, run_by_proxy=0, run_by_delegate=0 and run_by_7702=0, so nothing else runs its code.
- Ruled out: A different root issue: the recovered address is compared with the stored MANAGER_ROLE set, not with the caller or the account itself, and the signature is checked in the same call that uses it.
- Ruled out: ETH held: Multicall3 reports 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
