---
id: migrationmanager-3f72ba80-rotate-signer-before-migrating
format: 2
title: NFT migration stops if its signer key moves to real code unreplaced
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  name: MigrationManager
  code: verified
  code_url: https://etherscan.io/address/0x66ab95ad100705503a583dc31c2f44eca35bb642#code
  proxy_of: '0x66ab95ad100705503a583dc31c2f44eca35bb642'
  copies: 2
  family: a9d7df86d4729a56d404e213f4736c5e
  upgradeable: 'yes'
  admin: '0x115601dfeff17ea5c1a9bfa83ad8ee3c1da41ac2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: migrate
  source: '0x66ab95ad100705503a583dc31c2f44eca35bb642'
  file: contracts/MigrationManager.sol
  lines:
  - 55
  - 58
  has: onlyAuthorized(request_, signature_) whenNotPaused nonReentrant
  says: migrate runs the signature check, the pause check and the reentrancy guard
  for:
  - what
- id: recover
  source: '0x66ab95ad100705503a583dc31c2f44eca35bb642'
  file: contracts/MigrationManager.sol
  line: 94
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the request's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x66ab95ad100705503a583dc31c2f44eca35bb642'
  file: contracts/MigrationManager.sol
  line: 95
  has: require(recoveredSigner == signer, 'Unauthorized request');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x66ab95ad100705503a583dc31c2f44eca35bb642'
  file: contracts/MigrationManager.sol
  lines:
  - 99
  - 101
  has: function setSigner(address signer_) public onlyAdmin {
  says: an admin can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: isadmin
  call: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  fn: isAdmin(address)(bool)
  args:
  - '0x390a262ef889a95597c8d555fa82cdc998b3494f'
  is: true
  says: this account is an admin of the contract at the block
  for:
  - action
  - evidence-2
  - justification
- id: adminlive
  nonce: '0x390a262ef889a95597c8d555fa82cdc998b3494f'
  is: 35
  says: the admin account has sent transactions
  for:
  - action
  - evidence-2
- id: signer
  call: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  fn: signer()(address)
  is: '0x9bdb374657d50f207612372c504cedeb77c4adee'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0x9bdb374657d50f207612372c504cedeb77c4adee'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: legacyname
  call: '0x916c6af08bf922eaf80c05975886c0a421c78a35'
  fn: name()(string)
  is: Steady Stack Titans
  says: the legacy Titans collection this contract takes in
  for:
  - what
- id: legacyset
  call: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  fn: legacyTitans()(address)
  is: '0x916c6af08bf922eaf80c05975886c0a421c78a35'
  says: the legacy Titans contract this contract uses
  for:
  - what
- id: legendsname
  call: '0xea14fb44f85650d06d505966b1d02ca1f599b823'
  fn: name()(string)
  is: Steady Stack Legends
  says: the legacy Legends collection this contract takes in
  for:
  - what
- id: legendsset
  call: '0x3f72ba80fa36938dbe9a78af6520bcec0392ca3f'
  fn: legacyLegends()(address)
  is: '0xea14fb44f85650d06d505966b1d02ca1f599b823'
  says: the legacy Legends contract this contract uses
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
- who: r-3f72ba80, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: MigrationManager migrate needs the stored signer''s ECDSA signature; an admin can
    setSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "0d3b80bd05211efbaf1160399a1337e617d82b447eda2f57ff1c575b81f78d8c"
related: []
---

## What happens

This contract swaps legacy Steady Stack Titans and Legends NFTs for new ones when a request carries an ECDSA signature from one stored signer key. It is not paused. If the signer's account takes real code, every request fails; an EIP-7702 delegation keeps working.

## Evidence

- [migrate](https://etherscan.io/address/0x66ab95ad100705503a583dc31c2f44eca35bb642#code) recovers the request's signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x66ab95ad100705503a583dc31c2f44eca35bb642#code) lets an admin replace the signer; [this account](https://etherscan.io/address/0x390a262ef889a95597c8d555fa82cdc998b3494f) is an admin.

## Reviewer notes

### Mechanism

migrate (MigrationManager.sol, lines 55-86) runs the onlyAuthorized modifier (lines 88-97): it hashes the request as EIP-712 typed data, recovers the signer with ECDSAUpgradeable.recover (ecrecover, line 139 of the library) and requires it to equal the stored signer. The function also has whenNotPaused and nonReentrant. It then pulls the caller's legacy NFTs and calls adminMint on the new Titans and Legends contracts, which list this proxy as an admin. setSigner (lines 99-101) is onlyAdmin; admins are a mapping set by setAdminPermissions. At the block the contract is not paused, the signer is an account with no code and nonce 0, and 0x390a...494f (no code, nonce 35) is an admin here and owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the modifier calls only ECDSAUpgradeable.recover (lines 88-97), and the source has no isValidSignature.
- Ruled out: a direct path without the signature: migrate is the only function that mints, and it always runs onlyAuthorized (line 58).
- Ruled out: a fixed gas amount: the library calls ecrecover as a Solidity builtin, which forwards the gas it needs.
- Ruled out: a closed path: paused() is false at the block, and a live admin can set or replace the signer.
- Ruled out: a value claim: the proxy holds 198 legacy Titans and 6,801 legacy Legends NFTs and no priced assets; whose they are is not settled here, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
