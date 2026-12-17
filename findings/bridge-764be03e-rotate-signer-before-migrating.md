---
id: bridge-764be03e-rotate-signer-before-migrating
format: 2
title: Bridge stops accepting signed requests if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the role admin can rotate the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x843e4ee786d780b69e264d390effaf3335f047b2#code
  proxy_of: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  copies: 4
  family: 9126de3655a56e4f19d99426399753f1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke it from the old account before that signer account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: contracts/ECDSALib.sol
  line: 41
  has: address recovered = ecrecover(hash, v, r, s);
  says: each request signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: contracts/Bridge.sol
  lines:
  - 571
  - 572
  has: if (!hasRole(role, signer)) revert InvalidSigner();
  says: the recovered signer must hold the role passed by the caller
  for:
  - evidence-1
  - justification
  - what
- id: mint-signer
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: contracts/Bridge.sol
  lines:
  - 523
  - 530
  has: _verifySignature( encodedData, signature, expiry, nonce, SIGNER_ROLE, chainId );
  says: mint and refund requests verify the signature against the signer role
  for:
  - evidence-1
  - what
- id: burn-signer
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: contracts/Bridge.sol
  lines:
  - 376
  - 383
  has: _verifySignature( encodedData, signature, expiry, nonce, SIGNER_ROLE, chainId );
  says: burn requests verify the signature against the signer role
  for:
  - evidence-1
  - what
- id: signer-role
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: the account holds the signer role at the block
  for:
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: the same account holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role is the admin of the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the signer role to another account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x843e4ee786d780b69e264d390effaf3335f047b2'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the signer role from an account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  min: 1
  says: the signer account has sent transactions
  for:
  - notes
- id: paused
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - evidence-3
- id: mints
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: mintRequestIdCounter()(uint256)
  is: 1
  says: one mint request has been recorded at the block
  for:
  - evidence-3
- id: burns
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: burnRequestIdCounter()(uint256)
  is: 1
  says: one burn request has been recorded at the block
  for:
  - evidence-3
- id: subnet0
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: subnetDetails(uint16)(uint16,address,string,string,bool)
  args:
  - 0
  is:
  - 0
  - '0xea28be6b788957881cad985e59630fea4aad3d59'
  - Wrapped TAO
  - xTAO
  - true
  says: the bridge tracks subnet 0, the xTAO token
  for:
  - what
- id: alpha
  call: '0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4'
  fn: alphaImplementation()(address)
  is: '0x787edf86d22afdc0ecd829371da99fe3b8df3f79'
  says: the bridge stores an alpha implementation address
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
- who: r-764be03e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4 runs Bridge, whose
    _verifySignature recovers the signer with ecrecover and requires hasRole(SIGNER_ROLE) (Bridge.sol 571-572).
    At the block 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 (no code, nonce 42) holds SIGNER_ROLE and DEFAULT_ADMIN_ROLE,
    and grantRole and revokeRole replace the signer set. The path is live: not paused, mint and burn counters both
    1; no ERC-1271 path and no fixed gas amount. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover + hasRole in _verifySignature (Bridge.sol:571-572); node confirms signer holds SIGNER_ROLE and DEFAULT_ADMIN_ROLE at block, grantRole/revokeRole allow rotation"
  claims: "de4d39a5836888c974797f661c13219afda8475690d5d6661d8e4f7491fd967e"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover + hasRole in _verifySignature (Bridge.sol:571-572); node confirms signer holds SIGNER_ROLE and DEFAULT_ADMIN_ROLE at block, grantRole/revokeRole allow rotation"
  claims: "de4d39a5836888c974797f661c13219afda8475690d5d6661d8e4f7491fd967e"
related: []
---

## What happens

The bridge mints and burns xTAO on requests signed by an account with the signer role. At the block 0xa94d…8bb5 holds that role and the admin role that can grant and revoke it. If that account takes real code, its signatures stop recovering and its requests fail; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x843e4ee786d780b69e264d390effaf3335f047b2#code) recovers each request signer with ecrecover and requires the signer role.
- At the block, 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 holds the signer role and the default admin role on [the bridge](https://etherscan.io/address/0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4#code); that admin role can grant and revoke it.
- The [bridge](https://etherscan.io/address/0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4#code) is not paused at the block and has recorded one mint and one burn.

## Reviewer notes

### Mechanism

_verifySignature (Bridge.sol, lines 558-573) hashes encodedData with keccak256, adds the Ethereum signed message prefix, recovers the signer with ECDSALib.recover (ecrecover at ECDSALib.sol line 41, reverting when recovery yields no address) and requires hasRole(role, signer). mint and refund go through _mintTokens (line 523) and burn calls it directly (line 376), each passing SIGNER_ROLE. AccessControlUpgradeable grantRole (line 142) and revokeRole (line 157) let the admin of SIGNER_ROLE grant or revoke it; getRoleAdmin(SIGNER_ROLE) is DEFAULT_ADMIN_ROLE, and at block 26,438,999 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 holds both SIGNER_ROLE and DEFAULT_ADMIN_ROLE and has no code. The row's address is an ERC1967 proxy (0x764be03e...) running implementation 0x843e4ee786d780b69e264d390effaf3335f047b2; it is not paused and mintRequestIdCounter and burnRequestIdCounter are both 1. Under EIP-8151 ecrecover returns nothing for an account with real code, so once the signer account takes real code its recoveries fail and its signed requests revert; an EIP-7702 delegation still recovers. The role admin rotates by granting SIGNER_ROLE to a new key and revoking it from the old account.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: _verifySignature only recovers with ecrecover and checks hasRole (Bridge.sol lines 558-573), and the source has no isValidSignature call.
- Ruled out: A fixed gas amount: ECDSALib.recover calls ecrecover directly with no gas limit (ECDSALib.sol line 41), so the higher recovery cost alone does not fail the call.
- Ruled out: A signature re-checked later after another party relied on it: mint, refund and burn verify the signature in the same call that mints or burns; nothing stores it for a later check.
- Ruled out: The key state: 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 holds SIGNER_ROLE and DEFAULT_ADMIN_ROLE at the block, has no code, and has sent transactions (nonce 42).
- Ruled out: The address being unused implementation code: this row's address is the proxy, which stores an alpha implementation and subnet 0, is not paused, and has recorded one mint and one burn.
- Ruled out: The path being closed for good: the role admin can grant and revoke SIGNER_ROLE at any time (grantRole and revokeRole on DEFAULT_ADMIN_ROLE).
- Ruled out: The row lists 4 addresses running this code; this card's checks are for this proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
