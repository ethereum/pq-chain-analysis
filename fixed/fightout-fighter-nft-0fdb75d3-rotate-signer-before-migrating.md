---
id: fightout-fighter-nft-0fdb75d3-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  name: Fightout_Fighter_NFT
  project: fightout
  code: verified
  code_url: https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code
  proxy_of: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the claim signature verifies
  for:
  - evidence-1
  - what
- id: role
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - justification
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  for:
  - action
- id: roleadmin
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - action
  - justification
- id: adminhas
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: signerhas
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - evidence-2
  - what
- id: grantlog
  logs: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809174
  to: 19809174
  count: 5
  has: 42a362ff522225a173e2c9a82c390a76cb0d60dd
  says: the setup block's RoleGranted logs name the signer
  for:
  - evidence-2
- id: signercode
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: counter
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the token counter is still at its starting value
  for:
  - what
- id: counterinit
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 264
  has: tokenIdCounter.increment();
  says: setup sets the counter to 1; each mint or claim increments it
  for:
  - what
- id: paused
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: team
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 59
  has: '@title Fightout Fighter NFT'
  says: the verified source names Fightout
  for:
  - project
- id: tokenname
  call: '0x0fdb75d306637f34640d0b1f102e32c275abec22'
  fn: name()(string)
  is: Fightout Zoe Swift NFT
  says: the token's name on chain names Fightout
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
- who: r-0fdb75d3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: SIGNER_ROLE holder signs claims with ECDSA; the default admin can rotate it
    first. Refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer requires an ECDSA signer holding SIGNER_ROLE (lines 400, 616, 651); signer holds it, admin can rotate via grantRole/revokeRole; counter 1, not paused"
  claims: "1fee6b6a5a8bc92b11f7cd61168bfae244c6218f59d241f5f9925e9c048e9932"
related: []
---

## What happens

A user claims a Fightout fighter NFT with a claim that the holder of SIGNER_ROLE signs with ECDSA. If that signer's account moves to real code, claims fail; an EIP-7702 delegation keeps working. No token has been minted or claimed yet, and the contract is not paused.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim's signer with ECDSA and requires it to hold SIGNER_ROLE.
- The [setup transaction](https://etherscan.io/tx/0xa37a65282a6839b02be9610eff91534f729f70963d252c016acfe58dc2af4098) grants SIGNER_ROLE to 0x42a362ff…60dd, which still holds it.

## Reviewer notes

### Mechanism

claimAndTransfer (Fightout_Fighter_NFT.sol, lines 389-411) checks the caller and its nonce, then _verifySignature (lines 610-617) builds the EIP-712 digest of the claim, recovers the signer with ECDSAUpgradeable.recover (line 651, plain ecrecover at ECDSAUpgradeable line 139) and returns hasRole(SIGNER_ROLE, signer). The setup transaction 0xa37a6528 at block 19,809,174 granted DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960 and SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd; both still hold them at the block, and both accounts have no code. The admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE, so the admin can grantRole a new signer and revokeRole the old one (AccessControlUpgradeable lines 151 and 166), or use grantRolesInBatch and revokeRolesInBatch. tokenIdCounter is 1, its value right after setup, so no token has been minted or claimed. The beacon owner 0x7ccf47509cdb15fa2290528ec71128b18b0e8792 can also upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSAUpgradeable.recover only (line 651).
- Ruled out: a signature valid on a sibling proxy: the EIP-712 domain is built per address and each user nonce is checked (line 397); not pursued further.
- Ruled out: other SIGNER_ROLE holders granted after setup: the role is not enumerable and only the setup block's logs were read; the setup signer still holds it.
- Ruled out: a direct path for the same claim: mint and batchMint need MINTER_ROLE, held by the purchase contract, not by users.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
