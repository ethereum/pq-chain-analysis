---
id: marketplace-62e1f5b7-rotate-signer-before-migrating
format: 2
title: Physical-item sales stop if a shipping validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a shipping validator moves to real code; the owner can replace it with setRole.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0xde921ede3d22069b35dcb24aae1c478bf74fb061#code
  proxy_of: '0xde921ede3d22069b35dcb24aae1c478bf74fb061'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any shipping validator with setRole before that validator's account moves to real code.
evidence_level: source
checks:
- id: am1
  call: '0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937'
  fn: getAuctionManager(uint8)(address)
  args:
  - 1
  is: '0x097ba5e553ee4dc49fbfc28af766082248d09430'
  says: the fixed-price auction manager is FixedPrice 0x097ba5e5
  for:
  - evidence-1
  - what
- id: am0
  call: '0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937'
  fn: getAuctionManager(uint8)(address)
  args:
  - 0
  is: '0x0133dfb8d6658f689fca89057eed8964e66db3ae'
  says: the seller-selection auction manager is SellerSelection 0x0133dfb8
  for:
  - what
- id: deleg
  source: '0xde921ede3d22069b35dcb24aae1c478bf74fb061'
  file: src/Marketplace.sol
  line: 182
  has: auctionManager.functionDelegateCall(callData)
  says: the marketplace runs the auction manager by delegate call when executing
  for:
  - evidence-1
  - what
- id: phyg
  source: '0xde921ede3d22069b35dcb24aae1c478bf74fb061'
  file: src/Marketplace.sol
  line: 157
  has: IAuction.executePhygitalAuction.selector
  says: executePhygital calls the module's executePhygitalAuction
  for:
  - what
- id: fp-validate
  source: '0x097ba5e553ee4dc49fbfc28af766082248d09430'
  file: src/auctions/FixedPrice.sol
  line: 68
  has: ShippingValidator.validateShipping(shipping, listing.id, msg.sender, addressProvider.roleManager());
  says: a fixed-price physical sale checks the shipping signature
  for:
  - evidence-1
  - what
- id: ss-validate
  source: '0x0133dfb8d6658f689fca89057eed8964e66db3ae'
  file: src/auctions/SellerSelection.sol
  line: 79
  has: ShippingValidator.validateShipping(shipping, listing.id, bid.bidder, addressProvider.roleManager());
  says: a seller-selection physical sale checks the shipping signature
  for:
  - what
- id: recover
  source: '0x097ba5e553ee4dc49fbfc28af766082248d09430'
  file: src/libraries/ShippingValidator.sol
  line: 14
  has: return ECDSA.recover(messageHash, data.signature);
  says: the shipping signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x097ba5e553ee4dc49fbfc28af766082248d09430'
  file: src/libraries/ShippingValidator.sol
  lines:
  - 22
  - 23
  has: roleManager.hasRole(RoleManagerKeys.SHIPPING_VALIDATOR, signer);
  says: the recovered signer must hold the shipping validator role, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ap
  call: '0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937'
  fn: addressProvider()(address)
  is: '0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f'
  says: the marketplace's address provider
  for:
  - what
- id: rm
  call: '0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f'
  fn: get(bytes32)(address)
  args:
  - '0x524f4c455f4d414e414745520000000000000000000000000000000000000000'
  is: '0x43aef116d56e8dbb1c6b60e078d635936f01d61b'
  says: the role manager is 0x43aef116
  for:
  - what
- id: rm-impl
  storage: '0x43aef116d56e8dbb1c6b60e078d635936f01d61b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b34fc00c6de1785b7894fe04d2c1f79af3aee837'
  says: the role manager runs RoleManager 0xb34fc00c
  for:
  - what
- id: members
  call: '0x43aef116d56e8dbb1c6b60e078d635936f01d61b'
  fn: listRoleMembers(bytes32)(address[])
  args:
  - '0x5348495050494e475f56414c494441544f520000000000000000000000000000'
  is: []
  says: no account holds the shipping validator role at the block
  for:
  - evidence-2
  - what
