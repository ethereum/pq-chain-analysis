---
id: fightout-fighter-nft-eaa8864b-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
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
- id: team
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 59
  has: '@title Fightout Fighter NFT'
  says: the verified source names the contract a Fightout fighter NFT
  for:
  - project
  - what
- id: claim-sender
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 396
  has: if (from != msg.sender) revert InvalidUser();
  says: the claimant sends the claim itself
  for:
  - what
- id: verify
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 564
  - 576
  has: external onlyRole(DEFAULT_ADMIN_ROLE){
  says: the default admin can grant roles in batch, including SIGNER_ROLE
  for:
  - action
  - justification
- id: role-admin
  call: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - notes
- id: setup-tx
  tx: '0x28a8e34e6ef11e148deecff3e440cfb9b5ca7bd921d6a7dcc6fad0aabc15970e'
  ok: true
  says: the transaction that created and set up this proxy succeeded
  for:
  - evidence-2
- id: signer-log
  logs: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809161
  to: 19809161
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000042a362ff522225a173e2c9a82c390a76cb0d60dd'
  count: 1
  says: setup granted SIGNER_ROLE to 0x42a362ff
  for:
  - evidence-2
- id: admin-log
  logs: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809161
  to: 19809161
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000e9fe8f50b348a630fc4bfdcc72c8cec412635960'
  count: 1
  says: setup granted DEFAULT_ADMIN_ROLE to 0xe9fe8f50
  for:
  - evidence-2
- id: signer-now
  call: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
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
- id: signer-code
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer is an account without code at the block
  for:
  - notes
- id: admin-now
  call: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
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
- id: admin-nonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: not-paused
  call: '0xeaa8864bf6e27189ba3cf3154c58a08e198cbcbb'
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
- who: r-eaa8864b, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer requires an ECDSA signature from a SIGNER_ROLE holder (lines 400, 616, 651); the live admin can grant SIGNER_ROLE again; paused() is false at the block"
  claims: "fbab94f0b616c8eb81dc72e805728c523f82cc62a17315b90ff36f2889212726"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a token when a key holding the signer role signs the claim with ECDSA. If that key's account moves to real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the signer with ECDSA and requires it to hold SIGNER_ROLE.
- [The setup transaction](https://etherscan.io/tx/0x28a8e34e6ef11e148deecff3e440cfb9b5ca7bd921d6a7dcc6fad0aabc15970e) grants the signer and admin roles; both still hold them.

## Reviewer notes

### Mechanism

claimAndTransfer (lines 389-411) requires from == msg.sender and the next per-user nonce, then _verifySignature (lines 610-617) builds the EIP-712 digest of the claim (domain FightoutNFT, version 1, chain 1, this proxy), recovers it with ECDSAUpgradeable.recover (line 651) and returns hasRole(SIGNER_ROLE, signer). The proxy's setup transaction (block 19,809,161) granted SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd and DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960; both hold them at the block and both are accounts without code. DEFAULT_ADMIN_ROLE is the admin of SIGNER_ROLE, so the admin can grant the role to a new key with grantRole or grantRolesInBatch and revoke the old one. The contract is not paused and its token counter stands at 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignature recovers with ECDSA only and checks the role (lines 610-617, 651).
- Ruled out: a fixed gas amount: the recovery is the library's ecrecover call, with no gas constant (ECDSAUpgradeable line 139).
- Ruled out: a paused or closed path: paused() is false at the block.
- Ruled out: a direct path without a signature: mint (line 309) is restricted to MINTER_ROLE, granted at setup to the purchase contract 0x68c4ff5b48418011db2466bae7238d86483be1fb; users cannot claim without the signer.
- Ruled out: sibling Fightout fighter proxies of the same beacon have their own roles and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
