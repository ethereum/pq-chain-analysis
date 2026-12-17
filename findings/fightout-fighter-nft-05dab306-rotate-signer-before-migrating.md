---
id: fightout-fighter-nft-05dab306-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claim signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer key moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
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
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer refuses a claim whose signature does not verify
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the claim signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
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
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant it to a new account
  for:
  - action
  - justification
- id: role-admin
  call: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
- id: signer-role
  call: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - justification
  - what
- id: admin-role
  call: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: admin-eoa
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the admin account has sent transactions
  for:
  - action
- id: log-signer
  logs: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809123
  to: 19809123
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000042a362ff522225a173e2c9a82c390a76cb0d60dd'
  count: 1
  says: the setup grants SIGNER_ROLE to 0x42a362ff
  for:
  - evidence-2
- id: log-admin
  logs: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809123
  to: 19809123
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000e9fe8f50b348a630fc4bfdcc72c8cec412635960'
  count: 1
  says: the setup grants DEFAULT_ADMIN_ROLE to 0xe9fe8f50
  for:
  - evidence-2
- id: setup-tx
  tx: '0x0e8ecca0e93099f8e00971d6f40c04b596278aa8150b3d9a3285b340ae8efffc'
  ok: true
  says: the setup transaction succeeded
  for:
  - evidence-2
- id: not-paused
  call: '0x05dab3069edab8a2a5ebd04aba9c1d13be568e9b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-05dab306, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer (line 400) accepts only an ECDSA-recovered SIGNER_ROLE holder (lines 616, 651); not paused, signer an EOA, admin can rotate the role, all read at the block"
  claims: "bae39f96d831cea516580e0e28738fb91cdaeea6257dd4fe3a98b8dfba9f1863"
related: []
---

## What happens

This fighter NFT lets a user claim and receive a new token when a holder of the signer role signs the claim with ECDSA. If the signer's account moves to real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim signature with ECDSA and requires the signer role.
- The [setup transaction](https://etherscan.io/tx/0x0e8ecca0e93099f8e00971d6f40c04b596278aa8150b3d9a3285b340ae8efffc) grants the signer role to one key and the admin role to another.

## Reviewer notes

### Mechanism

The address is a beacon proxy; the beacon 0xfc71ada9 returns implementation 0x9e17cc70 at the block. claimAndTransfer (lines 389-411) requires from == msg.sender, bumps the caller's nonce, then _verifySignature (lines 610-617) builds an EIP-712 digest and recovers it with ECDSAUpgradeable.recover (line 651, which calls ecrecover at ECDSAUpgradeable line 139), and accepts only if the recovered address has SIGNER_ROLE. On success it mints the next token id to the claimant and notifies the purchase contract. The setup transaction's RoleGranted logs grant SIGNER_ROLE to 0x42a362ff (an account with no code and nonce 0) and DEFAULT_ADMIN_ROLE to 0xe9fe8f50 (no code, nonce 2); hasRole confirms both at the block, and SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, so the admin can grant the role to a new key (grantRole, grantRolesInBatch) and revoke the old one. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignature only recovers with ECDSA and checks hasRole (lines 610-617, 651).
- Ruled out: a closed path: paused() is false at the block and the signer and admin keys hold their roles.
- Ruled out: a second way to mint: the purchase contract holds MINTER_ROLE and can call mint directly without a signature, so the signed claim is one of two minting paths.
- Ruled out: a fixed or tight gas amount: the recovery goes through the Solidity ecrecover call with all gas.
- Ruled out: replay on another contract or chain: the EIP-712 domain at the block names chain id 1 and this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
