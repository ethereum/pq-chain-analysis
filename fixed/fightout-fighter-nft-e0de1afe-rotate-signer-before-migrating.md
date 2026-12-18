---
id: fightout-fighter-nft-e0de1afe-rotate-signer-before-migrating
format: 2
title: Fightout NFT claims stop if its signer key moves to real code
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
  address: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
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
action: Grant SIGNER_ROLE to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 614
  - 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address is accepted only if it holds SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 400
  - 405
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the signature checks, then mints the claimed token
  for:
  - evidence-1
  - what
- id: mint
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 309
  has: function mint(address _to) public onlyRole(MINTER_ROLE) {
  says: mint is gated by MINTER_ROLE, with no signature
  for:
  - what
- id: purchase
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x68c4ff5b48418011db2466bae7238d86483be1fb'
  is: true
  says: the purchase contract holds MINTER_ROLE at the block
  for:
  - what
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the old key
  for:
  - action
- id: roleadmin
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - notes
- id: admin
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: signer
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer is an account without code today
  for:
  - notes
- id: setup
  tx: '0x5a9158ac02ea77d8bc9c29d4ecc6313846fbf270f5e8f3c798ccb512cc35c473'
  ok: true
  says: the setup transaction succeeded
  for:
  - evidence-2
- id: setuplogs
  logs: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809189
  to: 19809189
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  has: 42a362ff522225a173e2c9a82c390a76cb0d60dd
  says: RoleGranted for SIGNER_ROLE to 0x42a362ff in the setup block
  for:
  - evidence-2
- id: paused
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: team
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 59
  has: '@title Fightout Fighter NFT'
  says: the verified source names Fightout
  for:
  - project
- id: name
  call: '0xe0de1afee61ce2483aef4313ff2900802f284df0'
  fn: name()(string)
  is: Fightout Kane Steel NFT
  says: the token names itself a Fightout NFT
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
- who: r-e0de1afe, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer accepts only an ECDSA-recovered SIGNER_ROLE holder (lines 400, 614-616, 651); signer and admin hold roles, no code, not paused; admin can rotate the role"
  claims: "547c79fdb0adc62cfd7de579c710f8c022293104b122621349b9581e3625a6e7"
related: []
---

## What happens

This Fightout fighter NFT mints a claimed token only when an address holding its signer role signs the claim with ECDSA. If that signer's account takes real code, claims are refused; an EIP-7702 delegation keeps working. Minting by its purchase contract does not use the signature.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the signer with ECDSA and accepts it only if it holds SIGNER_ROLE.
- The [setup transaction](https://etherscan.io/tx/0x5a9158ac02ea77d8bc9c29d4ecc6313846fbf270f5e8f3c798ccb512cc35c473) granted the signer role; that key and the admin still hold their roles.

## Reviewer notes

### Mechanism

claimAndTransfer (Fightout_Fighter_NFT.sol, lines 389-411) requires from == msg.sender and the next per-sender nonce, then _verifySignature (lines 610-617) builds an EIP-712 digest over (from, to, userNonce, nftDbId) with this proxy's domain, recovers it with ECDSAUpgradeable.recover (line 651) and returns hasRole(SIGNER_ROLE, signer). On success it mints the next token id and calls purchaseContract.fighterNFTClaim. Under EIP-8151 a signer whose account has real code recovers nothing, so hasRole is false and every claim reverts with InvalidSignature. The setup transaction at block 19,809,189 granted SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd and DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960; both still hold them at the block (hasRole), and both are accounts without code. getRoleAdmin(SIGNER_ROLE) is DEFAULT_ADMIN_ROLE, so the admin can grantRole/revokeRole (AccessControlUpgradeable lines 151-168) or use grantRolesInBatch/revokeRolesInBatch. MINTER_ROLE minting (mint, line 309) is separate and takes no signature. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSAUpgradeable.recover only (lines 610-617, 651).
- Ruled out: a dormant path: paused() is false at the block and the admin and signer still hold their roles.
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover directly (ECDSAUpgradeable line 139), forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
