# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Stored signer must rotate its key before its account takes real code

Contract: InvestmentPlatformChild 0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the signer, an admin, can replace its key first.

What happens: This clone is initialized; its stored signer is also an admin. claim and contribute recover the signer with ECDSA and require that stored address. If the signer's account takes real code, both checks fail; it can call setAssignedSigner to replace its key first. An EIP-7702 delegation still works.

What the team can do: Replace the stored signer with setAssignedSigner before moving that signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code) recovers the signer with ECDSA in claim and contribute and requires it to equal assignedSigner.
- setAssignedSigner replaces the stored signer, and the [signer](https://etherscan.io/address/0x01c64afbc2d3074325098c1546dfb5171881b101) is an admin that can call it.
- The [clone](https://etherscan.io/address/0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4) is initialized and its stored signer has no code at the block.

# Sentences of What happens

- what-1: This clone is initialized; its stored signer is also an admin.  (checks: clone, init, signer, admin-signer)
- what-2: claim and contribute recover the signer with ECDSA and require that stored address.  (checks: claim-ecdsa, contribute-ecdsa)
- what-3: If the signer's account takes real code, both checks fail; it can call setAssignedSigner to replace its key first.  (checks: claim-ecdsa, contribute-ecdsa, oz-empty, oz-recover, eip, rotate, onlyadmin, admin-signer)
- what-4: An EIP-7702 delegation still works.  (checks: eip)

# Other parts and their checks

- evidence-1: checks claim-ecdsa, contribute-ecdsa
- evidence-2: checks rotate, onlyadmin, admin-signer, signer
- evidence-3: checks clone, init, signer-eoa
- justification: checks eip, rotate, onlyadmin, admin-signer
- action: checks rotate, onlyadmin, admin-signer, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] clone: the address holds 45 bytes of contract code at the block
    {"code": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] init: the clone is initialized at the block
    {"call": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] signer: the stored signer is 0x01c64afbc2d3074325098c1546dfb5171881b101
    {"call": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4", "fn": "assignedSigner()(address)", "is": "0x01c64afbc2d3074325098c1546dfb5171881b101"}
    found: 0x01c64afbc2d3074325098c1546dfb5171881b101
- [ok] signer-eoa: the stored signer has no code at the block
    {"code": "0x01c64afbc2d3074325098c1546dfb5171881b101", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-signer: the stored signer is an admin of the clone
    {"call": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4", "fn": "isAdmins(address)(bool)", "args": ["0x01c64afbc2d3074325098c1546dfb5171881b101"], "is": true}
    found: True
- [ok] claim-ecdsa: claim recovers the signature with ECDSA and requires the stored signer
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "contracts/InvestmentPlatformChild.sol", "lines": [71, 72], "has": "address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, \"Invalid signature\");"}
    found: contracts/InvestmentPlatformChild.sol lines 71-72: address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, "Invalid signature");
- [ok] contribute-ecdsa: contribute recovers the signature with ECDSA and requires the stored signer
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "contracts/InvestmentPlatformChild.sol", "lines": [91, 92], "has": "address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, \"Invalid signature\");"}
    found: contracts/InvestmentPlatformChild.sol lines 91-92: address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, "Invalid signature");
- [ok] rotate: setAssignedSigner replaces the stored signer and is restricted to admins
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "contracts/InvestmentPlatformChild.sol", "lines": [143, 147], "has": "function setAssignedSigner( address _assignedSigner ) public onlyAdmin { assignedSigner = _assignedSigner; }"}
    found: contracts/InvestmentPlatformChild.sol lines 143-147: function setAssignedSigner( address _assignedSigner ) public onlyAdmin { assignedSigner = _assignedSigner; }
- [ok] onlyadmin: the onlyAdmin modifier requires isAdmins[msg.sender]
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "contracts/AdminManager.sol", "lines": [7, 9], "has": "require(isAdmins[msg.sender], \"Not an admin\");"}
    found: contracts/AdminManager.sol lines 7-9: modifier onlyAdmin() { require(isAdmins[msg.sender], "Not an admin"); _;
- [ok] oz-empty: OpenZeppelin ECDSA treats an empty ecrecover result as an invalid signature
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] oz-recover: ECDSA.recover reverts with the error from tryRecover
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [89, 93], "has": "function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg); return recovered; }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 89-93: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [skip] eip: EIP-8151 makes ecrecover return empty for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] token: the token slot is set to the clone's own address
    {"call": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4", "fn": "token()(address)", "is": "0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4"}
    found: 0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4
- [ok] settoken: an admin can replace the token with another contract
    {"source": "0xd7411a965b8c5f7195a4281a7d4194442502295b", "file": "contracts/InvestmentPlatformChild.sol", "lines": [155, 159], "has": "function setToken( IERC20 _token ) public onlyAdmin { token = _token; }"}
    found: contracts/InvestmentPlatformChild.sol lines 155-159: function setToken( IERC20 _token ) public onlyAdmin { token = _token; }
- [ok] eth: the clone holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4"], "is": 0}
    found: 0
