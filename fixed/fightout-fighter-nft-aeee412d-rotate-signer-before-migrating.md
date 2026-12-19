---
id: fightout-fighter-nft-aeee412d-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeee412dc739f384ac9f02bfa0120114eeba1792'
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
action: Grant SIGNER_ROLE to a new key and revoke the old one before the current signer's account moves to real
  code.
evidence_level: source
checks:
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
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the signature check passes
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 564
  - 571
  has: _grantRole(_roles[i], _addresses[i]);
  says: grantRolesInBatch lets the default admin grant any role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xaeee412dc739f384ac9f02bfa0120114eeba1792'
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
- id: signer
  call: '0xaeee412dc739f384ac9f02bfa0120114eeba1792'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - action
- id: counter
  call: '0xaeee412dc739f384ac9f02bfa0120114eeba1792'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the token counter is still 1
  for:
  - what
- id: counter-init
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 264
  has: tokenIdCounter.increment();
  says: setup moves the counter to 1
  for:
  - what
- id: counter-claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 403
  - 404
  has: tokenIdCounter.increment();
  says: each claim increments the counter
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
  - what
- id: name
  call: '0xaeee412dc739f384ac9f02bfa0120114eeba1792'
  fn: name()(string)
  is: Fightout Troy Cage NFT
  says: the token's on-chain name names Fightout
  for:
  - project
- id: counter-mint
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 310
  - 311
  has: tokenIdCounter.increment();
  says: each mint increments the counter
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
- who: r-aeee412d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer needs an ECDSA signature from a SIGNER_ROLE holder (lines 400, 616, 651); the live default admin can rotate it via grantRolesInBatch (564-571)"
  claims: "77ed70db6e7dc0d4b5d45deb5be2e278470a7de0cf9f5941901d0877e3131aa5"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a token when a key holding the signer role signs the claim with ECDSA. If that key's account moves to real code, claims stop; an EIP-7702 delegation keeps working. No token has been minted or claimed here yet.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim's signer with ECDSA and requires it to hold the signer role.
- [The admin](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) can grant and revoke roles in batch, so the signer key can be replaced.

## Reviewer notes

### Mechanism

claimAndTransfer (lines 389-411) checks msg.sender is the claim's from, increments a per-user nonce, then _verifySignature (lines 610-617) builds an EIP-712 digest and recovers the signer with ECDSAUpgradeable.recover (line 651), returning hasRole(SIGNER_ROLE, signer). The proxy's setup transaction granted SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd and DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960; hasRole confirms both at the block, and the role admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE. The admin can replace the signer with grantRolesInBatch and revokeRolesInBatch (lines 564-598) or grantRole and revokeRole. The beacon owner 0x7ccf47509cdb15fa2290528ec71128b18b0e8792 can also upgrade the code. tokenIdCounter is 1, its value after setup, so nothing has been minted or claimed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSA recovery only (lines 610-617, 651).
- Ruled out: a direct path for claims: mint and batchMint need MINTER_ROLE, held by the purchase contract 0x68c4ff5b48418011db2466bae7238d86483be1fb; a user's own claim has no path without the signature.
- Ruled out: a rated issue: nothing breaks under the change unless the signer key's account moves to real code; no gas amount is fixed in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
