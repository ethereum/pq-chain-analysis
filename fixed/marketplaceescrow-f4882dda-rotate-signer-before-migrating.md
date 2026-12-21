---
id: marketplaceescrow-f4882dda-rotate-signer-before-migrating
format: 2
title: MarketplaceEscrow listing signers must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the listing key or an admin moves its account to real code; the admins can replace
  either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  name: MarketplaceEscrow
  code: verified
  code_url: https://etherscan.io/address/0xf4882ddae3a9347f3cef07110c60daae2be1a6bc#code
  copies: 2
  family: 240e5ee43ca4447a97d19e0de3f7981c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Before one of these accounts takes real code, replace it: grant/revokeRole for the listing key, addAdmin/removeAdmin
  for an admin.'
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  line: 86
  has: address signer = ECDSA.recover(digest, signature);
  says: buy recovers the listing voucher's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  line: 87
  has: require(hasRole(LISTING_SIGNER_ROLE, signer), "invalid listing signature");
  says: the recovered signer must hold the listing role
  for:
  - evidence-1
  - justification
  - what
- id: override
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  lines:
  - 119
  - 121
  has: return super.hasRole(role, account) || super.hasRole(DEFAULT_ADMIN_ROLE, account);
  says: an admin counts as holding every role, the listing role included
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  line: 98
  has: IERC721(v.nft).transferFrom(v.seller, msg.sender, v.tokenId);
  says: a valid listing moves the NFT from the seller to the buyer
  for:
  - what
- id: ozzero
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: grant
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 120
  - 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the holder of a role's admin role grants that role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 135
  - 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the holder of a role's admin role revokes that role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe3681d776f2c8f57a1f6e5747a84e9877a014479ef9fe597902cc8d4a12b23ea'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the listing role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: 'true'
  says: 0xc11bc3c2 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: empty
  says: the admin's account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c'
  is: 25
  says: the admin has sent 25 transactions
  for:
  - notes
- id: admin2
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfaa7914e27668bc989ca9643ef481dd375b9dead'
  is: 'true'
  says: 0xfaa7914e holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode2
  code: '0xfaa7914e27668bc989ca9643ef481dd375b9dead'
  is: empty
  says: admin 0xfaa7914e's account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin3
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb92b3f50aa792f560f584e0204cadb55b3b9df63'
  is: 'true'
  says: 0xb92b3f50 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode3
  code: '0xb92b3f50aa792f560f584e0204cadb55b3b9df63'
  is: empty
  says: admin 0xb92b3f50's account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin4
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3681a81b3225a293e5bf6be2970812b49fd06d1d'
  is: 'true'
  says: 0x3681a81b holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode4
  code: '0x3681a81b3225a293e5bf6be2970812b49fd06d1d'
  is: empty
  says: admin 0x3681a81b's account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addadmin
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  lines:
  - 124
  - 127
  has: function addAdmin(address wallet) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin adds another admin
  for:
  - action
  - evidence-2
  - justification
- id: removeadmin
  source: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  file: src/MarketplaceEscrow.sol
  lines:
  - 130
  - 133
  has: require(wallet != msg.sender, "cannot remove self");
  says: an admin removes any other admin
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe3681d776f2c8f57a1f6e5747a84e9877a014479ef9fe597902cc8d4a12b23ea'
  - '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: 'true'
  says: 0xe1e1af12 holds the listing role
  for:
  - action
  - what
- id: signernotadmin
  call: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: 'false'
  says: 0xe1e1af12 holds no admin role, so its listing role is its own
  for:
  - what
- id: signercode
  code: '0xe1e1af12dada663cf3905a6d2642e19f82d339f8'
  is: empty
  says: the listing signer's account has no code
  for:
  - what
