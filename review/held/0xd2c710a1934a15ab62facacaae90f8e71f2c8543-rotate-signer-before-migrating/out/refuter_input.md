# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Certificate NFT stops minting if its voucher signer moves to real code

Contract: CompanionNFT 0xd2c710a1934a15ab62facacaae90f8e71f2c8543
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code)

Why this severity: Breaks only if the voucher signer's account takes real code; an admin can grant the role to a new key first.

What happens: This NFT mints a certificate to a caller holding a voucher signed with ECDSA by a voucher signer or an admin. If that signer's account takes real code, its vouchers are refused until an admin grants the role to another key; an EIP-7702 delegation keeps working. Nothing has been minted yet.

What the team can do: Grant VOUCHER_SIGNER_ROLE to a new key and revoke the old one before the voucher signer's account takes real code.

Evidence:
- [mintWithVoucher](https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code) recovers the voucher's signer with ECDSA and requires it to hold the voucher signer role.
- The [admin](https://etherscan.io/address/0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c), a key account, can grant and revoke that role.

# Sentences of What happens

- what-1: This NFT mints a certificate to a caller holding a voucher signed with ECDSA by a voucher signer or an admin.  (checks: recover, rolecheck, override)
- what-2: If that signer's account takes real code, its vouchers are refused until an admin grants the role to another key; an EIP-7702 delegation keeps working.  (checks: recover, ozzero, grant)
- what-3: Nothing has been minted yet.  (checks: next)

# Other parts and their checks

- evidence-1: checks recover, rolecheck
- evidence-2: checks grant, revoke, admin, admin-eoa, roleadmin
- justification: checks recover, rolecheck, grant, admin, admin-eoa
- action: checks grant, revoke, admin, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the voucher's signer is recovered with ECDSA
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "src/CompanionNFT.sol", "line": 81, "has": "address signer = ECDSA.recover(digest, signature);"}
    found: src/CompanionNFT.sol lines 81-81 (the run's source cache): address signer = ECDSA.recover(digest, signature);
- [ok] rolecheck: the recovered address must hold the voucher signer role
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "src/CompanionNFT.sol", "line": 82, "has": "require(hasRole(VOUCHER_SIGNER_ROLE, signer), \"invalid voucher signature\");"}
    found: src/CompanionNFT.sol lines 82-82 (the run's source cache): require(hasRole(VOUCHER_SIGNER_ROLE, signer), "invalid voucher signature");
- [ok] override: an admin counts as holding every role, the voucher signer role included
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "src/CompanionNFT.sol", "line": 234, "has": "return super.hasRole(role, account) || super.hasRole(DEFAULT_ADMIN_ROLE, account);"}
    found: src/CompanionNFT.sol lines 234-234 (the run's source cache): return super.hasRole(role, account) || super.hasRole(DEFAULT_ADMIN_ROLE, account);
- [ok] ozzero: an empty recovery is treated as an invalid signature
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [190, 192], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 190-192 (the run's source cache): address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] grant: the role's admin grants a role by a direct call
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 120, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 120-120 (the run's source cache): function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] revoke: the role's admin revokes a role by a direct call
    {"source": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 135, "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 135-135 (the run's source cache): function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] roleadmin: the voucher signer role is administered by DEFAULT_ADMIN_ROLE
    {"call": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x9089c70e1cc864bea9e548485d837bd067c653ad269b11b56a2b917f24b7eca3"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0xc11b...807c holds DEFAULT_ADMIN_ROLE at the block
    {"call": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c"], "is": true}
    found: True
- [ok] admin-eoa: the admin is an account without code
    {"code": "0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-live: the admin key has sent 25 transactions
    {"nonce": "0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c", "is": 25}
    found: 25
- [ok] signer: 0xe1e1...39f8 holds the voucher signer role at the block
    {"call": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9089c70e1cc864bea9e548485d837bd067c653ad269b11b56a2b917f24b7eca3", "0xe1e1af12dada663cf3905a6d2642e19f82d339f8"], "is": true}
    found: True
- [ok] signer-notadmin: the voucher signer is not an admin, so its role is its own
    {"call": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xe1e1af12dada663cf3905a6d2642e19f82d339f8"], "is": false}
    found: False
- [ok] signer-eoa: the voucher signer is an account without code today
    {"code": "0xe1e1af12dada663cf3905a6d2642e19f82d339f8", "is": "empty"}
    found: empty, 0 bytes
- [ok] grants: the deployment granted three roles: admin to 0xc11b...807c, voucher signer and grade updater to 0xe1e1...39f8
    {"logs": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "from": 25460980, "to": 25460980, "count": 3}
    found: 3 logs in blocks 25,460,980 to 25,460,980, the last in block 25,460,980
- [ok] next: no token has been minted
    {"call": "0xd2c710a1934a15ab62facacaae90f8e71f2c8543", "fn": "nextTokenId()(uint256)", "is": 1}
    found: 1
