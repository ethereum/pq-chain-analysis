---
id: fightout-fighter-nft-a9797109-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if the signer key moves to real code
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
  address: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  name: Fightout_Fighter_NFT
  code: verified
  code_url: https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code
  proxy_of: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim-check
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the claim signature verifies
  for:
  - evidence-1
  - what
  - whose
- id: claim-mint
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 405
  has: _claimAndTransfer(from, to, tokenId, _data.nftDbId);
  says: a verified claim gives the next token to the user's chosen receiver
  for:
  - what
  - whose
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with plain ECDSA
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
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 564
  - 571
  has: _grantRole(_roles[i], _addresses[i]);
  says: the default admin can grant roles, SIGNER_ROLE included
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 586
  - 593
  has: _revokeRole(_roles[i], _addresses[i]);
  says: the default admin can revoke roles
  for:
  - action
  - evidence-2
- id: signer-log
  logs: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809141
  to: 19809141
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  count: 1
  has: 42a362ff522225a173e2c9a82c390a76cb0d60dd
  says: the setup transaction granted SIGNER_ROLE to 0x42a362ff
  for:
  - evidence-2
  - what
- id: signer-holds
  call: '0xa9797109402c69308eb7bf75fe92a77111a98793'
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
  says: the signer key has no code at the block
  for:
  - what
- id: admin-log
  logs: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809141
  to: 19809141
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  count: 1
  has: e9fe8f50b348a630fc4bfdcc72c8cec412635960
  says: the setup transaction granted DEFAULT_ADMIN_ROLE to 0xe9fe8f50
  for:
  - evidence-2
- id: admin-holds
  call: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-nonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the default admin is an account that has sent transactions
  for:
  - action
- id: role-admin
  call: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - notes
- id: counter
  call: '0xa9797109402c69308eb7bf75fe92a77111a98793'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the next token id is still the first one
  for:
  - what
- id: unpaused
  call: '0xa9797109402c69308eb7bf75fe92a77111a98793'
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
- who: r-a9797109, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer requires an ECDSA-recovered SIGNER_ROLE holder (lines 400, 616, 651); live admin 0xe9fe8f50 can grant/revoke it; node reads match at block 26438999"
  claims: "7affa2bbc02f5dab5c176ad8729e5e0a02c36647cd1f54a671efc9e1c502893e"
related: []
---

## What happens

This fighter NFT lets a user claim a token when the Fightout signer key signs the claim with ECDSA. If that key's account takes real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working. No token has been claimed or minted here yet.

## Evidence

- The [verified source](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) recovers the claim signature with ECDSA and requires the recovered address to hold SIGNER_ROLE.
- The [setup transaction](https://etherscan.io/tx/0xd9bcc0b6c15bb20dc3b8e6231c58404fa0eee17d9d64eec31cf37c6f25ad5c26) gave SIGNER_ROLE to one key and the admin role, which can grant and revoke it, to another.

## Reviewer notes

### Mechanism

The beacon proxy runs Fightout_Fighter_NFT (beacon 0xfc71ada9, implementation 0x9e17cc70). claimAndTransfer (lines 389-411) requires from == msg.sender, a fresh per-user nonce, and _verifySignature (lines 610-617): an EIP-712 digest of the claim recovered with ECDSAUpgradeable.recover (line 651), which must hold SIGNER_ROLE. It then mints the next token id to the receiver and calls the purchase contract. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE; the admin can grant and revoke roles (grantRole/revokeRole in AccessControl, grantRolesInBatch and revokeRolesInBatch, lines 564-598). At block 26,438,999 0x42a362ff holds SIGNER_ROLE (no code, nonce 0) and 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE (no code, nonce 2); both were granted in the setup transaction at block 19,809,141. The contract is not paused and tokenIdCounter is 1, so no token has been claimed or minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignature only recovers with ECDSA and checks hasRole (lines 610-617, 651).
- Ruled out: a direct path for users: mint and batchMint need MINTER_ROLE, held by the purchase contract 0x68c4ff5b, not by the user; claimAndTransfer is the users' path.
- Ruled out: other SIGNER_ROLE holders granted after setup: the role is not enumerable and wider log reads were not made; the card names only the setup grant, which still holds at the block.
- Ruled out: a deployer still holding roles: 0x7ccf4750 (setup sender, beacon owner) holds neither SIGNER_ROLE nor DEFAULT_ADMIN_ROLE at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
