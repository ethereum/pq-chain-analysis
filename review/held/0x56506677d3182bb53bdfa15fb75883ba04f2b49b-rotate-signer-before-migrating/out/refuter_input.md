# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A closed token sale would refuse its signer key once it moves to real code

Contract: Diamond 0x56506677d3182bb53bdfa15fb75883ba04f2b49b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code)

Why this severity: Dormant: the sale has ended, but the launchpad's admins can reopen it with new code and must pick a usable key.

What happens: This sale lets buyers purchase early with a voucher the launchpad's signer key signs with ECDSA. The sale has ended and the launchpad no longer answers the signer lookup, so the voucher path is shut. Its admins can reopen it with new code; a signer that moved to real code would then be refused.

What the team can do: Before reopening this sale or restoring the signer lookup, point it at a signer key whose account has no real code.

Evidence:
- [checkSignature](https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code) recovers the voucher's signer with ecrecover and requires the key the launchpad names.
- [The launchpad](https://etherscan.io/address/0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8) has no signer lookup at the block, so a voucher check reverts.
- [diamondCut](https://etherscan.io/address/0x52c48588b57cc89969df052a01e3e17e8701828b#code) on the launchpad is open to its admin role, held among others by a 3-of-5 Safe.

# Sentences of What happens

- what-1: This sale lets buyers purchase early with a voucher the launchpad's signer key signs with ECDSA.  (checks: facet-buy, buy-gate, sig-path, ecdsa, supercharger)
- what-2: The sale has ended and the launchpad no longer answers the signer lookup, so the voucher path is shut.  (checks: ended, extend-src, start-src, start-gate, window, factory, no-getter, sig-reverts)
- what-3: Its admins can reopen it with new code; a signer that moved to real code would then be refused.  (checks: factory-cut-facet, factory-cut, admin-member, safe-threshold, diamond-owner, diamond-cut-facet, diamond-cut, ecdsa, sig-path)

# Other parts and their checks

- evidence-1: checks sig-path, ecdsa, facet-sig
- evidence-2: checks factory, no-getter, sig-reverts
- evidence-3: checks factory-cut-facet, factory-cut, admin-member, safe-threshold, safe-owners, safe-nonce
- justification: checks ended, no-getter, factory-cut, admin-member, diamond-owner
- action: checks factory-cut, admin-member, sig-path
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "Diamond", "proxy_of": "0x0c463fbecdcef78853059092df2daa824ba1c78c", "upgradeable": "yes"}

# The author's checks, as run

- [ok] facet-sig: the diamond routes checkSignature to LaunchPadProjectFacet
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "facetAddress(bytes4)(address)", "args": ["0xae0a4e50"], "is": "0x0c463fbecdcef78853059092df2daa824ba1c78c"}
    found: 0x0c463fbecdcef78853059092df2daa824ba1c78c
- [ok] facet-buy: the diamond routes buyTokensWithSupercharger to LaunchPadProjectFacet
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "facetAddress(bytes4)(address)", "args": ["0x29d1313b"], "is": "0x0c463fbecdcef78853059092df2daa824ba1c78c"}
    found: 0x0c463fbecdcef78853059092df2daa824ba1c78c
- [ok] sig-path: checkSignature asks the factory for the signer before recovering
    {"source": "0x0c463fbecdcef78853059092df2daa824ba1c78c", "file": "contracts/launchpad/facets/LaunchPadProjectFacet.sol", "lines": [111, 116], "has": "address signer = ILaunchPadQuerier(ds.launchPadFactory).getSignerAddress();"}
    found: contracts/launchpad/facets/LaunchPadProjectFacet.sol lines 111-116: function checkSignature(address wallet, uint256 tier, uint256 nonce, uint256 deadline, bytes memory signature) public vi
- [ok] buy-gate: the signed purchase is gated by the sale window
    {"source": "0x0c463fbecdcef78853059092df2daa824ba1c78c", "file": "contracts/launchpad/facets/LaunchPadProjectFacet.sol", "lines": [41, 52], "has": "whenSaleInProgress(getCurrentTier()) onlySupercharger nonReentrant"}
    found: contracts/launchpad/facets/LaunchPadProjectFacet.sol lines 41-52: function buyTokensWithSupercharger( ILaunchPadProject.BuyTokenInput memory input ) external payable override whenNotPaus
