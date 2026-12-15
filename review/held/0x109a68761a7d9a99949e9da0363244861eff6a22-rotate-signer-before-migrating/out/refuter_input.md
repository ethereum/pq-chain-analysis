# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sixth Society NFT sale: replace the operator key before it moves to real code

Contract: SixthSocietyNFTSaleWithSig 0x109a68761a7d9a99949e9da0363244861eff6a22
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code)

Why this severity: Nothing breaks until the operator account moves to real code, and the admin can grant the role to another key first.

What happens: Buyers pay through buy only with an ECDSA signature from a holder of the operator role; the code never asks a signer with code. If the operator's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale used on record has no NFTs left at its holder.

What the team can do: Grant the operator role to another key with grantRole before the current operator's account moves to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code) recovers the signature with ecrecover and accepts it only from a holder of the operator role.
- A [purchase](https://etherscan.io/tx/0x4f7bd76ed8034309b66ec23fd9b026b613e67f4814a46cd5ac0912faf7a99a9d) carries a signature of 0x39b0…7af2, an account without code that holds the operator role.
- The admin [0x329a…42bf](https://etherscan.io/address/0x329a8a9e8c4d69a288db0f831da9acd9518142bf), an account without code, can grant and revoke the operator role.

# Sentences of What happens

- what-1: Buyers pay through buy only with an ECDSA signature from a holder of the operator role; the code never asks a signer with code.  (checks: ecdsa, role, buycall, no-1271, no-1271-legacy)
- what-2: If the operator's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, role)
- what-3: The sale used on record has no NFTs left at its holder.  (checks: sale, holder-balance)

# Other parts and their checks

- evidence-1: checks ecdsa, role, buycall
- evidence-2: checks buytx, recovered, signer-role, signer-eoa
- evidence-3: checks grant, revoke, roleadmin, admin, admin-eoa
- justification: checks ecdsa, role, grant, roleadmin, admin
- action: checks grant, roleadmin, admin, signer-role
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: _verifySignature recovers the signer with ecrecover
    {"source": "0x109a68761a7d9a99949e9da0363244861eff6a22", "file": "SixthSocietyNFTSaleWithSig.sol", "line": 2654, "has": "address recoveredAddress = ecrecover("}
    found: SixthSocietyNFTSaleWithSig.sol lines 2654-2654: address recoveredAddress = ecrecover(
- [ok] role: the signature is refused unless the recovered address holds the operator role
    {"source": "0x109a68761a7d9a99949e9da0363244861eff6a22", "file": "SixthSocietyNFTSaleWithSig.sol", "line": 2662, "has": "!hasRole(OPERATOR_ROLE, recoveredAddress)"}
    found: SixthSocietyNFTSaleWithSig.sol lines 2662-2662: !hasRole(OPERATOR_ROLE, recoveredAddress)
- [ok] buycall: buy requires that signature check
    {"source": "0x109a68761a7d9a99949e9da0363244861eff6a22", "file": "SixthSocietyNFTSaleWithSig.sol", "line": 3000, "has": "_verifySignature(nftAddr, _msgSender(), buyNFTWithSig),"}
    found: SixthSocietyNFTSaleWithSig.sol lines 3000-3000: _verifySignature(nftAddr, _msgSender(), buyNFTWithSig),
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x109a68761a7d9a99949e9da0363244861eff6a22", "has": "1626ba7e", "absent": true}
    found: absent in 15,394 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x109a68761a7d9a99949e9da0363244861eff6a22", "has": "20c13b0b", "absent": true}
    found: absent in 15,394 bytes
- [ok] grant: grantRole gives a role, callable by a holder of that role's admin role
    {"source": "0x109a68761a7d9a99949e9da0363244861eff6a22", "file": "SixthSocietyNFTSaleWithSig.sol", "line": 1201, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: SixthSocietyNFTSaleWithSig.sol lines 1201-1201: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] revoke: revokeRole removes a role, callable by a holder of that role's admin role
    {"source": "0x109a68761a7d9a99949e9da0363244861eff6a22", "file": "SixthSocietyNFTSaleWithSig.sol", "line": 1216, "has": "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: SixthSocietyNFTSaleWithSig.sol lines 1216-1216: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] roleadmin: the operator role is administered by the default admin role
    {"call": "0x109a68761a7d9a99949e9da0363244861eff6a22", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0x329a…42bf holds the default admin role
    {"call": "0x109a68761a7d9a99949e9da0363244861eff6a22", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x329a8a9e8c4d69a288db0f831da9acd9518142bf"], "is": true}
    found: True
- [ok] admin-eoa: the admin account has no code
    {"code": "0x329a8a9e8c4d69a288db0f831da9acd9518142bf", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-role: 0x39b0…7af2 holds the operator role
    {"call": "0x109a68761a7d9a99949e9da0363244861eff6a22", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0x39b0b692e72519b745064938c850df8029847af2"], "is": true}
    found: True
- [ok] signer-eoa: the operator account has no code
    {"code": "0x39b0b692e72519b745064938c850df8029847af2", "is": "empty"}
    found: empty, 0 bytes
- [ok] buytx: a buy call to this contract succeeded
    {"tx": "0x4f7bd76ed8034309b66ec23fd9b026b613e67f4814a46cd5ac0912faf7a99a9d", "to": "0x109a68761a7d9a99949e9da0363244861eff6a22", "ok": true}
    found: block 16,683,507, to 0x109a68761a7d9a99949e9da0363244861eff6a22, succeeded
- [ok] recovered: that purchase's digest and signature recover 0x39b0…7af2
    {"call": "0x0000000000000000000000000000000000000001", "data": "0xc1293446634957cc5f39ac11e8c976929aca165643dd764c8f2136772f4dd443000000000000000000000000000000000000000000000000000000000000001c2052baa1ee211af982d66b4d5b1e6764371d9d016e984130c48754bf883fa34518e5fb15117ccf0e721137b9a762cdb49c1b10e2fe0554618302d2bb40e22d92", "is": "0x00000000000000000000000039b0b692e72519b745064938c850df8029847af2"}
    found: 0x00000000000000000000000039b0b692e72519b745064938c850df8029847af2
- [ok] sale: the sale for the NFT bought in that purchase is set, with holder 0x2762…86a3
    {"call": "0x109a68761a7d9a99949e9da0363244861eff6a22", "fn": "saleNFTParams(address)(address,uint256,uint256,uint256)", "args": ["0xf14c9b81cc4ba8569d4ff125951c349e5f828ae0"], "is": ["0x2762f8c63241DC58f055dA75DDf51F4a27df86a3", 10, 50000, 155]}
    found: 0x2762f8c63241dc58f055da75ddf51f4a27df86a3, 10, 50000, 155
- [ok] holder-balance: the sale's holder holds none of those NFTs
    {"call": "0xf14c9b81cc4ba8569d4ff125951c349e5f828ae0", "fn": "balanceOf(address)(uint256)", "args": ["0x2762f8c63241dc58f055da75ddf51f4a27df86a3"], "is": 0}
    found: 0
