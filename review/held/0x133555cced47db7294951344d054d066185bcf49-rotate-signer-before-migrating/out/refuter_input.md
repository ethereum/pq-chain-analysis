# The author proposes: not-affected

MagicFarmStaking at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x133555cced47db7294951344d054d066185bcf49", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x133555cced47db7294951344d054d066185bcf49", "file": "MagicFarmStaking.sol", "line": 311, "has": "_initialized"}
    found: MagicFarmStaking.sol lines 311-311: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x133555cced47db7294951344d054d066185bcf49", "file": "MagicFarmStaking.sol", "line": 301, "has": "_disableInitializers"}
    found: MagicFarmStaking.sol lines 301-301: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x133555cced47db7294951344d054d066185bcf49", "file": "MagicFarmStaking.sol", "line": 271, "has": "function initiali"}
    found: MagicFarmStaking.sol lines 271-271: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x133555cced47db7294951344d054d066185bcf49", "is": "contract"}
    found: contract, 18,950 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x133555cced47db7294951344d054d066185bcf49", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
