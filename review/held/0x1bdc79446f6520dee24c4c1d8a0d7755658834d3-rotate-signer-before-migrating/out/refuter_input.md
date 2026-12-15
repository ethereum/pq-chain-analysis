# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
IDO redemptions stop if the order-signing key moves to real code

Contract: Web3IDOUpgradeable 0x1bdc79446f6520dee24c4c1d8a0d7755658834d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code)

Why this severity: Breaks only if the signing key's account takes real code, and the admin can replace that key first.

What happens: This IDO sale lets a buyer redeem an order only with an ECDSA signature from the stored idoAdmin key. The sale is not paused. If that key's account takes real code, every redemption fails; its current EIP-7702 delegation keeps working.

What the team can do: Replace the idoAdmin key with setIdoAdmin before moving that account to real code.

Evidence:
- [redeem](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) requires the order's admin signature to recover to the stored idoAdmin.
- [setIdoAdmin](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) lets the default admin role replace the key; a live account holds that role.

# Sentences of What happens

- what-1: This IDO sale lets a buyer redeem an order only with an ECDSA signature from the stored idoAdmin key.  (checks: recover, idoadmin)
- what-2: The sale is not paused.  (checks: paused)
- what-3: If that key's account takes real code, every redemption fails; its current EIP-7702 delegation keeps working.  (checks: recover, delegation)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks setter, admin-role, admin-eoa
- justification: checks recover, setter, admin-role
- action: checks setter, admin-role, offline-key
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: redeem requires the admin signature to recover with ECDSA to the stored idoAdmin
    {"source": "0x9064c6e1ee2c0f6b1898c64bcbda249581d24815", "file": "contracts/Web3IDOUpgradeable.sol", "line": 149, "has": "require(idoAdmin == orderSigHash.recover(orderInfo.adminSignature), \"ERROR: invalid admin signature\");"}
    found: contracts/Web3IDOUpgradeable.sol lines 149-149: require(idoAdmin == orderSigHash.recover(orderInfo.adminSignature), "ERROR: invalid admin signature");
- [ok] setter: the default admin role can replace idoAdmin
    {"source": "0x9064c6e1ee2c0f6b1898c64bcbda249581d24815", "file": "contracts/Web3IDOUpgradeable.sol", "lines": [105, 107], "has": "function setIdoAdmin(address _idoAdmin) external onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: contracts/Web3IDOUpgradeable.sol lines 105-107: function setIdoAdmin(address _idoAdmin) external onlyRole(DEFAULT_ADMIN_ROLE) { idoAdmin = _idoAdmin; }
- [ok] offline-key: idoAdmin is the system's offline signing address, per the source comment
    {"source": "0x9064c6e1ee2c0f6b1898c64bcbda249581d24815", "file": "contracts/Web3IDOUpgradeable.sol", "line": 46, "has": "address public idoAdmin;"}
    found: contracts/Web3IDOUpgradeable.sol lines 46-46: address public idoAdmin; // 系统 offline 签名地址
- [ok] idoadmin: the stored signing key at the block
    {"call": "0x1bdc79446f6520dee24c4c1d8a0d7755658834d3", "fn": "idoAdmin()(address)", "is": "0xdce5bcf873e10642a74136306fea01e42e7ccebf"}
    found: 0xdce5bcf873e10642a74136306fea01e42e7ccebf
- [ok] delegation: the signing key's account holds an EIP-7702 delegation, not real code
    {"code": "0xdce5bcf873e10642a74136306fea01e42e7ccebf", "is": "delegation", "target": "0x4a8736260498be5f429934d966ebc3de0c4498ea"}
    found: delegation, 23 bytes, delegated to 0x4a8736260498be5f429934d966ebc3de0c4498ea
- [ok] admin-role: this account holds the default admin role that can call setIdoAdmin
    {"call": "0x1bdc79446f6520dee24c4c1d8a0d7755658834d3", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc82612ba855d613eec5c3e42f81bf7133c025d43"], "is": true}
    found: True
- [ok] admin-eoa: the admin account has sent transactions
    {"nonce": "0xc82612ba855d613eec5c3e42f81bf7133c025d43", "min": 11}
    found: 11
- [ok] paused: the sale is not paused at the block
    {"call": "0x1bdc79446f6520dee24c4c1d8a0d7755658834d3", "fn": "paused()(bool)", "is": false}
    found: False
