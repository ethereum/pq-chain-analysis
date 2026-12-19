---
id: mainvault-53b1c2af-rotate-signer-before-migrating
format: 2
title: Vault upgrades stop if its main investor's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the main investor moves its account to real code; it can hand its role to another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53b1c2af76f2b571c42edac93ba90d7ff2c1d59e'
  name: MainVault
  project: merafund
  code: verified
  code_url: https://etherscan.io/address/0xc572ae635d74fa68df517ad1767a64c97277327a#code
  proxy_of: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  copies: 3
  family: 3e7b181e9444c15c12cec33752e6ab67
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand the main investor role with grantRole to a key without real code before moving the investor's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  line: 772
  has: return ECDSA.recover(hash, signature);
  says: the signature over the future implementation is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  lines:
  - 223
  - 229
  has: require(hasRole(MAIN_INVESTOR_ROLE, signer), InvalidSigner());
  says: the admin-only setter requires the recovered signer to hold the main investor role
  for:
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  lines:
  - 799
  - 801
  has: require(newImplementation == nextFutureImplementationOfMainVault, InvalidImplementationAddress());
  says: an upgrade must match the implementation set through the signed setter
  for:
  - what
- id: ivault
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  lines:
  - 368
  - 370
  has: require(implementation == nextFutureImplementationOfInvestorVault, InvalidImplementationAddress());
  says: new investment vault code must match the implementation set through the second signed setter
  for:
  - what
- id: grant
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/utils/MultiAdminSingleHolderAccessControlUppgradable.sol
  lines:
  - 121
  - 122
  has: _checkRoleAdmin(role);
  says: grantRole lets a caller holding an admin role of a role reassign it
  for:
  - action
  - justification
  - what
- id: selfadmin
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  lines:
  - 191
  - 198
  has: _setRoleAdmin(MAIN_INVESTOR_ROLE, MAIN_INVESTOR_ROLE);
  says: the main, backup and emergency investor roles administer the main investor role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: investor
  call: '0x53b1c2af76f2b571c42edac93ba90d7ff2c1d59e'
  fn: getRoleHolder(bytes32)(address)
  args:
  - '0xbb7029065262bed1363ee6ff7e744565f1065ed0c31fffe5fc6f65a00187e867'
  is: '0x079Dc210910107175F0e13D478847536323FCFf4'
  says: the main investor at the block
  for:
  - action
  - evidence-2
- id: backup
  call: '0x53b1c2af76f2b571c42edac93ba90d7ff2c1d59e'
  fn: getRoleHolder(bytes32)(address)
  args:
  - '0xed88c1f27840757867acfdad5c973f147877923ea88c3420fe97ef73a9e67e0d'
  is: '0x079Dc210910107175F0e13D478847536323FCFf4'
  says: the backup investor is the same account
  for:
  - evidence-2
- id: emergency
  call: '0x53b1c2af76f2b571c42edac93ba90d7ff2c1d59e'
  fn: getRoleHolder(bytes32)(address)
  args:
  - '0xd45ee1a3d344752245ed347e98d7df05ebc9453b6e66b8709180b66f0c244421'
  is: '0x079Dc210910107175F0e13D478847536323FCFf4'
  says: the emergency investor is the same account
  for:
  - evidence-2
- id: investor-code
  code: '0x079dc210910107175f0e13d478847536323fcff4'
  is: empty
  says: the main investor's account has no code at the block
  for:
  - action
- id: team
  source: '0xc572ae635d74fa68df517ad1767a64c97277327a'
  file: src/MainVault.sol
  line: 9
  has: https://github.com/merafund
  says: the verified source names the team's repository
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-53b1c2af, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MainVault proxy (verified, merafund): upgrades and investment-vault code changes need the admin
    plus an ECDSA signature from the main investor (no code, 17 txs); the main-investor role administers itself,
    so grantRole by direct call hands it on. PQ-17, INFORMATIONAL (re-rated from LOW), liveness, confirmed. Refuter
    agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both future-implementation setters require ECDSA.recover to hold MAIN_INVESTOR_ROLE (MainVault.sol:223-258, 772); upgrades require those values (368-370, 799-801); grantRole is msg.sender-based"
  claims: "f706063fa01df6def74ae17f1b60e07d2a5e4c0b6f6deb6d7733c3f94cfbf50c"
related: []
---

## What happens

This vault and its investment vault code upgrade only with an ECDSA signature of the main investor. If that account takes real code, its signature stops counting and upgrades stop; an EIP-7702 delegation keeps working. The investor can still pass its role on by a direct call.

## Evidence

- [setFutureMainVaultImplementation](https://etherscan.io/address/0xc572ae635d74fa68df517ad1767a64c97277327a#code) recovers the signer with ECDSA and requires it to hold the main investor role.
- The [main investor](https://etherscan.io/address/0x079Dc210910107175F0e13D478847536323FCFf4) also holds the backup and emergency investor roles, which can reassign its role.

## Reviewer notes

### Mechanism

setFutureMainVaultImplementation and setFutureInvestorVaultImplementation (MainVault.sol lines 223-258) are callable only by ADMIN_ROLE; each hashes the proposed implementation and deadline with EIP-712, calls ECDSA.recover, and requires the recovered address to hold MAIN_INVESTOR_ROLE (hasRole compares with the single stored roleHolder). The stored values are the only way through _authorizeUpgrade (lines 799-805, UUPS) and setCurrentImplementationOfInvestmentVault (lines 368-380). Under EIP-8151 a main investor with real code recovers nothing, ECDSA.recover reverts, and neither the vault nor its investment vault code can change. MAIN_INVESTOR_ROLE is administered by itself, BACKUP_INVESTOR_ROLE and EMERGENCY_INVESTOR_ROLE (lines 191-199); grantRole checks only the caller's roles (msg.sender), so the holder can move the role to another key directly, even after migrating. At block 26,438,999 all three investor roles are held by 0x079D...CFf4, an account with no code; ADMIN_ROLE is 0x0078...3ED7; no future implementation is pending; the vault is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an investor with code: the verified source calls only ECDSA.recover (lines 772 and 792) and has no isValidSignature call.
- Ruled out: a direct path: the investor cannot set a future implementation itself; both setters need the admin as caller plus the investor's signature.
- Ruled out: an unused implementation: this address is the initialized proxy, with role holders set at the block.
- Ruled out: a fault that breaks with nobody migrating: ECDSA.recover forwards all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
