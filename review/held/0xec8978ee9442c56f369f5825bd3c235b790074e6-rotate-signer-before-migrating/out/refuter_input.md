# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
User withdrawal permits stop if the signer key's account takes real code

Contract: WithdrawalManager 0xec8978ee9442c56f369f5825bd3c235b790074e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code)

Why this severity: Breaks only if the permit signer's account takes real code; the default admin can replace that key first.

What happens: This proxy pays out withdrawals; a user claims one with a permit that the holder of the permit signer role signs with ECDSA. If that key's account takes real code, permits stop; an EIP-7702 delegation keeps working, and the admin role still pays withdrawals directly.

What the team can do: Grant the permit signer role to a new key and revoke the old one before the signer's account takes real code.

Evidence:
- [userWithdraw](https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code) recovers the permit's signer with ECDSA and requires that it holds the permit signer role.
- The [default admin](https://etherscan.io/address/0x0a0cf031b76de93e425caef2f922cf7805cf19c1) can grant the permit signer role to a new key and revoke the old one.

# Sentences of What happens

- what-1: This proxy pays out withdrawals; a user claims one with a permit that the holder of the permit signer role signs with ECDSA.  (checks: ecdsa, role, signer)
- what-2: If that key's account takes real code, permits stop; an EIP-7702 delegation keeps working, and the admin role still pays withdrawals directly.  (checks: ecdsa, role, adminpath, adminkey)

# Other parts and their checks

- evidence-1: checks ecdsa, role
- evidence-2: checks roleadmin, grant, revoke, defadmin
- justification: checks ecdsa, role, roleadmin, grant, defadmin
- action: checks roleadmin, grant, revoke, defadmin, hotkey
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: userWithdraw recovers the permit's signer with ECDSA
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "project/contracts/WithdrawalManager.sol", "line": 180, "has": "address signer = ECDSA.recover("}
    found: project/contracts/WithdrawalManager.sol lines 180-180: address signer = ECDSA.recover(
- [ok] role: the recovered address must hold the permit signer role
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "project/contracts/WithdrawalManager.sol", "line": 184, "has": "if (!hasRole(PERMIT_SIGNER_ROLE, signer)) {"}
    found: project/contracts/WithdrawalManager.sol lines 184-184: if (!hasRole(PERMIT_SIGNER_ROLE, signer)) {
- [ok] signer: 0x727c…b41b holds the permit signer role at the block
    {"call": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x24a3818a7acb4b0eabcb40e14b621200302d36230167d1d515c4059076de54ec", "0x727c761c4335d2f96c0d5040ab0cc0219a51b41b"], "is": true}
    found: True
- [ok] adminpath: adminWithdraw pays a request by a direct call of the admin role, with no signature
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "project/contracts/WithdrawalManager.sol", "lines": [133, 138], "has": "external onlyRole(ADMIN_ROLE) whenNotPaused nonReentrant {"}
    found: project/contracts/WithdrawalManager.sol lines 133-138: function adminWithdraw( uint256 withdrawalRequestId, address receiverWallet, address tokenAddress, uint256 amount ) exte
- [ok] adminkey: the same key holds the admin role at the block
    {"call": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x727c761c4335d2f96c0d5040ab0cc0219a51b41b"], "is": true}
    found: True
- [ok] roleadmin: the permit signer role is administered by the default admin role
    {"call": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x24a3818a7acb4b0eabcb40e14b621200302d36230167d1d515c4059076de54ec"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] grant: the role's admin can grant it to a new key
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol", "line": 141, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol lines 141-141: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] revoke: the role's admin can revoke it from the old key
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol", "line": 156, "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol lines 156-156: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] defadmin: 0x0a0c…19c1 holds the default admin role at the block
    {"call": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0a0cf031b76de93e425caef2f922cf7805cf19c1"], "is": true}
    found: True
- [ok] hotkey: the permit signer is the team's own backend key
    {"source": "0xa23c633cf0f11b42e26f22101fda63b740bbdd4b", "file": "project/contracts/WithdrawalManager.sol", "line": 105, "has": "@param permitSigner Hot backend key that signs user withdrawal permits."}
    found: project/contracts/WithdrawalManager.sol lines 105-105: /// @param permitSigner Hot backend key that signs user withdrawal permits.
- [ok] paused: withdrawals are not paused at the block
    {"call": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] init: the proxy is initialized
    {"storage": "0xec8978ee9442c56f369f5825bd3c235b790074e6", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signernonce: the signer and admin key has sent no transaction
    {"nonce": "0x727c761c4335d2f96c0d5040ab0cc0219a51b41b", "is": 0}
    found: 0
- [ok] defnonce: the default admin has sent no transaction
    {"nonce": "0x0a0cf031b76de93e425caef2f922cf7805cf19c1", "is": 0}
    found: 0
