# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentOperator's signer key must be rotated before that account takes real code

Contract: PaymentOperator 0x13ca6f589257ba7759b29c9af8b7ed3153c46587 · project walletconnect
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code)

Why this severity: Charges stop once the signer key's account takes real code; the admin can move the role to a new key first.

What happens: PaymentOperator charges only when a signature over the payment details recovers to its signer key. That key has no code today. Once its account takes real code, recovery returns nothing and its charges revert until the admin moves the role to a new key. The contract is not paused.

What the team can do: Rotate the signer role to a key with no code before the current signer account takes real code.

Evidence:
- [charge](https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code) recovers the signer from the payment hash and requires the signer role.
- The key [0x738a797fc76d43bc0a5c83e913a5c51f27ea5496](https://etherscan.io/address/0x738a797fc76d43bc0a5c83e913a5c51f27ea5496) holds the signer role and has no code.
- A payment was charged through the operator at [block 25,737,496](https://etherscan.io/tx/0xfc86509d596265425432fa419a4b1b3ce5ddceefbd2d9268f5bd0799c05d9cd0).

# Sentences of What happens

- what-1: PaymentOperator charges only when a signature over the payment details recovers to its signer key.  (checks: recover, role-check, recover-native)
- what-2: That key has no code today.  (checks: signer-role, signer-code)
- what-3: Once its account takes real code, recovery returns nothing and its charges revert until the admin moves the role to a new key.  (checks: ecrecover, role-admin, admin, grant, revoke)
- what-4: The contract is not paused.  (checks: paused)

# Other parts and their checks

- evidence-1: checks recover, role-check
- evidence-2: checks signer-role, signer-code
- evidence-3: checks charge-tx
- justification: checks signer-role, ecrecover, role-admin, admin, grant, revoke
- action: checks signer-role, role-admin, grant, revoke
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "walletconnect"}

# The author's checks, as run

- [ok] recover: charge recovers the signer from the payment hash
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "src/PaymentOperator.sol", "line": 129, "has": "address signer = ECDSA.recover(paymentInfoHash, signerSignature);"}
    found: src/PaymentOperator.sol lines 129-129: address signer = ECDSA.recover(paymentInfoHash, signerSignature);
- [ok] role-check: the recovered address must hold the signer role or the charge reverts
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "src/PaymentOperator.sol", "lines": [130, 132], "has": "if (!hasRole(SIGNER_ROLE, signer)) { revert InvalidSignerSignature(); }"}
    found: src/PaymentOperator.sol lines 130-132: if (!hasRole(SIGNER_ROLE, signer)) { revert InvalidSignerSignature(); }
- [ok] recover-native: chargeNative recovers the signer the same way
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "src/PaymentOperator.sol", "line": 174, "has": "address signer = ECDSA.recover(paymentInfoHash, signerSignature);"}
    found: src/PaymentOperator.sol lines 174-174: address signer = ECDSA.recover(paymentInfoHash, signerSignature);
- [ok] ecrecover: the recovery is the ecrecover precompile and a zero result is an error, so an account with real code yields a revert
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "dependencies/@openzeppelin-contracts-5.5.0/utils/cryptography/ECDSA.sol", "lines": [190, 193], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {"}
    found: dependencies/@openzeppelin-contracts-5.5.0/utils/cryptography/ECDSA.sol lines 190-193: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] signer-role: the key 0x738a…5496 holds SIGNER_ROLE at the block
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x738a797fc76d43bc0a5c83e913a5c51f27ea5496"], "is": true}
    found: True
- [ok] signer-code: the signer account holds no code at the block
    {"code": "0x738a797fc76d43bc0a5c83e913a5c51f27ea5496", "is": "empty"}
    found: empty, 0 bytes
- [ok] role-admin: the signer role's admin is DEFAULT_ADMIN_ROLE
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0x9F7f…ffE2 holds DEFAULT_ADMIN_ROLE at the block, so it can grant and revoke the signer role
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2"], "is": true}
    found: True
- [ok] grant: the role's admin can grant the signer role to another key
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol", "line": 142, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol lines 142-142: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] revoke: the role's admin can revoke the signer role from the old key
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol", "line": 157, "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol lines 157-157: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] paused: the contract is not paused at the block
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] upgrader: 0x9F7f…ffE2 holds UPGRADER_ROLE at the block
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2"], "is": true}
    found: True
- [ok] pauser: 0x9F7f…ffE2 holds PAUSER_ROLE at the block
    {"call": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a", "0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2"], "is": true}
    found: True
- [ok] signer-nonce: the signer key has never sent a transaction, so it is a live signing key
    {"nonce": "0x738a797fc76d43bc0a5c83e913a5c51f27ea5496", "is": 0}
    found: 0
- [ok] charge-selector: the runtime code carries the charge function
    {"selector": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "fn": "charge((address,address,address,address,uint120,uint48,uint48,uint48,uint16,uint16,address,uint256),uint256,address,bytes,bytes,uint16,address)"}
    found: 0xb929d7f9 present
- [ok] upgrade-gate: an upgrade needs UPGRADER_ROLE, which the admin holds
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "src/PaymentOperator.sol", "lines": [215, 217], "has": "function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) view {"}
    found: src/PaymentOperator.sol lines 215-217: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) view { if (newImplementa
- [ok] upgrade-fn: the proxy's implementation can be replaced through upgradeToAndCall
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "dependencies/@openzeppelin-contracts-5.5.0/proxy/utils/UUPSUpgradeable.sol", "line": 88, "has": "function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy {"}
    found: dependencies/@openzeppelin-contracts-5.5.0/proxy/utils/UUPSUpgradeable.sol lines 88-88: function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy {
- [ok] charge-tx: a payment was charged through this operator in block 25,737,496
    {"tx": "0xfc86509d596265425432fa419a4b1b3ce5ddceefbd2d9268f5bd0799c05d9cd0", "to": "0x13ca6f589257ba7759b29c9af8b7ed3153c46587", "ok": true}
    found: block 25,737,496, to 0x13ca6f589257ba7759b29c9af8b7ed3153c46587, succeeded
- [ok] team: the verified source names WalletConnect as the contract's author
    {"source": "0xd275f00ee101d0d498b26e7ff73a66443f898f18", "file": "src/PaymentOperator.sol", "line": 21, "has": "/// @author WalletConnect"}
    found: src/PaymentOperator.sol lines 21-21: /// @author WalletConnect