- [ok] window: the window closes at start plus duration
    {"source": "0x0c463fbecdcef78853059092df2daa824ba1c78c", "file": "contracts/launchpad/facets/LaunchPadProjectFacet.sol", "lines": [355, 364], "has": "block.timestamp <= ds.launchPadInfo.startTimestamp.add(ds.launchPadInfo.duration)"}
    found: contracts/launchpad/facets/LaunchPadProjectFacet.sol lines 355-364: modifier whenSaleInProgress(uint256 tier) { LibLaunchPadProjectStorage.DiamondStorage storage ds = LibLaunchPadProjectSt
- [ok] factory: the diamond's stored factory
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "getLaunchPadAddress()(address)", "is": "0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8"}
    found: 0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8
- [ok] no-getter: the factory has no facet for getSignerAddress
    {"call": "0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8", "fn": "facetAddress(bytes4)(address)", "args": ["0x1a296e02"], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] sig-reverts: checkSignature through the diamond reverts at the factory call, before any recovery
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "checkSignature(address,uint256,uint256,uint256,bytes)()", "args": ["0x4299a04862cbc95dd194c8bf0a5e3ac390d1fe95", 1, 0, 1800000000, "0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"], "reverts_with": "Diamond: Function does not exist"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Diamond: Function does not exist', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] ended: the sale has ended and its owner cannot extend it (EXTEND_DURATION_ERROR: Cannot extend duration after sale has ended)
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "extendDuration(uint256)()", "args": [100000000], "from": "0x4299a04862cbc95dd194c8bf0a5e3ac390d1fe95", "reverts_with": "0x6e6c8a650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002b43616e6e6f7420657874656e64206475726174696f6e2061667465722073616c652068617320656e646564"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x6e6c8a6500000000000000000000000000000000000000000000000000000000000000200000000000000000000000)
- [ok] extend-src: extendDuration only works before the end
    {"source": "0xb14d4f953624bed7e6861b806a964e439115b889", "file": "contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol", "lines": [116, 121], "has": "Cannot extend duration after sale has ended"}
    found: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol lines 116-121: function extendDuration(uint256 durationIncrease) external override onlyRole(LibLaunchPadProjectStorage.LAUNCHPAD_OWNER_
- [ok] start-src: updateStartTimestamp is gated by beforeSaleStart
    {"source": "0xb14d4f953624bed7e6861b806a964e439115b889", "file": "contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol", "line": 106, "has": "function updateStartTimestamp(uint256 newStartTimestamp) external override beforeSaleStart"}
    found: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol lines 106-106: function updateStartTimestamp(uint256 newStartTimestamp) external override beforeSaleStart onlyRole(LibLaunchPadProjectS
- [ok] start-gate: beforeSaleStart refuses once the sale has started
    {"source": "0xb14d4f953624bed7e6861b806a964e439115b889", "file": "contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol", "lines": [218, 222], "has": "require(block.timestamp < startTimestamp, \"Sale has started\");"}
    found: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol lines 218-222: modifier beforeSaleStart() { LibLaunchPadProjectStorage.DiamondStorage storage ds = LibLaunchPadProjectStorage.diamondSt
- [ok] diamond-owner: this diamond's diamondCut owner is the factory contract
    {"storage": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "slot": "0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320", "is": "0x000000000000000000000000b8d8701589ce9cecbcedc8dbdadff30e987ee0e8"}
    found: 0x000000000000000000000000b8d8701589ce9cecbcedc8dbdadff30e987ee0e8
- [ok] ecdsa: recoverSigner recovers the voucher's signer with ecrecover
    {"source": "0x0c463fbecdcef78853059092df2daa824ba1c78c", "file": "contracts/launchpad/facets/LaunchPadProjectFacet.sol", "lines": [261, 272], "has": "return ecrecover(message, v, r, s);"}
    found: contracts/launchpad/facets/LaunchPadProjectFacet.sol lines 261-272: function recoverSigner(bytes32 message, bytes memory signature) public pure returns (address) { require(signature.length
- [ok] supercharger: the signed early purchase is switched on
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "isSuperchargerEnabled()(bool)", "is": true}
    found: True
- [ok] factory-cut-facet: the launchpad routes diamondCut to DiamondCutAdminFacet
    {"call": "0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8", "fn": "facetAddress(bytes4)(address)", "args": ["0x1f931c1c"], "is": "0x52c48588b57cc89969df052a01e3e17e8701828b"}
    found: 0x52c48588b57cc89969df052a01e3e17e8701828b
- [ok] factory-cut: the launchpad's diamondCut is open to holders of its admin role
    {"source": "0x52c48588b57cc89969df052a01e3e17e8701828b", "file": "contracts/common/diamonds/facets/DiamondCutAdminFacet.sol", "lines": [21, 27], "has": "require(_hasRole(DEFAULT_ADMIN_ROLE, msg.sender) || msg.sender == address(this)"}
    found: contracts/common/diamonds/facets/DiamondCutAdminFacet.sol lines 21-27: function diamondCut(IDiamondCut.FacetCut[] calldata _diamondCut, address _init, bytes calldata _calldata) external onlyA
- [ok] admin-member: a holder of the launchpad's admin role
    {"call": "0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0"}
    found: 0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0
- [ok] safe-threshold: that admin is a Safe that needs three signatures
    {"call": "0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] safe-owners: the Safe has five owners
    {"call": "0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0", "fn": "getOwners()(address[])", "is": ["0xa1198aa72fbc54441585425c7beb8b266ddfb951", "0xf86807f86fd668a7665be5e3c0495e67ab8d4cbf", "0x9bd4923b9a0b21b8160b77cd008deee31157d9b1", "0xa99c602037f8e85a44bbe88f3c0ee3af60345b9b", "0x4db09171350be4f317a67223825abecc65482e32"]}
    found: ('0xa1198aa72fbc54441585425c7beb8b266ddfb951', '0xf86807f86fd668a7665be5e3c0495e67ab8d4cbf', '0x9bd4923b9a0b21b8160b77cd008deee31157d9b1', '0xa99c602037f8e85a44bbe88f3c0ee3af60345b9b', '0x4db09171350b
- [ok] safe-nonce: the Safe has executed 1,449 transactions: it is in use
    {"call": "0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0", "fn": "nonce()(uint256)", "is": 1449}
    found: 1449
- [ok] diamond-cut-facet: this sale routes diamondCut to DiamondCutFacet
    {"call": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "fn": "facetAddress(bytes4)(address)", "args": ["0x1f931c1c"], "is": "0xe2e237da290076922067123b7823986005ab6f76"}
    found: 0xe2e237da290076922067123b7823986005ab6f76
- [ok] diamond-cut: this sale's diamondCut is open only to its owner, which is the launchpad
    {"source": "0xe2e237da290076922067123b7823986005ab6f76", "file": "contracts/common/diamonds/facets/DiamondCutFacet.sol", "lines": [22, 25], "has": "LibDiamond.enforceIsContractOwner();"}
    found: contracts/common/diamonds/facets/DiamondCutFacet.sol lines 22-25: function diamondCut(FacetCut[] calldata _diamondCut, address _init, bytes calldata _calldata) external override { LibDia
- [ok] usdt: the sale holds 1 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x56506677d3182bb53bdfa15fb75883ba04f2b49b"], "is": 1000000}
    found: 1000000
- [ok] eth: the sale holds 0.0019 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x56506677d3182bb53bdfa15fb75883ba04f2b49b"], "is": 1927294733474411}
    found: 1927294733474411
- [ok] sold-token: the sale holds the 1,000 tokens it sold, for its buyers to claim
    {"call": "0x3d8578f8b0282ccf04b9dcbafe3451d328cae61c", "fn": "balanceOf(address)(uint256)", "args": ["0x56506677d3182bb53bdfa15fb75883ba04f2b49b"], "is": 1000000000000000000000}
    found: 1000000000000000000000
- [ok] diamond-name: the verified code at this address is the Diamond contract
    {"source": "0x56506677d3182bb53bdfa15fb75883ba04f2b49b", "file": "contracts/common/diamonds/Diamond.sol", "line": 14, "has": "contract Diamond {"}
    found: contracts/common/diamonds/Diamond.sol lines 14-14: contract Diamond {
