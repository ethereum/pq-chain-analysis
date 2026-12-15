# The author proposes: not-affected

This contract at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x080c3ed3114b10cc8f041131ab08311ade776098", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x080c3ed3114b10cc8f041131ab08311ade776098", "file": "MintableEditionsFreePhasesGlobalUserLimit.sol", "line": 358, "has": "_initialized"}
    found: MintableEditionsFreePhasesGlobalUserLimit.sol lines 358-358: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x080c3ed3114b10cc8f041131ab08311ade776098", "file": "MintableEditionsFreePhasesGlobalUserLimit.sol", "line": 348, "has": "_disableInitializers"}
    found: MintableEditionsFreePhasesGlobalUserLimit.sol lines 348-348: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x080c3ed3114b10cc8f041131ab08311ade776098", "file": "MintableEditionsFreePhasesGlobalUserLimit.sol", "line": 319, "has": "function initiali"}
    found: MintableEditionsFreePhasesGlobalUserLimit.sol lines 319-319: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x080c3ed3114b10cc8f041131ab08311ade776098", "is": "contract"}
    found: contract, 16,588 bytes
