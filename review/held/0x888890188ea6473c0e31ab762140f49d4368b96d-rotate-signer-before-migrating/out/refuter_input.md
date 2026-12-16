# The author proposes: not-affected

The contract's signature recovery is in ERC721Permit.permit, which compares the recovered address with ownerOf(tokenId), not with a stored key. permit branches on Address.isContract(owner) (extcodesize > 0): an owner with code is verified through ERC-1271 (isValidSignature returning 0x1626ba7e), and the ecrecover branch runs only when the owner has no code. EIP-8151 still recovers an address with empty code, so that branch keeps working, and an owner with code is asked the same way as before; the direct approve call exists beside permit. The stored owner named in the old note is the admin, checked by msg.sender in onlyOwner, and setOwner replaces it; it is not a signer. selfPermit forwards to the token's own permit, where the recovery happens. The compiled ecrecover call passes GAS to the precompile, not a fixed amount. At the block the contract has one position token (id 1), owned by 0x888888b9160Dc86bB7e40460F7c5DbAcECE50210, an account with no code; owner() is the same address.

# The author's checks, as run

- [ok] permit-owner: permit takes the token's current owner as the signer it compares with
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/base/ERC721Permit.sol", "lines": [64, 65], "has": "address owner = ownerOf(tokenId); require(spender != owner, \"ACO\"); // approval to current owner"}
    found: contracts/periphery/base/ERC721Permit.sol lines 64-65: address owner = ownerOf(tokenId); require(spender != owner, "ACO"); // approval to current owner
- [ok] iscontract-branch: an owner that has code is verified through ERC-1271 instead of ecrecover
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/base/ERC721Permit.sol", "lines": [67, 68], "has": "if (Address.isContract(owner)) { require(IERC1271(owner).isValidSignature(digest, abi.encodePacked(r, s, v)) == 0x1626ba7e, \"UA\"); // unauthorized"}
    found: contracts/periphery/base/ERC721Permit.sol lines 67-68: if (Address.isContract(owner)) { require(IERC1271(owner).isValidSignature(digest, abi.encodePacked(r, s, v)) == 0x1626ba
- [ok] ecrecover-branch: the else branch runs ecrecover only for an owner with no code and requires the recovered address to equal the owner
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/base/ERC721Permit.sol", "lines": [70, 72], "has": "address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0), \"IS\"); // invalid signature require(recoveredAddress == owner, \"UA\"); // unauthorized"}
    found: contracts/periphery/base/ERC721Permit.sol lines 70-72: address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0), "IS"); // invalid signatu
- [ok] iscontract-def: the branch uses Address.isContract
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "@openzeppelin/contracts/utils/Address.sol", "lines": [26, 34], "has": "function isContract(address account) internal view returns (bool)"}
    found: @openzeppelin/contracts/utils/Address.sol lines 26-34: function isContract(address account) internal view returns (bool) { // This method relies on extcodesize, which returns 
- [ok] extcodesize: isContract is true when the account has any code, including a contract or an EIP-7702 delegation
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "@openzeppelin/contracts/utils/Address.sol", "line": 33, "has": "assembly { size := extcodesize(account) }"}
    found: @openzeppelin/contracts/utils/Address.sol lines 33-33: assembly { size := extcodesize(account) }
- [ok] ecrecover-gas: the compiled ecrecover call passes GAS to the precompile, not a fixed amount
    {"bytecode": "0x888890188ea6473c0e31ab762140f49d4368b96d", "has": "6020604051602081039080840390855afa"}
    found: present in 24,316 bytes
- [ok] owner-admin: the stored owner gates admin functions by msg.sender, not by a recovered signature
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/NonfungiblePositionManager.sol", "lines": [83, 87], "has": "modifier onlyOwner() { require(msg.sender == owner); _; }"}
    found: contracts/periphery/NonfungiblePositionManager.sol lines 83-87: /// @dev Prevents calling a function from anyone except owner modifier onlyOwner() { require(msg.sender == owner); _; }
- [ok] set-owner: setOwner replaces the admin owner and is onlyOwner
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/NonfungiblePositionManager.sol", "lines": [455, 460], "has": "function setOwner(address _owner) external override onlyOwner {"}
    found: contracts/periphery/NonfungiblePositionManager.sol lines 455-460: /// @inheritdoc INonfungiblePositionManager function setOwner(address _owner) external override onlyOwner { require(_own
- [ok] approve-direct: the token owner can approve a spender directly without a signature
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "@openzeppelin/contracts/token/ERC721/ERC721.sol", "lines": [188, 197], "has": "function approve(address to, uint256 tokenId) public virtual override"}
    found: @openzeppelin/contracts/token/ERC721/ERC721.sol lines 188-197: function approve(address to, uint256 tokenId) public virtual override { address owner = ERC721.ownerOf(tokenId); require
- [ok] selfpermit-forward: selfPermit forwards the signature to the token's own permit, where the recovery happens
    {"source": "0x888890188ea6473c0e31ab762140f49d4368b96d", "file": "contracts/periphery/base/SelfPermit.sol", "line": 21, "has": "IERC20Permit(token).permit(msg.sender, address(this), value, deadline, v, r, s);"}
    found: contracts/periphery/base/SelfPermit.sol lines 21-21: IERC20Permit(token).permit(msg.sender, address(this), value, deadline, v, r, s);
- [ok] total-supply: the contract has one position token at the block
    {"call": "0x888890188ea6473c0e31ab762140f49d4368b96d", "fn": "totalSupply()(uint256)", "is": 1}
    found: 1
- [ok] token-by-index: the one position token has id 1
    {"call": "0x888890188ea6473c0e31ab762140f49d4368b96d", "fn": "tokenByIndex(uint256)(uint256)", "args": [0], "is": 1}
    found: 1
- [ok] position-owner: token 1 is owned by 0x888888b9160Dc86bB7e40460F7c5DbAcECE50210
    {"call": "0x888890188ea6473c0e31ab762140f49d4368b96d", "fn": "ownerOf(uint256)(address)", "args": [1], "is": "0x888888b9160Dc86bB7e40460F7c5DbAcECE50210"}
    found: 0x888888b9160dc86bb7e40460f7c5dbacece50210
- [ok] owner-code: the token owner has no code at the block
    {"code": "0x888888b9160Dc86bB7e40460F7c5DbAcECE50210", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the stored admin owner is 0x888888b9160Dc86bB7e40460F7c5DbAcECE50210
    {"call": "0x888890188ea6473c0e31ab762140f49d4368b96d", "fn": "owner()(address)", "is": "0x888888b9160Dc86bB7e40460F7c5DbAcECE50210"}
    found: 0x888888b9160dc86bb7e40460f7c5dbacece50210
