# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT store signer must be replaced before its account takes real code

Contract: ERC721ATransactor 0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code)

Why this severity: Sales stop if the signer's account takes real code; the admin multisig can replace the signer first.

What happens: This store mints NFTs to a buyer only when one holder of its signer role signs the purchase with ECDSA. If that signer's account takes real code, no purchase passes; an EIP-7702 delegation keeps working. The store is paused; its configurators can resume it.

What the team can do: Grant SIGNER_ROLE to a new key and revoke the old one before the current signer's account moves to real code.

Evidence:
- [buyTokens](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code) recovers the purchase signature with ECDSA and requires the signer role.
- [The contract](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#readContract) has one signer, an account without code, and its admin role is held by a 2-of-3 Safe.

# Sentences of What happens

- what-1: This store mints NFTs to a buyer only when one holder of its signer role signs the purchase with ECDSA.  (checks: recover, role)
- what-2: If that signer's account takes real code, no purchase passes; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover, role)
- what-3: The store is paused; its configurators can resume it.  (checks: paused, pausemod, unpause, cfg0, cfg1)

# Other parts and their checks

- evidence-1: checks recover, role
- evidence-2: checks signers, signer0, signercode, admin, admincount, threshold, owners
- justification: checks recover, role, grant, roleadmin, admin
- action: checks grant, roleadmin, admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a"}

# The author's checks, as run

- [ok] recover: the purchase signature is recovered with ECDSA
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "contracts/libs/ERC721ASignatureLib.sol", "line": 32, "has": "return messageHash.recover(self.signature);"}
    found: contracts/libs/ERC721ASignatureLib.sol lines 32-32: return messageHash.recover(self.signature);
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 157, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-157: address signer = ecrecover(hash, v, r, s);
- [ok] role: buyTokens requires the recovered address to hold the signer role
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "contracts/transactors/store/ERC721ATransactor.sol", "line": 72, "has": "require(hasRole(SIGNER_ROLE, signer), \"!signer\");"}
    found: contracts/transactors/store/ERC721ATransactor.sol lines 72-72: require(hasRole(SIGNER_ROLE, signer), "!signer");
- [ok] pausemod: buyTokens runs only when the contract is not paused
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "contracts/transactors/store/ERC721ATransactor.sol", "line": 63, "has": "whenNotPaused"}
    found: contracts/transactors/store/ERC721ATransactor.sol lines 63-63: whenNotPaused
- [ok] paused: the contract is paused at the block
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] unpause: a configurator can lift the pause
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "contracts/transactors/BaseTransactor.sol", "lines": [83, 85], "has": "function unpause() external onlyRole(CONFIGURATOR_ROLE) {"}
    found: contracts/transactors/BaseTransactor.sol lines 83-85: function unpause() external onlyRole(CONFIGURATOR_ROLE) { super._unpause(); }
- [ok] cfg0: the admin Safe is a configurator
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0", 0], "is": "0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a"}
    found: 0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a
- [ok] cfg1: a second configurator account
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0", 1], "is": "0x8cb17503d8e0699cc85ca36511be404a54b2ac66"}
    found: 0x8cb17503d8e0699cc85ca36511be404a54b2ac66
- [ok] signers: SIGNER_ROLE has one member
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": 1}
    found: 1
- [ok] signer0: the one signer
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 0], "is": "0x26e0a0e73fd621acded59d00df082d10993079b5"}
    found: 0x26e0a0e73fd621acded59d00df082d10993079b5
- [ok] signercode: the signer's account has no code at the block
    {"code": "0x26e0a0e73fd621acded59d00df082d10993079b5", "is": "empty"}
    found: empty, 0 bytes
- [ok] roleadmin: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: DEFAULT_ADMIN_ROLE is held by the Safe
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a"}
    found: 0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a
- [ok] admincount: the Safe is the only admin
    {"call": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 1}
    found: 1
- [ok] threshold: the admin Safe needs 2 signatures
    {"call": "0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] grant: the role's admin can grant a role to a new account (revokeRole at line 159 removes one)
    {"source": "0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 144, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 144-144: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] owners: the admin Safe has three owners
    {"call": "0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a", "fn": "getOwners()(address[])", "is": ["0xab29a15f2378530233146504eb57c6ebef070a1b", "0xb2d5f7c0fef4221364f8b80940a082ccc724aaba", "0x095d1f68291d9ed0f2952035dffbdbec07334475"]}
    found: ('0xab29a15f2378530233146504eb57c6ebef070a1b', '0xb2d5f7c0fef4221364f8b80940a082ccc724aaba', '0x095d1f68291d9ed0f2952035dffbdbec07334475')
