# The author proposes: not-affected

KANOJOHatanoYuiNFT at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists at this address. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 62, "has": "_initialized"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 62-62: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 52, "has": "_disableInitializers"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 52-52: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 23, "has": "function initiali"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 23-23: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "is": "contract"}
    found: contract, 14,062 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x0f90ae17c2a88d1263e56b09cfe27349e71a3f78", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
