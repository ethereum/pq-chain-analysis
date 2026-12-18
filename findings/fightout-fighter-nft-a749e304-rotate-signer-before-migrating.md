---
id: fightout-fighter-nft-a749e304-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the role admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  name: Fightout_Fighter_NFT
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
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer key's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: a claim reverts unless its signature verifies
  for:
  - evidence-1
  - what
- id: role
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered signer must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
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
  says: the admin of a role can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can revoke it from the old key
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: signer-holds
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - what
- id: signer-eoa
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer key has no code today
  for:
  - what
- id: admin-holds
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE, the admin of SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: empty
  says: the default admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the default admin has sent transactions
  for:
  - notes
- id: deployer-not-admin
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
  is: false
  says: the deployer does not hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: setup
  logs: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809177
  to: 19809177
  count: 5
  says: the deployment transaction granted five roles, naming the signer and default admin
  for:
  - notes
- id: paused
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: counter
  call: '0xa749e304a0cb53dc7be644f0be0e0374e417bf56'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the token id counter is still at its starting value 1
  for:
  - what
- id: counter-src
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 403
  - 404
  has: tokenIdCounter.increment();
  says: each claim, like each mint, advances the token id counter
  for:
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
- who: r-a749e304, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer needs an ECDSA-recovered SIGNER_ROLE holder (lines 400, 616, 651); the EOA default admin 0xe9fe8f50 can grant and revoke that role; path live, not paused"
  claims: "964da70bd81283e3ef0c729d110d1b212ac419dc3578d9027f7120cd7341a07a"
related: []
---

## What happens

This fighter NFT lets a user claim a token only with an ECDSA signature from a key holding SIGNER_ROLE. If that key's account moves to real code, claims revert; an EIP-7702 delegation keeps working. It is not paused, and no token has been claimed or minted here yet.

## Evidence

- The [verified source](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim signer with ECDSA and requires it to hold SIGNER_ROLE.
- The [default admin](https://etherscan.io/address/0xe9fe8f50b348a630fc4bfdcc72c8cec412635960) can grant and revoke SIGNER_ROLE.

## Reviewer notes

### Mechanism

claimAndTransfer (lines 389-411) requires from to be the caller and the next user nonce, then _verifySignature (lines 610-617) builds the EIP-712 digest of the claim (domain bound to this proxy's address and chain) and recovers the signer with ECDSAUpgradeable.recover (line 651); the claim reverts unless that address holds SIGNER_ROLE. On success it mints the next token id to the recipient and calls the purchase contract. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), so the default admin can grant the role to a new key with grantRole or grantRolesInBatch and revoke the old one. Role holders come from the deployment transaction's RoleGranted logs (block 19,809,177): DEFAULT_ADMIN_ROLE to 0xe9fe8f50, SIGNER_ROLE to 0x42a362ff, MINTER_ROLE to the purchase contract 0x68c4ff5b; both are confirmed with hasRole at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSAUpgradeable.recover only (line 651).
- Ruled out: a direct path for users: mint and batchMint need MINTER_ROLE, held by the purchase contract, so users have no unsigned claim; the purchase contract can still mint.
- Ruled out: the deployer 0x7ccf4750 (also the beacon owner) does not hold DEFAULT_ADMIN_ROLE or SIGNER_ROLE at the block.
- Ruled out: a gas amount fixed in code: the recovery goes through the library with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
