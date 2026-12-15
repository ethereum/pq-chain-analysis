# The author proposes: not-affected

This address is the KitV1 implementation, locked at deployment and never initialized: its constructor disables initializers (slot 0 holds 255) and initialize reverts, so its signer, owner and max supply stay zero. safeMint then always reverts on the supply check, and no function sets the signer. Proxies or clones that run this code keep their own state and are their own rows.

# The author's checks, as run

- [ok] ctor: the constructor locks the implementation against initialization
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "lines": [76, 78], "has": "_disableInitializers();"}
    found: contracts/KitV1.sol lines 76-78: constructor() { _disableInitializers(); }
- [ok] disable: _disableInitializers sets the initialized version to 255
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "lines": [131, 135], "has": "_initialized = type(uint8).max;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 131-135: function _disableInitializers() internal virtual { require(!_initializing, "Initializable: contract is initializing"); i
- [ok] init-flag: slot 0 (_initialized) holds 255: initializers are disabled at this address
    {"storage": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "slot": 0, "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] init-reverts: initialize cannot be called at this address, so no signer, owner or supply can be set
    {"call": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "from": "0x0000000000000000000000000000000000000001", "data": "0xc985527a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000161000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016300000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] signer-only-write: the signer is written only in initialize; the contract has no setter for it
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "lines": [80, 92], "has": "_signer = config.signer;"}
    found: contracts/KitV1.sol lines 80-92: function initialize(Config memory config) public initializer { __ERC721_init_unchained(config.name, config.symbol); __ER
- [ok] signer-zero: the _signer slot (358, after the inherited gaps) is zero
    {"storage": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "slot": 358, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner-zero: the address has no owner, so no owner function can be called
    {"call": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] maxsupply-zero: the max supply is zero
    {"call": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "fn": "maxSupply()(uint256)", "is": 0}
    found: 0
- [ok] supply-require: safeMint requires the next token id below the max supply, which zero never allows
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "line": 161, "has": "require(tokenId < maxSupply, \"Exceed the max supply\");"}
    found: contracts/KitV1.sol lines 161-161: require(tokenId < maxSupply, "Exceed the max supply");
- [ok] sig-check: the only signature check compares the recovered address with the stored signer
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "line": 144, "has": "require(_verifySigner(hash, signature, _signer), \"Invalid signature\");"}
    found: contracts/KitV1.sol lines 144-144: require(_verifySigner(hash, signature, _signer), "Invalid signature");
