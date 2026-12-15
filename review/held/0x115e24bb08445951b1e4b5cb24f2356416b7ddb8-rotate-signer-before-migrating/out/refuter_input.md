# The author proposes: not-affected

This address is SmartSavings implementation code that is not used on its own: at the block its owner and its signer are both zero, so no key is trusted here to rotate. The deposit check compares the recovered address with the stored signer, and the recovery reverts when it gets the zero address, so no signature can match. Only the owner can allow a protocol or set a signer, and the owner is zero. The address holds no ETH. The proxy 0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f that once ran this code now runs implementation 0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6 with its own owner and signer, and has its own card.

# The author's checks, as run

- [ok] is-code: the address holds contract code (the SmartSavings implementation)
    {"code": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "is": "contract"}
    found: contract, 7,777 bytes
- [ok] owner-zero: the owner is unset at the block
    {"call": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: the stored signer is unset at the block
    {"call": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ownable-slot-zero: the Ownable storage slot holds no owner
    {"storage": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "slot": "0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] compare: a deposit signature counts only if the recovered address equals the stored signer
    {"source": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "file": "contracts/smart-savings/SmartSavings.sol", "line": 238, "has": "return ECDSA.recover(hash, _signature) == signer;"}
    found: contracts/smart-savings/SmartSavings.sol lines 238-238: return ECDSA.recover(hash, _signature) == signer;
- [ok] zero-revert: a recovery that yields the zero address is an error, so it never matches a zero signer
    {"source": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [143, 144], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 143-144: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
- [ok] setsigner: only the owner can change the signer
    {"source": "0x115e24bb08445951b1e4b5cb24f2356416b7ddb8", "file": "contracts/smart-savings/SmartSavings.sol", "lines": [264, 267], "has": "function setSigner(address _signer) public onlyOwner {"}
    found: contracts/smart-savings/SmartSavings.sol lines 264-267: function setSigner(address _signer) public onlyOwner { signer = _signer; emit SignerChanged(_signer); }
- [ok] eth-zero: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x115e24bb08445951b1e4b5cb24f2356416b7ddb8"], "is": "0"}
    found: 0
- [ok] proxy-moved: the proxy that once ran this code now runs another implementation
    {"storage": "0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000004ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6"}
    found: 0x0000000000000000000000004ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6
