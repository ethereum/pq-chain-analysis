# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Physical-item sales stop if a shipping validator's account takes real code

Contract: Marketplace 0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xde921ede3d22069b35dcb24aae1c478bf74fb061#code)

Why this severity: Breaks only if a shipping validator moves to real code; the owner can replace it with setRole.

What happens: This marketplace sells physical items only with a shipping-cost signature, recovered with ECDSA, from an account in the shipping validator role. No account holds that role at the block, so these sales are closed until the owner adds one. A validator whose account takes real code stops counting.

What the team can do: Replace any shipping validator with setRole before that validator's account moves to real code.

Evidence:
- [validateShipping](https://etherscan.io/address/0x097ba5e553ee4dc49fbfc28af766082248d09430#code) recovers the signer with ECDSA and requires the validator role; the marketplace runs it by delegate call.
- [listRoleMembers](https://etherscan.io/address/0x43aef116d56e8dbb1c6b60e078d635936f01d61b#readProxyContract) returns no shipping validator at the block; the owner-only setRole adds one.

# Sentences of What happens

- what-1: This marketplace sells physical items only with a shipping-cost signature, recovered with ECDSA, from an account in the shipping validator role.  (checks: am0, am1, deleg, phyg, fp-validate, ss-validate, recover, role, ap, rm)
- what-2: No account holds that role at the block, so these sales are closed until the owner adds one.  (checks: members, rm-impl, setrole, onlyowner, apowner)
- what-3: A validator whose account takes real code stops counting.  (checks: recover, role)

# Other parts and their checks

- evidence-1: checks recover, role, fp-validate, deleg, am1
- evidence-2: checks members, setrole, onlyowner
- justification: checks recover, role, setrole, onlyowner, apowner
- action: checks setrole, onlyowner, apowner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] am1: the fixed-price auction manager is FixedPrice 0x097ba5e5
    {"call": "0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937", "fn": "getAuctionManager(uint8)(address)", "args": [1], "is": "0x097ba5e553ee4dc49fbfc28af766082248d09430"}
    found: 0x097ba5e553ee4dc49fbfc28af766082248d09430
- [ok] am0: the seller-selection auction manager is SellerSelection 0x0133dfb8
    {"call": "0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937", "fn": "getAuctionManager(uint8)(address)", "args": [0], "is": "0x0133dfb8d6658f689fca89057eed8964e66db3ae"}
    found: 0x0133dfb8d6658f689fca89057eed8964e66db3ae
- [ok] deleg: the marketplace runs the auction manager by delegate call when executing
    {"source": "0xde921ede3d22069b35dcb24aae1c478bf74fb061", "file": "src/Marketplace.sol", "line": 182, "has": "auctionManager.functionDelegateCall(callData)"}
    found: src/Marketplace.sol lines 182-182: bytes memory result = auctionManager.functionDelegateCall(callData);
- [ok] phyg: executePhygital calls the module's executePhygitalAuction
    {"source": "0xde921ede3d22069b35dcb24aae1c478bf74fb061", "file": "src/Marketplace.sol", "line": 157, "has": "IAuction.executePhygitalAuction.selector"}
    found: src/Marketplace.sol lines 157-157: IAuction.executePhygitalAuction.selector, listing, shippingMeta, _listingsState[listing.id].content, data
- [ok] fp-validate: a fixed-price physical sale checks the shipping signature
    {"source": "0x097ba5e553ee4dc49fbfc28af766082248d09430", "file": "src/auctions/FixedPrice.sol", "line": 68, "has": "ShippingValidator.validateShipping(shipping, listing.id, msg.sender, addressProvider.roleManager());"}
    found: src/auctions/FixedPrice.sol lines 68-68: ShippingValidator.validateShipping(shipping, listing.id, msg.sender, addressProvider.roleManager());
- [ok] ss-validate: a seller-selection physical sale checks the shipping signature
    {"source": "0x0133dfb8d6658f689fca89057eed8964e66db3ae", "file": "src/auctions/SellerSelection.sol", "line": 79, "has": "ShippingValidator.validateShipping(shipping, listing.id, bid.bidder, addressProvider.roleManager());"}
    found: src/auctions/SellerSelection.sol lines 79-79: ShippingValidator.validateShipping(shipping, listing.id, bid.bidder, addressProvider.roleManager());
- [ok] recover: the shipping signer is recovered with ECDSA
    {"source": "0x097ba5e553ee4dc49fbfc28af766082248d09430", "file": "src/libraries/ShippingValidator.sol", "line": 14, "has": "return ECDSA.recover(messageHash, data.signature);"}
    found: src/libraries/ShippingValidator.sol lines 14-14: return ECDSA.recover(messageHash, data.signature);
- [ok] role: the recovered signer must hold the shipping validator role, else the call reverts
    {"source": "0x097ba5e553ee4dc49fbfc28af766082248d09430", "file": "src/libraries/ShippingValidator.sol", "lines": [22, 23], "has": "roleManager.hasRole(RoleManagerKeys.SHIPPING_VALIDATOR, signer);"}
    found: src/libraries/ShippingValidator.sol lines 22-23: bool isValid = roleManager.hasRole(RoleManagerKeys.SHIPPING_VALIDATOR, signer); if (!isValid) revert Errors.Unauthorized
- [ok] ap: the marketplace's address provider
    {"call": "0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937", "fn": "addressProvider()(address)", "is": "0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f"}
    found: 0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f
- [ok] rm: the role manager is 0x43aef116
    {"call": "0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f", "fn": "get(bytes32)(address)", "args": ["0x524f4c455f4d414e414745520000000000000000000000000000000000000000"], "is": "0x43aef116d56e8dbb1c6b60e078d635936f01d61b"}
    found: 0x43aef116d56e8dbb1c6b60e078d635936f01d61b
- [ok] rm-impl: the role manager runs RoleManager 0xb34fc00c
    {"storage": "0x43aef116d56e8dbb1c6b60e078d635936f01d61b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000b34fc00c6de1785b7894fe04d2c1f79af3aee837"}
    found: 0x000000000000000000000000b34fc00c6de1785b7894fe04d2c1f79af3aee837
- [ok] members: no account holds the shipping validator role at the block
    {"call": "0x43aef116d56e8dbb1c6b60e078d635936f01d61b", "fn": "listRoleMembers(bytes32)(address[])", "args": ["0x5348495050494e475f56414c494441544f520000000000000000000000000000"], "is": []}
    found: ()
- [ok] setrole: the owner adds or removes role members with setRole
    {"source": "0xb34fc00c6de1785b7894fe04d2c1f79af3aee837", "file": "src/RoleManager.sol", "lines": [58, 60], "has": "function setRole(bytes32 role, address user, bool value) external onlyOwner {"}
    found: src/RoleManager.sol lines 58-60: function setRole(bytes32 role, address user, bool value) external onlyOwner { if (value) { if (!_roleMembers[role].add(u
- [ok] onlyowner: onlyOwner means the address provider's owner
    {"source": "0xde921ede3d22069b35dcb24aae1c478bf74fb061", "file": "src/access/SquadOwnableUpgradeable.sol", "line": 11, "has": "if (msg.sender != addressProvider.owner()) revert Errors.NotAuthorized(msg.sender);"}
    found: src/access/SquadOwnableUpgradeable.sol lines 11-11: if (msg.sender != addressProvider.owner()) revert Errors.NotAuthorized(msg.sender);
- [ok] apowner: the owner is 0xd9eeda7d
    {"call": "0x35fd9a66daf1f151a2c6c84edc99c84e8c9b410f", "fn": "owner()(address)", "is": "0xd9eeda7dddb17e5f66059cf13971a4993c075406"}
    found: 0xd9eeda7dddb17e5f66059cf13971a4993c075406
- [ok] ownercode: the owner account has sent transactions, so it is live
    {"nonce": "0xd9eeda7dddb17e5f66059cf13971a4993c075406", "min": 123}
    found: 123
