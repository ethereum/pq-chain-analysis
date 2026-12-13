---
id: contract-b607faf1-rotate-signer-before-migrating
format: 2
title: fx(hash) signing key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key moves to real code; fx(hash)'s admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb607faf1ed5cc566fc1d705497b14dec71fc72cf'
  project: fxhash
  code: bytecode
  code_url: https://etherscan.io/address/0xb607faf1ed5cc566fc1d705497b14dec71fc72cf#code
  copies: 141
  family: 5b1f0b396b3613eeaf2ae1fb3ef75cba
  admin: '0x7f5a0a6847fd0fa05c13cbc02f435047b429e37c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant SIGNER_ROLE in the role registry to a new key before moving a signing key's account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb607faf1ed5cc566fc1d705497b14dec71fc72cf'
  has: 73429ac1aa66220573da6928bcce7384fe50e1284f5af4
  says: the address is a minimal proxy that delegates to the FxGenArt721 code at 0x429ac1aa...
  for:
  - evidence-1
- id: verify
  source: '0x429ac1aa66220573da6928bcce7384fe50e1284f'
  file: src/tokens/FxGenArt721.sol
  lines:
  - 565
  - 569
  has: address signer = ECDSA.recover(_digest, _signature);
  says: _verifySignature recovers the signer with ECDSA and requires SIGNER_ROLE in the role registry
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x429ac1aa66220573da6928bcce7384fe50e1284f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: owner-only-renderer
  source: '0x429ac1aa66220573da6928bcce7384fe50e1284f'
  file: src/tokens/FxGenArt721.sol
  lines:
  - 301
  - 307
  has: function setRenderer(address _renderer, bytes calldata _signature) external onlyOwner {
  says: setRenderer is owner-only and needs a signer's signature
  for:
  - what
  - whose
- id: owner-only-pointer
  source: '0x429ac1aa66220573da6928bcce7384fe50e1284f'
  file: src/tokens/FxGenArt721.sol
  lines:
  - 285
  - 289
  has: function setOnchainPointer(bytes calldata _onchainData, bytes calldata _signature) external onlyOwner {
  says: setOnchainPointer is owner-only and needs a signer's signature
  for:
  - what
- id: registry
  call: '0xb607faf1ed5cc566fc1d705497b14dec71fc72cf'
  fn: roleRegistry()(address)
  is: '0x22b9dd17ba1132c027d780bc0a784f08f244022b'
  says: the collection reads roles from fx(hash)'s role registry
  for:
  - what
- id: owner
  call: '0xb607faf1ed5cc566fc1d705497b14dec71fc72cf'
  fn: owner()(address)
  is: '0x7f5a0a6847fd0fa05c13cbc02f435047b429e37c'
  says: the collection is initialized and has an owner
  for:
  - whose
- id: roleadmin
  call: '0x22b9dd17ba1132c027d780bc0a784f08f244022b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: ADMIN_ROLE is the admin of SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: grant
  source: '0x22b9dd17ba1132c027d780bc0a784f08f244022b'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
- id: admin-has
  call: '0x22b9dd17ba1132c027d780bc0a784f08f244022b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x0e7de56cbf04719f5910e845885eb925a1cc39e0'
  is: true
  says: 0x0e7de56c... holds ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-has
  call: '0x22b9dd17ba1132c027d780bc0a784f08f244022b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0e7de56cbf04719f5910e845885eb925a1cc39e0'
  is: true
  says: 0x0e7de56c... holds SIGNER_ROLE at the block
  for:
  - evidence-2
- id: admin-live
  nonce: '0x0e7de56cbf04719f5910e845885eb925a1cc39e0'
  min: 782
  says: the admin key has sent transactions
  for:
  - action
- id: team
  source: '0x429ac1aa66220573da6928bcce7384fe50e1284f'
  file: src/tokens/FxGenArt721.sol
  line: 26
  has: '@author fx(hash)'
  says: the verified source names fx(hash) as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b607faf1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fx(hash) FxGenArt721 clone (''Pixels.''): the owner changes renderer or on-chain data only with
    an ECDSA signature from a SIGNER_ROLE holder, no ERC-1271; signer key 0x0e7de56c (no code, live) also holds
    ADMIN_ROLE and can grant SIGNER_ROLE to a new key. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter
    agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setRenderer/setOnchainPointer (FxGenArt721.sol:285-307) need _verifySignature (565-569): ECDSA.recover plus registry SIGNER_ROLE; ADMIN_ROLE administers it (line 28), held by live 0x0e7de56c"
  claims: "cceb3f26e02bf47f089d91fec1c2989d3c7e44016a3fa5a0c18f625f570b90ee"
related: []
---

## What happens

This fx(hash) collection lets its owner change its renderer or on-chain metadata only with an ECDSA signature from a key that holds the signer role in fx(hash)'s role registry. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x429ac1aa66220573da6928bcce7384fe50e1284f#code) recovers the signer with ECDSA and requires SIGNER_ROLE in the role registry; this address is a clone of that code.
- In the [role registry](https://etherscan.io/address/0x22b9dd17ba1132c027d780bc0a784f08f244022b#code), ADMIN_ROLE administers SIGNER_ROLE and is held by the signing key 0x0e7de56cbf04719f5910e845885eb925a1cc39e0.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy that delegates to FxGenArt721 at 0x429ac1aa66220573da6928bcce7384fe50e1284f, initialized as the collection "Pixels." (35 minted, owner 0x7f5a0a68...). setRenderer (lines 301-307) and setOnchainPointer (lines 285-289) are onlyOwner and call _verifySignature (lines 565-569), which runs OpenZeppelin ECDSA.recover (ecrecover, line 139) and requires roleRegistry.hasRole(SIGNER_ROLE, signer); there is no ERC-1271 branch. No other function writes renderer or the on-chain pointer after initialize. The role registry (FxRoleRegistry, OpenZeppelin AccessControl) sets ADMIN_ROLE as the admin of SIGNER_ROLE (line 28); grantRole and revokeRole are callable by that role (AccessControl lines 145, 160). At the block 0x0e7de56c... (an account without code, nonce 782, the registry's constructor admin) holds ADMIN_ROLE, SIGNER_ROLE and DEFAULT_ADMIN_ROLE, so a new signer can be granted, also by a direct call from that account after it takes code. The contract's own nonce is 0: this clone has never used a signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 141 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSA.recover only (lines 565-569), and the OpenZeppelin ECDSA library calls ecrecover (line 139).
- Ruled out: a direct path: renderer and the on-chain pointer are written only in initialize and in the two signed owner functions.
- Ruled out: an unused implementation: this address is an initialized clone with owner, name and 35 minted tokens at the block.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas forwarded.
- Ruled out: other SIGNER_ROLE holders: the registry is not enumerable and listing them needs logs; the card names only the holder shown by hasRole.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
