# The author proposes: not-affected

MultisigCommitter at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "file": "lib/openzeppelin-contracts-upgradeable-v4/contracts/proxy/utils/Initializable.sol", "line": 63, "has": "_initialized"}
    found: lib/openzeppelin-contracts-upgradeable-v4/contracts/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "file": "contracts/state-transition/validators/MultisigCommitter.sol", "line": 55, "has": "_disableInitializers"}
    found: contracts/state-transition/validators/MultisigCommitter.sol lines 55-55: _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "file": "contracts/state-transition/validators/MultisigCommitter.sol", "line": 62, "has": "function initiali"}
    found: contracts/state-transition/validators/MultisigCommitter.sol lines 62-62: function initializeV2(address _initialOwner, uint32 _initialExecutionDelay) external reinitializer(2) {
- [ok] code: the address holds contract code
    {"code": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "is": "contract"}
    found: contract, 17,921 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x1197e1cb3a4e0b5f86438c90079054bdc956a487", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
