# The author proposes: not-affected

0x2c971fc337ca9c954f242150f3b4c8efce77557d is the implementation behind the proxy 0x5109827877320bf5e4b2167b493ca0e914b0bf48, not an account in use. The verified source compares the address recovered from a mint signature with the stored admin signer and lets the owner replace that signer. At block 26,438,999 this address's initialization flag is 0, its owner slot and admin signer slot are zero (owner() returns the zero address) and it holds 0 ETH, so its public initializer has not been called and the signature check cannot pass here. The code is in use at that proxy, whose EIP-1967 implementation slot names this address and whose storage has initialization flag 1, owner 0xf503142e585b36b41cb99ec7d35ce6241a088cd4 (owner() returns it) and admin signer 0x7d9e905f3c27d144849626d817e2739d55c68150.

# The author's checks, as run

- [ok] impl-code: this address is a 20,828-byte contract
    {"code": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "is": "contract", "bytes": 20828}
    found: contract, 20,828 bytes
- [ok] impl-init: the initialization flag at this address is 0: it was never initialized
    {"storage": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "slot": 0, "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-owner-slot: the owner slot at this address is zero
    {"storage": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "slot": 201, "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-signer-slot: the admin signer slot at this address is zero
    {"storage": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "slot": 251, "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-owner: owner() at this address returns the zero address
    {"call": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-eth: the implementation address holds 0 ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2c971fc337ca9c954f242150f3b4c8efce77557d"], "is": 0}
    found: 0
- [ok] proxy-code: the proxy address is a 2,141-byte contract
    {"code": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "is": "contract", "bytes": 2141}
    found: contract, 2,141 bytes
- [ok] proxy-impl: the proxy's EIP-1967 implementation slot names this address
    {"storage": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000002c971fc337ca9c954f242150f3b4c8efce77557d"}
    found: 0x0000000000000000000000002c971fc337ca9c954f242150f3b4c8efce77557d
- [ok] proxy-init: the proxy's initialization flag is 1: it is initialized
    {"storage": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "slot": 0, "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-owner-slot: the proxy's owner slot holds 0xf503142e585b36b41cb99ec7d35ce6241a088cd4
    {"storage": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "slot": 201, "is": "0x000000000000000000000000f503142e585b36b41cb99ec7d35ce6241a088cd4"}
    found: 0x000000000000000000000000f503142e585b36b41cb99ec7d35ce6241a088cd4
- [ok] proxy-owner: owner() on the proxy returns 0xf503142e585b36b41cb99ec7d35ce6241a088cd4
    {"call": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "fn": "owner()(address)", "is": "0xf503142e585b36b41cb99ec7d35ce6241a088cd4"}
    found: 0xf503142e585b36b41cb99ec7d35ce6241a088cd4
- [ok] proxy-signer: the proxy's admin signer slot holds 0x7d9e905f3c27d144849626d817e2739d55c68150
    {"storage": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "slot": 251, "is": "0x0000000000000000000000007d9e905f3c27d144849626d817e2739d55c68150"}
    found: 0x0000000000000000000000007d9e905f3c27d144849626d817e2739d55c68150
- [ok] proxy-name: name() through the proxy returns Phalanx, so it runs this contract's code
    {"call": "0x5109827877320bf5e4b2167b493ca0e914b0bf48", "fn": "name()(string)", "is": "Phalanx"}
    found: Phalanx
- [ok] src-init: initialize sets the stored admin signer
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "lines": [41, 50], "has": "_adminSigner = adminSigner;"}
    found: contracts/PhalanxV3.sol lines 41-50: function initialize(address adminSigner) public initializer { __ERC1155_init(""); __ERC1155URIStorage_init(); __Ownable_
- [ok] src-init-open: initialize is public and guarded by the initializer modifier
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "lines": [41, 43], "has": "public initializer"}
    found: contracts/PhalanxV3.sol lines 41-43: function initialize(address adminSigner) public initializer
- [ok] src-set: the owner can replace the stored admin signer
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "lines": [104, 111], "has": "function setAdminSigner"}
    found: contracts/PhalanxV3.sol lines 104-111: function setAdminSigner( address adminSigner ) external onlyOwner { _adminSigner = adminSigner; }
- [ok] src-mint: mint requires the signature check to pass
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "lines": [65, 68], "has": "require(_isValidSignature(digest, validationSignature), 'Invalid validation signature');"}
    found: contracts/PhalanxV3.sol lines 65-68: bytes32 digest = keccak256( abi.encode(mintType, tokenURI, baseId, msg.sender, price, erc20PaymentToken) ); require(_isV
- [ok] src-check: the signature check recovers with ecrecover and compares the recovered address with the stored admin signer
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "lines": [133, 141], "has": "signer == _adminSigner"}
    found: contracts/PhalanxV3.sol lines 133-141: function _isValidSignature(bytes32 digest, ValidationSignature memory validationSignature) internal view returns (bool) 
- [ok] src-decl: the admin signer is a stored address variable of this contract
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "contracts/PhalanxV3.sol", "line": 37, "has": "address private _adminSigner;"}
    found: contracts/PhalanxV3.sol lines 37-37: address private _adminSigner;
- [ok] src-initvar: the initialization flag is a state variable of Initializable
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 62, "has": "uint8 private _initialized;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 62-62: uint8 private _initialized;
- [ok] src-owner: the owner is a state variable of OwnableUpgradeable
    {"source": "0x2c971fc337ca9c954f242150f3b4c8efce77557d", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 22, "has": "address private _owner;"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 22-22: address private _owner;
