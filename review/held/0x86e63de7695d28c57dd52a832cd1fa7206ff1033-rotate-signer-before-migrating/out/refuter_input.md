# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFTViralERC1155: vouchers stop redeeming if the minter takes real code

Contract: NFTViralERC1155 0x86e63de7695d28c57dd52a832cd1fa7206ff1033
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code)

Why this severity: Works until the minter's account takes real code; the admin can replace the minter key first.

What happens: A buyer redeems a mint voucher whose ECDSA-recovered signer must hold the minter role, paying the price to its payee. If the minter's account takes real code, vouchers stop redeeming; the admin can replace the key first. An EIP-7702 delegation keeps working.

What the team can do: Grant MINTER_ROLE to a new key and revoke the old minter key before that account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) recovers the voucher signer with ECDSA and requires the address to hold the stored minter role; no ERC-1271 check is present.
- [AccessControl](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) lets the minter role's admin grant and revoke the role, so the key can be replaced.
- [0x332d95451626910bac3d21a1df84fa6e0e5d06ac](https://etherscan.io/address/0x332d95451626910bac3d21a1df84fa6e0e5d06ac#code) holds the minter and admin roles at the block and has no code.

# Sentences of What happens

- what-1: A buyer redeems a mint voucher whose ECDSA-recovered signer must hold the minter role, paying the price to its payee.  (checks: redeem-recover, redeem-role, role-storage, redeem-payee)
- what-2: If the minter's account takes real code, vouchers stop redeeming; the admin can replace the key first.  (checks: redeem-recover, redeem-role, ecdsa-zero, ecdsa-revert, eip8151, grant-role, revoke-role, minter-role-admin, deployer-admin)
- what-3: An EIP-7702 delegation keeps working.  (checks: eip8151)

# Other parts and their checks

- evidence-1: checks redeem-recover, redeem-role, role-storage, no-1271, no-1271-legacy
- evidence-2: checks grant-role, revoke-role, minter-role-admin, deployer-admin
- evidence-3: checks deployer-minter, deployer-admin, deployer-code
- justification: checks redeem-recover, redeem-role, grant-role, revoke-role, minter-role-admin, deployer-admin
- action: checks grant-role, revoke-role, minter-role-admin, deployer-admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] redeem-recover: redeem recovers the voucher signer with ECDSA
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "srcsol/NFTViralERC1155.sol", "line": 88, "has": "address signer = ECDSA.recover(_hashVoucher(v), sig);"}
    found: srcsol/NFTViralERC1155.sol lines 88-88: function redeem(MintVoucher calldata v, uint256 quantity, bytes calldata sig) external payable { require(v.feeBps <= MAX
- [ok] redeem-role: the recovered address must hold the stored minter role
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "srcsol/NFTViralERC1155.sol", "line": 88, "has": "require(hasRole(MINTER_ROLE, signer), \"invalid voucher signature\");"}
    found: srcsol/NFTViralERC1155.sol lines 88-88: function redeem(MintVoucher calldata v, uint256 quantity, bytes calldata sig) external payable { require(v.feeBps <= MAX
- [ok] redeem-payee: redeem pays the voucher's price to its payee
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "srcsol/NFTViralERC1155.sol", "line": 88, "has": "payable(v.payee).call{value: totalPrice}(\"\");"}
    found: srcsol/NFTViralERC1155.sol lines 88-88: function redeem(MintVoucher calldata v, uint256 quantity, bytes calldata sig) external payable { require(v.feeBps <= MAX
- [ok] role-storage: hasRole reads the role membership from storage
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [76, 78], "has": "return _roles[role].hasRole[account];"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 76-78: function hasRole(bytes32 role, address account) public view virtual returns (bool) { return _roles[role].hasRole[account
- [ok] grant-role: grantRole lets the role's admin give the minter role to an account
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [120, 122], "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _grantRole(role, account); }"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 120-122: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _grantRole(role, account
- [ok] revoke-role: revokeRole lets the role's admin take the minter role from an account
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [135, 137], "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _revokeRole(role, account); }"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 135-137: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _revokeRole(role, accou
- [ok] minter-role-admin: the minter role's admin role is the default admin role
    {"call": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] deployer-minter: the deployer account holds the minter role at the block
    {"call": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x332d95451626910bac3d21a1df84fa6e0e5d06ac"], "is": true}
    found: True
- [ok] deployer-admin: the deployer account holds the default admin role at the block
    {"call": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x332d95451626910bac3d21a1df84fa6e0e5d06ac"], "is": true}
    found: True
- [ok] deployer-code: the minter and admin account has no code at the block
    {"code": "0x332d95451626910bac3d21a1df84fa6e0e5d06ac", "is": "empty"}
    found: empty, 0 bytes
- [ok] deployer-nonce: the minter and admin account has nonce 11, so it is a live key
    {"nonce": "0x332d95451626910bac3d21a1df84fa6e0e5d06ac", "is": 11}
    found: 11
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "has": "1626ba7e", "absent": true}
    found: absent in 12,452 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "has": "20c13b0b", "absent": true}
    found: absent in 12,452 bytes
- [ok] ecdsa-zero: an empty ecrecover result is treated as an invalid signature
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [190, 193], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 190-193: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: the invalid signature error reverts the call
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [276, 277], "has": "else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 276-277: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [skip] eip8151: EIP-8151 returns empty for a recovered account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] mint-direct: mint is a direct call available only to the minter role
    {"source": "0x86e63de7695d28c57dd52a832cd1fa7206ff1033", "file": "srcsol/NFTViralERC1155.sol", "line": 68, "has": "function mint(address to, uint256 id, uint256 amount, bytes memory data) external onlyRole(MINTER_ROLE)"}
    found: srcsol/NFTViralERC1155.sol lines 68-68: function mint(address to, uint256 id, uint256 amount, bytes memory data) external onlyRole(MINTER_ROLE) {
