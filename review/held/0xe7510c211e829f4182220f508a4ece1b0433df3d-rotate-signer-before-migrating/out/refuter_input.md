# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MetaPopit minter's signing key must be replaced before it takes real code

Contract: MetaPopitPublicSaleMinter 0xe7510c211e829f4182220f508a4ece1b0433df3d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code)

Why this severity: Nothing breaks unless the authorizer key's account takes real code, and the admin can replace that key first.

What happens: Buyers mint here with a signature, recovered with ECDSA, from a key that holds the authorizer role. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale window closed in April 2022, and the admin or operator can reopen it.

What the team can do: Grant the authorizer role to a new key and revoke the old one before moving the authorizer key's account to real code.

Evidence:
- [isAuthorized](https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code) recovers the mint signature with ECDSA and accepts it if the signer holds the authorizer role.
- The [admin](https://etherscan.io/address/0x92deb1a25a2e43867600c5db449562e68161e71d) can grant that role to a new key and revoke the old one.

# Sentences of What happens

- what-1: Buyers mint here with a signature, recovered with ECDSA, from a key that holds the authorizer role.  (checks: mintreq, recover, role, authkey)
- what-2: If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: recover, role, authcode)
- what-3: The sale window closed in April 2022, and the admin or operator can reopen it.  (checks: end, toolate, status, dates, admin, operator)

# Other parts and their checks

- evidence-1: checks recover, role, mintreq
- evidence-2: checks grant, revoke, roleadmin, admin
- justification: checks recover, role, grant, revoke, roleadmin, admin, admincode
- action: checks grant, revoke, roleadmin, admin, backend
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the mint signature is recovered with ECDSA
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "contracts/libraries/NftMintingStation.sol", "line": 91, "has": "ECDSA.tryRecover(hash, signature);"}
    found: contracts/libraries/NftMintingStation.sol lines 91-91: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
- [ok] role: the recovered address must hold the authorizer role
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "contracts/libraries/NftMintingStation.sol", "line": 92, "has": "hasRole(AUTHORIZER_ROLE, recovered)"}
    found: contracts/libraries/NftMintingStation.sol lines 92-92: if (error == ECDSA.RecoverError.NoError && hasRole(AUTHORIZER_ROLE, recovered)) {
- [ok] mintreq: mint requires an authorizer's signature over quantity, price and buyer
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "contracts/MetaPopitPublicSaleMinter.sol", "line": 115, "has": "require(isAuthorized(_hashMintPayload(_quantity, value, _msgSender()), _signature), \"Not signed by authorizer\");"}
    found: contracts/MetaPopitPublicSaleMinter.sol lines 115-115: require(isAuthorized(_hashMintPayload(_quantity, value, _msgSender()), _signature), "Not signed by authorizer");
- [ok] backend: the source calls the signature the team's backend signature
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "contracts/MetaPopitPublicSaleMinter.sol", "line": 99, "has": "backend signature"}
    found: contracts/MetaPopitPublicSaleMinter.sol lines 99-99: * _signature: backend signature for the transaction
- [ok] authkey: 0x243e2aa7 holds the authorizer role at the block
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0", "0x243e2aa7ceaedb7cd6f0713aa543cd1ec969759f"], "is": true}
    found: True
- [ok] authcode: the authorizer key's account has no code at the block
    {"code": "0x243e2aa7ceaedb7cd6f0713aa543cd1ec969759f", "is": "empty"}
    found: empty, 0 bytes
- [ok] grant: the role's admin can grant a role
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 130, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 130-130: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] revoke: the role's admin can revoke a role
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 143, "has": "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 143-143: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] roleadmin: the authorizer role is administered by the default admin role
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0x92deb1a2 holds the default admin role at the block
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x92deb1a25a2e43867600c5db449562e68161e71d"], "is": true}
    found: True
- [ok] admincode: the admin is an account that has sent 80 transactions
    {"nonce": "0x92deb1a25a2e43867600c5db449562e68161e71d", "min": 80}
    found: 80
- [ok] operator: 0x0ac3f5a5 holds the operator role at the block
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0x0ac3f5a5ba53c5160760ce9a93a98fe1a4951c79"], "is": true}
    found: True
- [ok] end: the sale ended at 1650981600, 2022-04-26
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "endTimestamp()(uint256)", "is": 1650981600}
    found: 1650981600
- [ok] toolate: a mint at the block reverts because the sale window has ended
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "mint(uint256,uint8,bytes)", "args": [1, 0, "0x"], "from": "0x000000000000000000000000000000000000dEaD", "reverts_with": "Mint too late"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000d4d)
- [ok] status: the status is still claim
    {"call": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "fn": "currentStatus()(uint8)", "is": 2}
    found: 2
- [ok] dates: setMintDates, for the owner or operator, sets new sale dates
    {"source": "0xe7510c211e829f4182220f508a4ece1b0433df3d", "file": "contracts/MetaPopitPublicSaleMinter.sol", "lines": [204, 217], "has": "endTimestamp = _endTimestamp;"}
    found: contracts/MetaPopitPublicSaleMinter.sol lines 204-217: function setMintDates( uint256 _startTimestamp, uint256 _endTimestamp, uint256 _startPublicTimestamp ) external onlyOwne
