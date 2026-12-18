---
id: genifyconfig-9bd3f800-rotate-signer-before-migrating
format: 2
title: GenifyConfig whitelist signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a whitelist signer's account takes real code; the super admin can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  name: GenifyConfig
  project: genify
  code: verified
  code_url: https://etherscan.io/address/0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af#code
  proxy_of: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any whitelist signer with addWhitelistSigner and removeWhitelistSigner before moving that signer's
  account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  says: the proxy's implementation slot points at GenifyConfig 0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af
  for:
  - what
- id: recover
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 308
  - 317
  has: address signer = ethSignedMessageHash.recover(signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  line: 316
  has: return hasRole(WHITELIST_SIGNER_ROLE, signer);
  says: isValidSignature returns whether the recovered address holds the whitelist signer role
  for:
  - evidence-1
  - what
- id: role
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 27
  - 28
  has: WHITELIST_SIGNER_ROLE =
  says: the whitelist signer role is WHITELIST_SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: comment
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  line: 303
  has: Verify signature for whitelist minting
  says: the function's notice says it verifies whitelist minting signatures
  for:
  - evidence-1
  - what
- id: project
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  line: 14
  has: General key-value configuration store for the Genify protocol
  says: the verified source names the Genify protocol
  for:
  - project
- id: reject-zero
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: ECDSA.tryRecover treats a zero ecrecover result as an invalid signature
  for:
  - justification
  - what
- id: revert-invalid
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts with ECDSAInvalidSignature on an invalid or empty recovery
  for:
  - justification
  - what
- id: empty-call
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: isValidSignature(bytes32,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: an empty 65-byte signature reverts with ECDSAInvalidSignature
  for:
  - evidence-3
- id: valid-nonsigner-call
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: isValidSignature(bytes32,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x2b195dde8d2399ad802c0172e6a6656034121d8736b7a9a3b2e3400edb3e3dac49bfbb65d8a64b67362929e9528a65337abb48710b1f6acc9a22b8ba480e83aa1b'
  is: false
  says: a valid ECDSA signature from an account without the whitelist signer role returns false
  for:
  - evidence-3
- id: add
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 284
  - 287
  has: grantRole(WHITELIST_SIGNER_ROLE, signer);
  says: addWhitelistSigner grants the whitelist signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-guard
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  line: 284
  has: function addWhitelistSigner(address signer) external onlySuperAdmin {
  says: addWhitelistSigner is restricted to the super admin
  for:
  - action
  - evidence-2
- id: remove
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 293
  - 296
  has: revokeRole(WHITELIST_SIGNER_ROLE, signer);
  says: removeWhitelistSigner revokes the whitelist signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-guard
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  line: 293
  has: function removeWhitelistSigner(address signer) external onlySuperAdmin {
  says: removeWhitelistSigner is restricted to the super admin
  for:
  - action
  - evidence-2
- id: guard
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 63
  - 67
  has: if (!hasRole(SUPER_ADMIN_ROLE, msg.sender))
  says: onlySuperAdmin requires the super admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x32898d6ec5d79fdb9f1295a9124afc942f2d259b694aa12187ab335768222b87'
  is: '0x7613a25ecc738585a232ad50a301178f12b3ba8887d13e138b523c4269c47689'
  says: the super admin role administers the whitelist signer role at the block
  for:
  - evidence-2
- id: superadmin
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7613a25ecc738585a232ad50a301178f12b3ba8887d13e138b523c4269c47689'
  - '0xded11db090f99c40136e70902803f1f02570a600'
  is: true
  says: the super admin role is held by 0xded11db090f99c40136e70902803f1f02570a600 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: superadmin-code
  code: '0xded11db090f99c40136e70902803f1f02570a600'
  is: empty
  says: 'the super admin account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
- id: superadmin-nonce
  nonce: '0xded11db090f99c40136e70902803f1f02570a600'
  is: 20
  says: the super admin account has sent 20 transactions
  for:
  - evidence-2
- id: baseuri
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: getBaseURI()(string)
  is: https://genify.xyz/api/tokenuri
  says: the proxy's base URI is set at the block, so its initializer has run
  for:
  - evidence-3
- id: init-locked
  call: '0x9bd3f800234899264273c6a706b4a8c10d74abd6'
  fn: initialize()
  reverts_with: '0xf92ee8a9'
  says: 'initialize() reverts InvalidInitialization: initializers are locked'
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the implementation bytecode
  for:
  - evidence-1
- id: upgrade
  source: '0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af'
  file: contracts/config/GenifyConfig.sol
  lines:
  - 354
  - 356
  has: ) internal override onlyRole(SUPER_ADMIN_ROLE) {}
  says: _authorizeUpgrade requires the super admin role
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
- who: r-9bd3f800, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the GenifyConfig proxy 0x9bd3f800234899264273c6a706b4a8c10d74abd6''s isValidSignature
    recovers the signer with ECDSA and checks WHITELIST_SIGNER_ROLE (GenifyConfig.sol 308-317); addWhitelistSigner
    and removeWhitelistSigner are onlySuperAdmin and the super admin 0xded1…a600 is a live EOA (nonce 20). An empty
    signature reverts; initializers locked. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (GenifyConfig.sol:308-317) recovers with ECDSA and checks WHITELIST_SIGNER_ROLE; add/removeWhitelistSigner are onlySuperAdmin and 0xded11db0 holds that role at the block."
  claims: "1062cb2d58f9ceccdda7b09f518cdf501e3ca5b9a145c405df32e205dc185a7b"
related: []
---

## What happens

GenifyConfig verifies whitelist minting signatures by ECDSA recovery against its whitelist signer role. If a signer's account takes real code, its signatures revert until the super admin replaces that signer with addWhitelistSigner and removeWhitelistSigner; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af#code) recovers the signer with ECDSA in isValidSignature and checks the whitelist signer role.
- The [super admin](https://etherscan.io/address/0xded11db090f99c40136e70902803f1f02570a600), an account without code, can replace whitelist signers with addWhitelistSigner and removeWhitelistSigner.
- The [proxy](https://etherscan.io/address/0x9bd3f800234899264273c6a706b4a8c10d74abd6) is set up: its base URI is set, an empty signature reverts, and a non-signer's valid signature returns false.

## Reviewer notes

### Mechanism

The EIP-1967 proxy 0x9bd3f800234899264273c6a706b4a8c10d74abd6 delegates to GenifyConfig 0x7574e6e8e2f62dc2ff5429e26c8cbb091dcdf3af. isValidSignature(bytes32,bytes) (contracts/config/GenifyConfig.sol, lines 308-317) recovers the signer with ECDSA.recover from the eth-signed message and returns hasRole(WHITELIST_SIGNER_ROLE, signer). It never calls the signer's account; its 0x1626ba7e selector collides with ERC-1271, but it returns bool and checks the role. getRoleAdmin(WHITELIST_SIGNER_ROLE) is SUPER_ADMIN_ROLE. addWhitelistSigner (284-287) and removeWhitelistSigner (293-296) call grantRole/revokeRole on WHITELIST_SIGNER_ROLE and are onlySuperAdmin (63-67 check SUPER_ADMIN_ROLE). At block 26,438,999 the super admin role is held by 0xded11db090f99c40136e70902803f1f02570a600, an account without code (nonce 20); getBaseURI is set and initialize() reverts InvalidInitialization (initializers locked). ECDSA.tryRecover rejects a zero ecrecover result (ECDSA.sol 148-151) and recover reverts ECDSAInvalidSignature (173); an empty 65-byte signature reverts, and a valid signature from a non-signer returns false. Under EIP-8151 ecrecover returns nothing for an account with real code, so a whitelist signer whose account takes real code stops recovering and its signatures revert until replaced; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the function named isValidSignature(bytes32,bytes) has the ERC-1271 selector 0x1626ba7e but returns bool and checks the whitelist signer role, never calling the signer's account (GenifyConfig.sol 308-317); legacy selector 0x20c13b0b is absent.
- Ruled out: A fixed-gas failure: GenifyConfig calls ECDSA.recover directly and fixes no gas amount; no replay is on record.
- Ruled out: A signature checked again after others relied on it: isValidSignature is a view check that takes the signature in the same call; nothing stores a signature for a later check.
- Ruled out: A closed path: addWhitelistSigner and removeWhitelistSigner are callable by the live super admin at the block; there is no pause, cap or window on the signed path.
- Ruled out: The super admin can call: hasRole(SUPER_ADMIN_ROLE, 0xded11db090f99c40136e70902803f1f02570a600) is true at the block, the account has no code and nonce 20; the role admin is SUPER_ADMIN_ROLE and _authorizeUpgrade is onlyRole(SUPER_ADMIN_ROLE).
- Ruled out: Whether any address holds the whitelist signer role: the verified source has no getter to enumerate it and logs were not scanned; the card does not name a signer, only that the super admin can replace one.
- Ruled out: Copies: none listed in the dossier.
- Ruled out: Value: the tool's read at the block is $0 (0 ETH, no priced tokens); no claim about other assets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
