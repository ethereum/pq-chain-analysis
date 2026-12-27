---
id: companionnft-d2c710a1-rotate-signer-before-migrating
format: 2
title: Certificate NFT stops minting if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer's account takes real code; an admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  name: CompanionNFT
  code: verified
  code_url: https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant VOUCHER_SIGNER_ROLE to a new key and revoke the old one before the voucher signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: src/CompanionNFT.sol
  line: 81
  has: address signer = ECDSA.recover(digest, signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: src/CompanionNFT.sol
  line: 82
  has: require(hasRole(VOUCHER_SIGNER_ROLE, signer), "invalid voucher signature");
  says: the recovered address must hold the voucher signer role
  for:
  - evidence-1
  - justification
  - what
- id: override
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: src/CompanionNFT.sol
  line: 234
  has: return super.hasRole(role, account) || super.hasRole(DEFAULT_ADMIN_ROLE, account);
  says: an admin counts as holding every role, the voucher signer role included
  for:
  - what
- id: ozzero
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: grant
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes a role by a direct call
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9089c70e1cc864bea9e548485d837bd067c653ad269b11b56a2b917f24b7eca3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the voucher signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin
  call: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: true
  says: 0xc11b...807c holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
- id: admin-live
  nonce: '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: 25
  says: the admin key has sent 25 transactions
  for:
  - notes
- id: signer
  call: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9089c70e1cc864bea9e548485d837bd067c653ad269b11b56a2b917f24b7eca3'
  - '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: true
  says: 0xe1e1...39f8 holds the voucher signer role at the block
  for:
  - action
- id: signer-notadmin
  call: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: false
  says: the voucher signer is not an admin, so its role is its own
  for:
  - notes
- id: signer-eoa
  code: '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: empty
  says: the voucher signer is an account without code today
  for:
  - notes
- id: grants
  logs: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25460980
  to: 25460980
  count: 3
  says: 'the deployment granted three roles: admin to 0xc11b...807c, voucher signer and grade updater to 0xe1e1...39f8'
  for:
  - notes
- id: next
  call: '0xd2c710a1934a15ab62facacaae90f8e71f2c8543'
  fn: nextTokenId()(uint256)
  is: 1
  says: no token has been minted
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
- who: r-d2c710a1, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author and refuter agree: INFORMATIONAL PQ-17'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithVoucher needs a recovered signer with the voucher role; an admin key without code can grant it to a new key by a direct call: PQ-17, covered."
  claims: "916d90d9ac30fa991a38aa8c2742a98e8894f04239ad834dd13565d605d5644e"
related: []
---

## What happens

This NFT mints a certificate to a caller holding a voucher signed with ECDSA by a voucher signer or an admin. If that signer's account takes real code, its vouchers are refused until an admin grants the role to another key; an EIP-7702 delegation keeps working. Nothing has been minted yet.

## Evidence

- [mintWithVoucher](https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code) recovers the voucher's signer with ECDSA and requires it to hold the voucher signer role.
- The [admin](https://etherscan.io/address/0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c), a key account, can grant and revoke that role.

## Reviewer notes

### Mechanism

mintWithVoucher (CompanionNFT.sol, lines 61-98) checks the deadline, that the caller is voucher.to and that the asset is unminted, builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (line 81) and requires hasRole(VOUCHER_SIGNER_ROLE, signer) (line 82). hasRole is overridden (lines 233-235) so that any DEFAULT_ADMIN_ROLE holder also counts as a voucher signer. ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol lines 190-192), so under EIP-8151 a voucher from a signer with real code reverts. The role admin of VOUCHER_SIGNER_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin answers 0x0), and grantRole/revokeRole (AccessControl.sol lines 120, 135) are direct calls gated only by msg.sender's role, so an admin can rotate the signer before or after the migration. At block 26,438,999 the deployment's grants still hold: 0xc11b...807c is admin, 0xe1e1...39f8 holds the voucher signer role; both are accounts without code. nextTokenId is 1, so no voucher has ever been used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: mintWithVoucher has none (lines 81-82).
- Ruled out: a signature rechecked after others relied on it: the voucher is checked in the same call that mints, and the mint is not payable, so a holder of an unused voucher has paid nothing on it.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA, no fixed gas amount.
- Ruled out: unfixed: the key is replaced by an admin's direct call to grantRole, so the vouch is not needed to recover the service.
- Ruled out: other role holders: AccessControl here is not enumerable; the three RoleGranted events of the deployment transaction name only the two keys above, and later grants were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
