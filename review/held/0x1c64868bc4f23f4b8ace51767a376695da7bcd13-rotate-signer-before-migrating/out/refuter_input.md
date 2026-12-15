# The author proposes: not-affected

RestakingOperator at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x1c64868bc4f23f4b8ace51767a376695da7bcd13", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x1c64868bc4f23f4b8ace51767a376695da7bcd13", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x1c64868bc4f23f4b8ace51767a376695da7bcd13", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 21, "has": "function initiali"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 21-21: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x1c64868bc4f23f4b8ace51767a376695da7bcd13", "is": "contract"}
    found: contract, 4,788 bytes