- id: setrole
  source: '0xb34fc00c6de1785b7894fe04d2c1f79af3aee837'
  file: src/RoleManager.sol
  lines:
  - 58
  - 60
  has: function setRole(bytes32 role, address user, bool value) external onlyOwner {
  says: the owner adds or removes role members with setRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xde921ede3d22069b35dcb24aae1c478bf74fb061'
  file: src/access/SquadOwnableUpgradeable.sol
  line: 11
  has: if (msg.sender != addressProvider.owner()) revert Errors.NotAuthorized(msg.sender);
  says: onlyOwner means the address provider's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: apowner
  call: '0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f'
  fn: owner()(address)
  is: '0xd9eeda7dddb17e5f66059cf13971a4993c075406'
  says: the owner is 0xd9eeda7d
  for:
  - action
  - justification
  - what
- id: ownercode
  nonce: '0xd9eeda7dddb17e5f66059cf13971a4993c075406'
  min: 123
  says: the owner account has sent transactions, so it is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-62e1f5b7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The marketplace proxy delegate-calls its FixedPrice and SellerSelection modules; their physical-item
    sales recover an ECDSA shipping signature and require the signer to hold SHIPPING_VALIDATOR in the role manager,
    with no ERC-1271 path. It breaks only if a validator''s account moves to real code: a migration notice, INFORMATIONAL,
    PQ-17 (was LOW). At block 26,438,999 the role has no members, so physical-item sales are dormant; the address-provider
    owner (no code, 123 transactions) can add or replace a validator with setRole, and the card says so. Permit2-signed
    bids are Permit2''s own check and ruled out. The marketplace holds no ETH or USDC; whose stays empty. Refuter
    agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateShipping (ShippingValidator.sol:12-24) only ECDSA-recovers and checks a role that only the live owner can change with setRole (RoleManager.sol:58); the empty role and dormant path were read"
  claims: "e92cf27a1a1438fbc069da62c898e47ad49b22861b58942697a2df6097bb590a"
related: []
---

## What happens

This marketplace sells physical items only with a shipping-cost signature, recovered with ECDSA, from an account in the shipping validator role. No account holds that role at the block, so these sales are closed until the owner adds one. A validator whose account takes real code stops counting.

## Evidence

- [validateShipping](https://etherscan.io/address/0x097ba5e553ee4dc49fbfc28af766082248d09430#code) recovers the signer with ECDSA and requires the validator role; the marketplace runs it by delegate call.
- [listRoleMembers](https://etherscan.io/address/0x43aef116d56e8dbb1c6b60e078d635936f01d61b#readProxyContract) returns no shipping validator at the block; the owner-only setRole adds one.

## Reviewer notes

### Mechanism

Marketplace.executePhygital (implementation lines 150-163) builds a call to executePhygitalAuction and _execute delegate-calls the auction manager of the listing's type (line 182). Type 1 is FixedPrice 0x097ba5e5 and type 0 is SellerSelection 0x0133dfb8 at the block; both call ShippingValidator.validateShipping, which recovers an EIP-191 signature over (cost, buyer, listingId) with OpenZeppelin ECDSA.recover and requires roleManager.hasRole(SHIPPING_VALIDATOR, signer), else reverts. The role manager is read from the address provider 0x35fd9a66 (ROLE_MANAGER = 0x43aef116, a UUPS proxy to RoleManager 0xb34fc00c). setRole is onlyOwner, the owner being addressProvider.owner() = 0xd9eeda7d, an account without code that has sent 123 transactions. At the block the SHIPPING_VALIDATOR role has no members, so every phygital purchase reverts; the owner can add a validator. Listings 1 to 9 read at the block are all non-phygital; listing 10 does not exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: validateShipping only recovers and checks the role (ShippingValidator lines 12-24).
- Ruled out: the non-phygital paths: FixedPrice.executeAuction takes payment from msg.sender with no signature; SellerSelection bids go through Permit2's permitWitnessTransferFrom, whose signature check is Permit2's, not this contract's.
- Ruled out: funds at stake here: the marketplace holds 0 ETH and 0 USDC (the payment token) at the block; phygital payments go to the escrow.
- Ruled out: the FixedPrice module address alone: its row was removed as not in use alone; its check runs here by delegate call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
