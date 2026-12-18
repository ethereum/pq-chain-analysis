---
id: fightout-fighter-nft-3a53fc19-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claim signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer key moves to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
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
- id: claim
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: claimAndTransfer reverts unless the claim signature is valid
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the claim signer is recovered with plain ECDSA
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
- id: setup-signer
  logs: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809196
  to: 19809196
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  has: 42a362ff522225a173e2c9a82c390a76cb0d60dd
  says: the setup transaction grants SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd
  for:
  - evidence-2
- id: signer
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff522225a173e2c9a82c390a76cb0d60dd holds SIGNER_ROLE at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setup-admin
  logs: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809196
  to: 19809196
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  has: e9fe8f50b348a630fc4bfdcc72c8cec412635960
  says: the setup transaction grants DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960
  for:
  - notes
- id: admin
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: role-admin
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - action
- id: rotate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to a new key
  for:
  - action
  - justification
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role from the old key
  for:
  - notes
- id: counter
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: tokenIdCounter()(uint256)
  is: 1
  says: the token id counter is still at its starting value 1, so no NFT was minted or claimed
  for:
  - what
- id: paused
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: paused()(bool)
  is: false
  says: the proxy is not paused at the block
  for:
  - notes
- id: name
  call: '0x3a53fc192554fbf813d40fa8598c5d037f7038b6'
  fn: name()(string)
  is: Fightout Alice Michel NFT
  says: the token names Fightout on chain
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
- who: r-3a53fc19, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer accepts only an ECDSA-recovered SIGNER_ROLE holder (lines 400, 616, 651); signer and admin roles held at the block, and the admin can rotate it via grantRole/revokeRole"
  claims: "eca0a54c7b9bbfe16d76bd2b5ba4f6f7a828a7613aa8d8942c37bc1e1cc7310c"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a new NFT with a claim signed by a key holding the signer role. The signature is recovered with plain ECDSA, so a signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. No NFT has been minted or claimed here yet.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) needs a signature recovered with ECDSA from a holder of SIGNER_ROLE.
- [The setup transaction](https://etherscan.io/tx/0x42ad1f29d816ce647f82ec724735f6dfbcd4a9dcb8b89a2440e0c6b6139dc3ea) grants SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd, which still holds it.

## Reviewer notes

### Mechanism

claimAndTransfer (Fightout_Fighter_NFT.sol, lines 389-411) requires from == msg.sender and the next per-user nonce, then _verifySignature (lines 610-617) builds the EIP-712 digest of ClaimDetails and recovers it with ECDSAUpgradeable.recover (line 651), accepting it when hasRole(SIGNER_ROLE, signer). On success it mints the next token id to the claimant and calls the purchase contract. The setup transaction at block 19,809,196 granted SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd and DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960; hasRole confirms both at the block, and both accounts have no code. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, so the admin can grant the role to a new key with grantRole and revoke the old one with revokeRole or revokeRolesInBatch. The proxy is a beacon proxy; the beacon 0xfc71ada98afda0f95682b8b328ec688c8fed90f5 points to implementation 0x9e17cc7085ce189e305068650f01c3c0d3265c50 and its owner 0x7ccf47509cdb15fa2290528ec71128b18b0e8792 can upgrade it. tokenIdCounter is 1, its starting value, so nothing has been minted or claimed. The proxy is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _getSigner calls only ECDSAUpgradeable.recover (line 651), and _verifySignature only compares the recovered address with SIGNER_ROLE (line 616).
- Ruled out: a rated issue under the change alone: the recovery uses the precompile with all gas forwarded, and no transaction has claimed here (tokenIdCounter is 1), so no replay exists.
- Ruled out: a closed path: the proxy is not paused (paused() is false) and the signer role is held at the block.
- Ruled out: a direct user path to claim without a signature: mint and batchMint need MINTER_ROLE (line 309), held by the purchase contract set at setup; a user has none.
- Ruled out: the implementation itself: its own row was settled as removed; this card is about the proxy and its own roles.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
