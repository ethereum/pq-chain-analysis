---
id: inventoryupgradeablev2-00000089-rotate-signer-before-migrating
format: 2
title: NFT redemptions stop if the authorizer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer's account takes real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  name: InventoryUpgradeableV2
  code: verified
  code_url: https://etherscan.io/address/0x00f6f09be43d89b60fd5686ac74fb42e451c1a34#code
  proxy_of: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  copies: 2
  family: 17f837050add1c4cdc073c3a55c22db3
  upgradeable: 'yes'
  admin: '0xdf507f543dd1ef7276f1f454448e288a35f465ff'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Grant the redemption authorizer role to a new key and revoke the old one before the authorizer's account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  line: 49
  has: contract InventoryUpgradeableV2 is
  says: the implementation's verified contract name
  for:
  - name
- id: dest
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  line: 341
  has: if (_msgSender() != destination) {
  says: only the redemption's destination can submit it
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  lines:
  - 349
  - 356
  has: ECDSAUpgradeable.recover(
  says: the redemption's signer is recovered with ECDSA and checked for the authorizer role
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: rolecheck
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  lines:
  - 312
  - 316
  has: if(!hasRole(REDEMPTION_AUTHORIZER_ROLE, signer)) {
  says: the recovered signer must hold the redemption authorizer role, else the redemption reverts
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: members
  call: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xfc6e2506f6513cb52e80268a2453f6290f1186e6b678d18d99719f799ec59a65'
  is: 1
  says: one account holds the redemption authorizer role
  for:
  - evidence-1
  - what
- id: authorizer
  call: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xfc6e2506f6513cb52e80268a2453f6290f1186e6b678d18d99719f799ec59a65'
  - 0
  is: '0x2f59cbb979f70953d5b5fe3fe82919f334450b62'
  says: the redemption authorizer
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x2f59cbb979f70953d5b5fe3fe82919f334450b62'
  is: empty
  says: the authorizer's account has no code
  for:
  - evidence-1
  - what
- id: roleadmin
  call: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xfc6e2506f6513cb52e80268a2453f6290f1186e6b678d18d99719f799ec59a65'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the authorizer role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/openzeppelin-upgradeable-ds/AccessControlEnumerable2StepAdminTransferUpgradeableDS.sol
  lines:
  - 55
  - 69
  has: function revokeRole(bytes32 role, address account)
  says: the role's admin grants and revokes the authorizer role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin
  call: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xdf507f543dd1ef7276f1f454448e288a35f465ff'
  says: the default admin
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
  - whose
- id: safe
  call: '0xdf507f543dd1ef7276f1f454448e288a35f465ff'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe that needs 3 owner signatures
  for:
  - action
  - evidence-3
  - what
- id: upgrade
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  lines:
  - 304
  - 306
  has: _requireCallerIsAdmin();
  says: the default admin authorizes upgrades of the implementation
  for:
  - admin
  - evidence-3
  - what
  - whose
- id: inop
  source: '0x00f6f09be43d89b60fd5686ac74fb42e451c1a34'
  file: src/inventory/InventoryUpgradeableV2.sol
  lines:
  - 114
  - 118
  has: _upgradeToAndCallUUPS(INVENTORY_INOPERABLE_IMPLEMENTATION_ADDRESS, initCalldata, true);
  says: inoperable upgraders can only switch to a fixed inoperable implementation
  for:
  - evidence-3
- id: inopcount
  call: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2d518bdf6acae25bdbe1acf2dcb3a405eb8ac884a058c6fc1000eb1d9337844d'
  is: 5
  says: five accounts hold the inoperable upgrader role
  for:
  - evidence-3
- id: impl
  storage: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000000f6f09be43d89b60fd5686ac74fb42e451c1a34'
  says: the proxy runs the V2 implementation, not the inoperable one
  for:
  - what
- id: tx
  tx: '0x1efc235e58875cffbb5e00c24aae75ffb08301ffb44dd016aba0e7f00965f321'
  to: '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  ok: true
  says: a redeem721 call succeeded at block 25,871,029
  for:
  - evidence-2
  - what
- id: held
  call: '0x97ce1df8bf3eca004fa65e46b7538841a7f096d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00000089e8825c9a59b4503398faacf2e9a9cdb0'
  is: 999904
  says: the inventory holds 999,904 FreeNFT Discord Sticker tokens awaiting redemption
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000089, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: InventoryUpgradeableV2 proxy: redemptions need one authorizer''s ECDSA signature; live; the 3-of-4
    admin Safe can grant the role or upgrade. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: InventoryUpgradeableV2 proxy: redemptions need one authorizer's ECDSA signature; live; the 3-of-4 admin Safe can grant the role or upgrade. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "b76846ea7aca0b0da52c14ca3dddb1a1acfb7180d38a7917a4626f50e1510864"
related: []
---

## What happens

Users redeem NFTs held here with an ECDSA signature from the one redemption authorizer key; the path is live. If that key's account takes real code, redemptions stop until the admin Safe grants the role to a new key or upgrades the contract; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x00f6f09be43d89b60fd5686ac74fb42e451c1a34#code) recovers the signer with ECDSA and requires the redemption authorizer role, held by one account with no code.
- [A redemption](https://etherscan.io/tx/0x1efc235e58875cffbb5e00c24aae75ffb08301ffb44dd016aba0e7f00965f321) by its destination succeeded at block 25,871,029.
- The [admin Safe](https://etherscan.io/address/0xdf507f543dd1ef7276f1f454448e288a35f465ff) (3 signatures) grants the role and authorizes upgrades; five other accounts can only switch to an inoperable implementation.

## Reviewer notes

### Mechanism

redeem721, redeem721Batch and redeem1155 call _validateRedemption (lines 335-365): the caller must be the destination, the authorization must not be expired, ECDSAUpgradeable.recover (ecrecover, no ERC-1271 branch) must return an account with REDEMPTION_AUTHORIZER_ROLE, and the destination's nonce must match and is incremented; then the inventory transfers the NFTs it holds. The role's admin is DEFAULT_ADMIN_ROLE, held by a Safe 1.3.0 with threshold 3, which can grantRole/revokeRole the authorizer and authorizes UUPS upgrades (_authorizeUpgrade -> _requireCallerIsAdmin). INOPERABLE_UPGRADER_ROLE holders (5) can only call upgradeToInoperableImplementation, a circuit breaker to a fixed address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an authorizer with code: the verified source has no isValidSignature call; recovery is plain ecrecover (ECDSAUpgradeable line 152).
- Ruled out: a closed or paused path: the proxy points at the V2 implementation (not the inoperable one) at the block, the authorizer role has one member with no code, and a redemption succeeded at block 25,871,029; expiration and nonce are per authorization.
- Ruled out: a direct call that redeems without a signature: every redeem function goes through _validateRedemption; only the admin, by an upgrade, could move the NFTs otherwise.
- Ruled out: a rated issue under EIP-8151 alone: the recovery forwards all gas through Solidity's ecrecover, no fixed gas amount, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
