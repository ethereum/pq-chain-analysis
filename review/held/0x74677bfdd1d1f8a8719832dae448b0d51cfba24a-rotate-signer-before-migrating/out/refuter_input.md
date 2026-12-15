# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT voucher mints stop if the voucher signer's account takes real code

Contract: SignatureERC721 0x74677bfdd1d1f8a8719832dae448b0d51cfba24a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x07d2bf02c760b7606edd5df3d71c7ab1fd6972f6#code)

Why this severity: Breaks only if the signer key moves to real code; the owner can grant the signer role to a new key first.

What happens: Wabi Sabi Pass mints NFTs to a buyer who presents a voucher signed with ECDSA by a holder of its signer role. If that signer's account moves to real code, new vouchers stop working; an EIP-7702 delegation keeps working.

What the team can do: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) recovers the voucher's signer with ECDSA and requires it to hold the signer role.
- [grantRole and revokeRole](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) let an admin replace the signer; the owner can make itself an admin.

# Sentences of What happens

- what-1: Wabi Sabi Pass mints NFTs to a buyer who presents a voucher signed with ECDSA by a holder of its signer role.  (checks: name, mint, ecdsa, role)
- what-2: If that signer's account moves to real code, new vouchers stop working; an EIP-7702 delegation keeps working.  (checks: ecdsa, role, signer)

# Other parts and their checks

- evidence-1: checks ecdsa, role
- evidence-2: checks grant, revoke, adminrole, roleadmin, owner
- justification: checks ecdsa, role, grant, adminrole, owner, owner-eoa, owner-nonce
- action: checks grant, revoke, adminrole, owner, roleadmin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the voucher's signer is recovered with ECDSA
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "contracts/mint-voucher/MintVoucherVerification.sol", "line": 94, "has": "address recoveredSigner = ECDSA.recover(digest, signature);"}
    found: contracts/mint-voucher/MintVoucherVerification.sol lines 94-94: address recoveredSigner = ECDSA.recover(digest, signature);
- [ok] role: the recovered address must hold SIGNER_ROLE or the mint reverts
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "contracts/mint-voucher/MintVoucherVerification.sol", "line": 96, "has": "if (!hasRole(SIGNER_ROLE, recoveredSigner)) {"}
    found: contracts/mint-voucher/MintVoucherVerification.sol lines 96-96: if (!hasRole(SIGNER_ROLE, recoveredSigner)) {
- [ok] mint: mintWithVoucher mints through the voucher check
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "contracts/platform/nft/SignatureERC721.sol", "line": 43, "has": "_mintWithVoucher(voucher, signature);"}
    found: contracts/platform/nft/SignatureERC721.sol lines 43-43: _mintWithVoucher(voucher, signature);
- [ok] grant: the role's admin can grant the signer role to a new key
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 144, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 144-144: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] revoke: the role's admin can revoke the old signer
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 159, "has": "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 159-159: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] adminrole: the owner can grant DEFAULT_ADMIN_ROLE
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "contracts/platform/nft/common/Helper.sol", "line": 60, "has": "function grantAdminRole(address account) external onlyOwner {"}
    found: contracts/platform/nft/common/Helper.sol lines 60-60: function grantAdminRole(address account) external onlyOwner {
- [ok] roleadmin: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the owner at the block
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "owner()(address)", "is": "0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f"}
    found: 0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions, so its key is live
    {"nonce": "0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f", "min": 110}
    found: 110
- [ok] signer: 0x04145f87 holds SIGNER_ROLE at the block
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x04145f87661c39f5cec77681a8379b3c4cb4f0b5"], "is": true}
    found: True
- [ok] signer-code: the signer account has no code today
    {"code": "0x04145f87661c39f5cec77681a8379b3c4cb4f0b5", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin: 0x4b227e2e holds DEFAULT_ADMIN_ROLE at the block
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x4b227e2eb3f39d4ee23938c430821d80dc15a2d5"], "is": true}
    found: True
- [ok] name: the collection's name
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "name()(string)", "is": "Wabi Sabi Pass"}
    found: Wabi Sabi Pass
- [ok] supply: 17 tokens minted at the block
    {"call": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "fn": "currentSupply()(uint128)", "is": 17}
    found: 17
- [ok] nofixedgas: the recovery is a plain ecrecover with no ERC-1271 branch and no fixed gas
    {"source": "0x74677bfdd1d1f8a8719832dae448b0d51cfba24a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
