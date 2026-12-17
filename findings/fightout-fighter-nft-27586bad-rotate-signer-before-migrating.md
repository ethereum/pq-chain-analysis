---
id: fightout-fighter-nft-27586bad-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the admin can give the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27586bad371cb82604f69a91c8408a01229e03c7'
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
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the claim's signature verifies
  for:
  - evidence-1
  - what
- id: verify
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: signer
  call: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a3…60dd holds the signer role at the block
  for:
  - evidence-1
- id: signer-log
  logs: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 19809186
  to: 19809186
  count: 1
  has: 42a362ff522225a173e2c9a82c390a76cb0d60dd
  says: the setup transaction granted the signer role to 0x42a3…60dd
  for:
  - evidence-1
- id: signer-code
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: admin
  call: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe…5960 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-log
  logs: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 19809186
  to: 19809186
  count: 1
  has: e9fe8f50b348a630fc4bfdcc72c8cec412635960
  says: the setup transaction granted the default admin role to 0xe9fe…5960
  for:
  - evidence-2
- id: roleadmin
  call: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can revoke it
  for:
  - action
  - evidence-2
- id: counter
  call: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the token counter still holds its starting value 1
  for:
  - what
- id: counter-claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 403
  - 404
  has: tokenIdCounter.increment();
  says: every claim increments the token counter
  for:
  - what
- id: counter-mint
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 310
  - 311
  has: tokenIdCounter.increment();
  says: every mint increments the token counter
  for:
  - what
- id: paused
  call: '0x27586bad371cb82604f69a91c8408a01229e03c7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: project
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 59
  has: '@title Fightout Fighter NFT'
  says: the verified source names the Fightout project
  for:
  - project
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
- who: r-27586bad, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer requires an ecrecover signer holding SIGNER_ROLE (lines 400, 616, 651); DEFAULT_ADMIN_ROLE administers it and its holder 0xe9fe\u20265960 is a codeless key"
  claims: "032a1bd39eec5be4e0e8aaff39ef9affb10c8971c63a808f196d3102bd1fd859"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a token signed by a holder of the signer role, recovered with ECDSA. If the signer's account takes real code, claims stop until the admin grants the role to a new key; an EIP-7702 delegation keeps working. No token has been claimed or minted here yet.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) accepts a claim only if its ECDSA signer holds the signer role, held by [0x42a3…60dd](https://etherscan.io/address/0x42a362ff522225a173e2c9a82c390a76cb0d60dd).
- The [admin](https://etherscan.io/address/0xe9fe8f50b348a630fc4bfdcc72c8cec412635960) holds the default admin role, which grants and revokes the signer role.

## Reviewer notes

### Mechanism

claimAndTransfer (lines 389-411) requires from == msg.sender and the next user nonce, then _verifySignature (lines 610-617) builds the EIP-712 digest of the claim (domain with chain id and this proxy's address), recovers its signer with ECDSAUpgradeable.recover (line 651, a plain ecrecover at line 139 of the library) and requires hasRole(SIGNER_ROLE, signer). There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for a signer whose account has real code, so every claim reverts with InvalidSignature. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin), so a default admin can grantRole/revokeRole (or grantRolesInBatch/revokeRolesInBatch) to rotate the signer. At the block the setup transaction's RoleGranted logs (block 19,809,186) name 0x42a3…60dd as signer and 0xe9fe…5960 as default admin, and hasRole confirms both; both accounts have no code. tokenIdCounter reads 1, the value set at setup; claims and mints increment it, so none has happened. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only calls ECDSAUpgradeable.recover, which calls ecrecover (library line 139).
- Ruled out: a signed path closed for good: the contract is not paused and the signer role is held at the block; nothing has been claimed yet, so it is dormant, not closed.
- Ruled out: a rated finding for vouchers already held: each claim is bound to the claimer's next nonce and nothing has been claimed here; the admin can grant the role to a new key that signs fresh claims.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: the beacon proxy's own upgrade path: the beacon owner 0x7ccf…8792 can change the implementation; that is not needed for the rotation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
