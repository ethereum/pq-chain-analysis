---
id: fightout-fighter-nft-2c1a47a0-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if the signer moves to real code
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
  address: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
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
action: Grant SIGNER_ROLE to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: a claim reverts unless the signature checks out
  for:
  - what
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the claim's signer is recovered with ECDSA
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
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant it to a new key
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke it from the old key
  for:
  - action
- id: roleadmin
  call: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - notes
- id: admin
  call: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe...5960 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: empty
  says: the admin has no code
  for:
  - notes
- id: adminnonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the admin has sent transactions
  for:
  - notes
- id: signer
  call: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a3...60dd holds SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: setup
  tx: '0x7969dd65d452f4cb344f9083ea3575e839aa19a6a285ee481072b657a9a8796d'
  ok: true
  says: the proxy's setup transaction succeeded
  for:
  - evidence-2
- id: signerlog
  logs: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809169
  to: 19809169
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000042a362ff522225a173e2c9a82c390a76cb0d60dd'
  count: 1
  says: the setup transaction's RoleGranted log gives SIGNER_ROLE to 0x42a3...60dd
  for:
  - evidence-2
- id: paused
  call: '0x2c1a47a015db9767ec508dd3ccba8bc95e389eec'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-2c1a47a0, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer needs an ECDSA signature from a SIGNER_ROLE holder (lines 400, 616, 651), and the live DEFAULT_ADMIN_ROLE key can grant and revoke that role"
  claims: "86afc0b6c14a2d80d3bd340489bdcbd12ce6b980b574a698e59592bec7e9c820"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a new token when a holder of the signer role signs the claim with ECDSA. If that signer moves its account to real code, claims fail; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim's signer with ECDSA and requires it to hold SIGNER_ROLE.
- [Setup transaction](https://etherscan.io/tx/0x7969dd65d452f4cb344f9083ea3575e839aa19a6a285ee481072b657a9a8796d) grants SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd, which still holds it.

## Reviewer notes

### Mechanism

claimAndTransfer (lines 389-411) requires from == msg.sender, the next per-user nonce and non-zero addresses, then calls _verifySignature (lines 610-617): it builds the EIP-712 digest of the claim (domain bound to the chain id and this proxy's address) and recovers it with ECDSAUpgradeable.recover (line 651), then returns hasRole(SIGNER_ROLE, signer). There is no ERC-1271 branch. The proxy's setup transaction at block 19,809,169 granted SIGNER_ROLE to 0x42a3...60dd and DEFAULT_ADMIN_ROLE to 0xe9fe...5960; both still hold them at the block, both have no code, and DEFAULT_ADMIN_ROLE is the admin of SIGNER_ROLE, so the admin can grantRole/revokeRole (or grantRolesInBatch/revokeRolesInBatch) to change the signer. The beacon's owner 0x7ccf...8792 can also replace the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only calls ECDSAUpgradeable.recover (lines 610-617, 651).
- Ruled out: a closed path: paused() is false at the block, so claims are open.
- Ruled out: a direct path: the purchase contract holds MINTER_ROLE and can mint without a signature (line 309), but claimAndTransfer itself needs the signer.
- Ruled out: a dead admin: DEFAULT_ADMIN_ROLE holder 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960 has no code and has sent 2 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
