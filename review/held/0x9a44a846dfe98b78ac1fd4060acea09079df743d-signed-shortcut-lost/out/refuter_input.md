# The author proposes: not-affected

ListaOFTv2 at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists, no owner is set and no ETH is held at this address. Its code runs at the proxy 0xaabdb19633ee1af7200d8a1fcc20c803130f23ba with that account's own state, which is added as a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 63, "has": "_initialized"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] disable: the constructor disables the initializers, so the code can only be used behind a proxy
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "line": 54, "has": "_disableInitializers"}
    found: contracts/oft/v2/ListaOFTv2.sol lines 54-54: _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "line": 67, "has": "function initialize("}
    found: contracts/oft/v2/ListaOFTv2.sol lines 67-67: function initialize(
- [ok] code: the address holds contract code
    {"code": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "is": "contract"}
    found: contract, 23,709 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-eth: no ETH is held at this address
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9a44a846dfe98b78ac1fd4060acea09079df743d"], "is": 0}
    found: 0
- [ok] copy: the proxy 0xaabdb19633ee1af7200d8a1fcc20c803130f23ba runs this code with its own state
    {"storage": "0xaabdb19633ee1af7200d8a1fcc20c803130f23ba", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009a44a846dfe98b78ac1fd4060acea09079df743d"}
    found: 0x0000000000000000000000009a44a846dfe98b78ac1fd4060acea09079df743d