- id: grantlog
  logs: '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25460981
  to: 25460981
  count: 2
  says: the constructor at block 25,460,981 granted the admin and listing roles
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4882ddae3a9347f3cef07110c60daae2be1a6bc'
  is: '0'
  says: the contract holds no USDC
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
- who: r-f4882dda, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarketplaceEscrow 0xf4882dda (verified, not a proxy, no pause). buy recovers the ListingVoucher
    signer with OZ ECDSA.recover (line 86) and requires hasRole(LISTING_SIGNER_ROLE, signer) (line 87). The hasRole
    override (lines 119-121) also accepts any DEFAULT_ADMIN_ROLE holder. A zero recovery reverts (ECDSA 190-192,
    277), and the code has no ERC-1271 path. At block 26,438,999 the listing key 0xe1e1af12 holds the listing role
    and no admin role. Admins 0xc11bc3c2, 0xfaa7914e, 0xb92b3f50 and 0x3681a81b each pass hasRole(0x0) = true, and
    all five accounts have no code. Any admin can replace the listing key with grantRole/revokeRole (the role''s
    admin is DEFAULT_ADMIN_ROLE) and can replace another admin with addAdmin/removeAdmin. Each of the five must
    rotate before its account takes real code. The contract is live. It holds no ETH and no USDC. Rated INFORMATIONAL
    PQ-17 rotate-signer-before-migrating. A refuter objected; the author corrected the card, and the refuter then
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: buy's ECDSA-only role check, voucher-local guards and pinned signer/admin reads establish the migration failure and available key rotation; no duplicate is filed."
  claims: "d32da5efb8a3b7885a5d95569854525f8d45b907914eb07254ad648210f330bc"
related: []
---

## What happens

MarketplaceEscrow sells an NFT on a signed listing; 0xe1e1af12 holds the listing role, and admins 0xc11bc3c2, 0xfaa7914e, 0xb92b3f50 and 0x3681a81b count as signers too. If one of these accounts takes real code, its listings stop verifying and purchases revert; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0xf4882ddae3a9347f3cef07110c60daae2be1a6bc#code) recovers the listing's signer with ECDSA and requires it to hold the listing or admin role; a zero recovery reverts.
- [grantRole, revokeRole, addAdmin, removeAdmin](https://etherscan.io/address/0xf4882ddae3a9347f3cef07110c60daae2be1a6bc#code) let those admins, accounts without code, replace the listing key or each other.

## Reviewer notes

### Mechanism

buy (MarketplaceEscrow, lines 60-116) checks that the listing id is unused, the deadline has not passed, the fee is at most 10% and the price is above zero, then builds the EIP-712 digest of the ListingVoucher and recovers its signer with OpenZeppelin ECDSA.recover (line 86). It requires hasRole(LISTING_SIGNER_ROLE, signer) (line 87); hasRole is overridden (lines 119-121) so that every DEFAULT_ADMIN_ROLE holder also passes. On success it marks the listing consumed, moves the NFT from the seller to the buyer (line 98) and pays the seller in ETH or an ERC-20, keeping the fee. ECDSA.recover forwards all gas to ecrecover and reverts with ECDSAInvalidSignature when it returns zero (ECDSA lines 190-192, 277). Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so every listing such a key signs reverts. At the block 0xe1e1af12 holds the listing role and no admin role, and 0xc11bc3c2, 0xfaa7914e, 0xb92b3f50 and 0x3681a81b hold DEFAULT_ADMIN_ROLE; all five accounts have no code, and each is accepted as a listing signer. DEFAULT_ADMIN_ROLE administers the listing role, so an admin can call grantRole and revokeRole to replace the listing key, and addAdmin and removeAdmin (which cannot remove the caller) to replace another admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature(bytes32,bytes) selector is not in the runtime code, and buy only compares the recovered address with the role.
- Ruled out: a direct path for the same act: buy is the only function that moves a seller's NFT, and it always needs a signed listing; cancelListing only marks a listing used.
- Ruled out: a voucher another party acted on: a buyer pays only inside buy, so a listing that stops verifying costs the buyer nothing.
- Ruled out: a closed or unused path: the contract is not a proxy, has no pause, and its listing signer and the four admins named hold their roles at the block.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
