---
id: box-34930674-rotate-signer-before-migrating
format: 2
title: Black Box NFT mints stop if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can grant the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  name: BOX
  code: verified
  code_url: https://etherscan.io/address/0x349306747a816d379d69efd416ce0be4ae5c0cb2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant SIGNER to a key that stays an ordinary account, and revoke the old one, before the signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  file: contracts/Box.sol
  line: 260
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  file: contracts/Box.sol
  line: 261
  has: require(hasRole(SIGNER, signer), "Invalid signature");
  says: the recovered address must hold the SIGNER role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  file: contracts/Box.sol
  lines:
  - 249
  - 264
  has: require(msg.value == value, "Invalid value");
  says: the buyer pays value in ETH, the token is minted and the ETH is forwarded
  for:
  - what
- id: grant
  source: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role's admin grants the role by a direct call
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 160
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role's admin revokes the role by a direct call
  for:
  - action
- id: roleadmin
  call: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role (DEFAULT_ADMIN_ROLE) administers SIGNER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x9eb8ceee8fb87f280d08fc3a8b523488b49abfff'
  is: true
  says: the deployer holds SIGNER
  for:
  - evidence-2
- id: admin
  call: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9eb8ceee8fb87f280d08fc3a8b523488b49abfff'
  is: true
  says: the deployer holds the admin role
  for:
  - action
  - evidence-2
  - what
- id: eoa
  code: '0x9eb8ceee8fb87f280d08fc3a8b523488b49abfff'
  is: empty
  says: the deployer's account has no code
  for:
  - evidence-2
- id: ownerl2
  storage: '0x349306747a816d379d69efd416ce0be4ae5c0cb2'
  slot: 11
  is: '0x0000000000000000000000009eb8ceee8fb87f280d08fc3a8b523488b49abfff'
  says: mint proceeds go to the deployer's account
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
- who: r-34930674, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BOX, used alone, mints only through permitMintForEthers, which accepts a voucher when plain ecrecover
    returns a holder of the SIGNER role, with no ERC-1271 path; there is no pause, window or cap, so the path is
    live. A signer whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL,
    re-rated from LOW: the admin, a live EOA that also holds SIGNER, grants the role to another key first. The refuter
    agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover then SIGNER role, sole mint path with no pause or cap (live), live admin holds and grants SIGNER. INFORMATIONAL PQ-17 fits."
  claims: "a9ae25bf29d6808c2072110cf4edefab5812791de2f4648054ec256985f341b2"
related: []
---

## What happens

This NFT mints a token to a buyer who pays ETH with a voucher signed by a holder of its SIGNER role, checked with ECDSA. If that holder's account takes real code, its vouchers stop counting; an EIP-7702 delegation keeps working. The admin can grant the role to another key.

## Evidence

- [permitMintForEthers](https://etherscan.io/address/0x349306747a816d379d69efd416ce0be4ae5c0cb2#code) recovers the voucher's signer with ECDSA and requires the SIGNER role.
- The [deployer's account](https://etherscan.io/address/0x9eb8ceee8fb87f280d08fc3a8b523488b49abfff) holds the admin and SIGNER roles and has no code; the admin role grants SIGNER.

## Reviewer notes

### Mechanism

permitMintForEthers (Box.sol, lines 241-269) requires msg.value == value, builds an EIP-712 hash over to, tokenId, value and the buyer's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271 path) and requires hasRole(SIGNER, signer). It then mints tokenId to `to` and forwards the ETH to the stored _ownerL2 (slot 11). The constructor grants DEFAULT_ADMIN_ROLE and SIGNER to the deployer (lines 185-186). getRoleAdmin(SIGNER) is DEFAULT_ADMIN_ROLE, so the admin can grantRole/revokeRole SIGNER by a direct call, which keeps working even after the admin's own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: permitMintForEthers calls ECDSA.recover only (line 260), no isValidSignature.
- Ruled out: a proxy or an implementation used by proxies: not a proxy, and the code tables list no proxies, delegates or copies running this code.
- Ruled out: a voucher checked later after the buyer already acted: the voucher is checked in the same call in which the buyer pays and mints, so a signer migrating takes nothing from a buyer.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: whether other accounts also hold SIGNER: the constructor's RoleGranted logs name only the deployer; later grants were not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
