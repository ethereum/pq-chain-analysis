# The author proposes: not-affected

VaultAdapter at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x0e74c592fd89d00ee77dbfceb51a298ee28d8c1b", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x0e74c592fd89d00ee77dbfceb51a298ee28d8c1b", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x0e74c592fd89d00ee77dbfceb51a298ee28d8c1b", "file": "contracts/VaultAdapter.sol", "line": 56, "has": "function initiali"}
    found: contracts/VaultAdapter.sol lines 56-56: function initialize(address _operator, address _dexVault, address _engine, address _usdc, address owner)
- [ok] code: the address holds contract code
    {"code": "0x0e74c592fd89d00ee77dbfceb51a298ee28d8c1b", "is": "contract"}
    found: contract, 10,115 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x0e74c592fd89d00ee77dbfceb51a298ee28d8c1b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
