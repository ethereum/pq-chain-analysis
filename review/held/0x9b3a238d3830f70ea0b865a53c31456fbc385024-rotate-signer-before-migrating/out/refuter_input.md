# The author proposes: not-affected

Not affected at this address: this is upgradeable implementation code (VaultHandlerV8Upgradable), built on OpenZeppelin Initializable and OwnableUpgradeable and the project's *Upgradable bases (ReentrancyGuardUpgradable, HasCallbacksUpgradable, ERC165), with no constructor and a public initialize (VaultHandlerV8Upgradable.sol line 50), not a proxy and not a standalone contract in use. It was never initialized at its own address: initialized() is false, initialize() still succeeds from any caller, owner() is the zero address, and no witness is set (witnesses(0) and witnesses(0x1111...) are false; only addWitness writes the mapping, it is onlyOwner, and no owner was ever set). It holds 0 ETH at the block. This address is not itself a proxy: its EIP-1967 implementation slot is zero and its code has no upgradeTo or upgradeToAndCall selector. The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block (proxies_here 0, copies_direct 0, copies_same_deployer 0, run_by_proxy/delegate/7702 0), and the same-named VaultHandlerV8Upgradable proxy 0x23859b51117dbfbcdef5b757028b18d7759a4460 runs another implementation, 0x10980d8f4542ebee4ef972fd909eee3d472294e9 (its EIP-1967 implementation slot and its admin-only implementation() getter both return that address, not this one). Calling initialize here would only set up a fresh instance in this address's own storage under the caller's own keys. It is implementation code never used on its own, so not affected here.

# The author's checks, as run

- [ok] code: the address holds the 22,982-byte VaultHandlerV8Upgradable code
    {"code": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "is": "contract", "bytes": 22982}
    found: contract, 22,982 bytes
- [ok] eip1967-zero: the EIP-1967 implementation slot is zero: this address is not a proxy
    {"storage": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgradeTo selector
    {"selector": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade2: the runtime code has no upgradeToAndCall selector
    {"selector": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
- [ok] base-src: the contract inherits the project's *Upgradable bases
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 33, "has": "contract VaultHandlerV8Upgradable is ReentrancyGuardUpgradable, HasCallbacksUpgradable, ERC165 {"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 33-33: contract VaultHandlerV8Upgradable is ReentrancyGuardUpgradable, HasCallbacksUpgradable, ERC165 {
- [ok] claimable-src: its base chain includes OpenZeppelin OwnableUpgradeable
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/IsClaimable.sol", "line": 4, "has": "abstract contract IsClaimable is OwnableUpgradeable {"}
    found: contracts/IsClaimable.sol lines 4-4: abstract contract IsClaimable is OwnableUpgradeable {
- [ok] ownable-src: OwnableUpgradeable builds on OpenZeppelin Initializable
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/OwnableUpgradeable.sol", "line": 20, "has": "abstract contract OwnableUpgradeable is Initializable, ContextUpgradeable {"}
    found: contracts/OwnableUpgradeable.sol lines 20-20: abstract contract OwnableUpgradeable is Initializable, ContextUpgradeable {
- [ok] initializable-src: Initializable is the OpenZeppelin upgradeable initializer base
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 57, "has": "abstract contract Initializable {"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 57-57: abstract contract Initializable {
- [ok] init-src: initialize is public and guarded by the initializer modifier
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 50, "has": "function initialize() public initializer {"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 50-50: function initialize() public initializer {
- [ok] init-guard-src: the initializer runs only while the initialized version is zero
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "lines": [78, 84], "has": "_initialized < 1"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 78-84: modifier initializer() { bool isTopLevelCall = !_initializing; require( (isTopLevelCall && _initialized < 1) || (!Addres
- [ok] init-owner-src: the ownable initializer transfers ownership to the caller
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/OwnableUpgradeable.sol", "lines": [32, 33], "has": "_transferOwnership(_msgSender());"}
    found: contracts/OwnableUpgradeable.sol lines 32-33: function __Ownable_init_unchained() internal onlyInitializing { _transferOwnership(_msgSender());
- [ok] init-adds-witness-src: initialize adds the new owner as a witness
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 52, "has": "addWitness(owner());"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 52-52: addWitness(owner());
- [ok] init-flag-src: initialize sets the contract's own initialized flag at the end
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 61, "has": "initialized = true;"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 61-61: initialized = true;
- [ok] init-false: the contract's own initialized flag is false at the block
    {"call": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "initialized()(bool)", "is": false}
    found: False
- [ok] owner-zero: owner() is the zero address at the block
    {"call": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-open: initialize() succeeds from an arbitrary caller at the block: the initializer is open
    {"call": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "data": "0x8129fc1c", "from": "0x0000000000000000000000000000000000000009", "is": "0x"}
    found: 0x
- [ok] eth: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9b3a238d3830f70ea0b865a53c31456fbc385024"], "is": 0}
    found: 0
- [ok] witnesses-zero: the zero address, what a failed recovery returns, is not on the witness list
    {"call": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "witnesses(address)(bool)", "args": ["0x0000000000000000000000000000000000000000"], "is": false}
    found: False
- [ok] witnesses-any: an arbitrary address is not on the witness list
    {"call": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "fn": "witnesses(address)(bool)", "args": ["0x1111111111111111111111111111111111111111"], "is": false}
    found: False
- [ok] witnesses-src: witnesses are a stored address-to-bool mapping
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 45, "has": "mapping(address => bool) public witnesses;"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 45-45: mapping(address => bool) public witnesses;
- [ok] add-witness-src: only the owner can add a witness
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "lines": [162, 164], "has": "function addWitness(address _witness) public onlyOwner {"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 162-164: function addWitness(address _witness) public onlyOwner { witnesses[_witness] = true; }
- [ok] onlyowner-src: onlyOwner admits the owner or a caller with a bypass rule
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/IsBypassable.sol", "lines": [12, 16], "has": "require(owner() == _msgSender() || _canBypass, \"Not owner or able to bypass\");"}
    found: contracts/IsBypassable.sol lines 12-16: modifier onlyOwner virtual override { bool _canBypass = byPassable && byPassableFunction[_msgSender()][msg.sig]; require
- [ok] bypass-toggle-src: the bypass switch can be changed only by the owner
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/IsBypassable.sol", "lines": [31, 33], "has": "function toggleBypassability() public onlyOwner {"}
    found: contracts/IsBypassable.sol lines 31-33: function toggleBypassability() public onlyOwner { byPassable = !byPassable; }
- [ok] bypass-rule-src: bypass rules can be added only by the owner
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/IsBypassable.sol", "lines": [35, 40], "has": "function addBypassRule(address who, bytes4 functionSig, uint256 id) public onlyOwner {"}
    found: contracts/IsBypassable.sol lines 35-40: function addBypassRule(address who, bytes4 functionSig, uint256 id) public onlyOwner { byPassableFunction[who][functionS
- [ok] witness-require-src: a mint from a signed order needs a signature that recovers to a witness
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 111, "has": "require(witnesses[signer], 'Not Witnessed');"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 111-111: require(witnesses[signer], 'Not Witnessed');
- [ok] ecrecover-src: the signer is recovered with the ecrecover precompile
    {"source": "0x9b3a238d3830f70ea0b865a53c31456fbc385024", "file": "contracts/VaultHandlerV8Upgradable.sol", "line": 238, "has": "address addr = ecrecover(prefixedHash, v, r, s);"}
    found: contracts/VaultHandlerV8Upgradable.sol lines 238-238: address addr = ecrecover(prefixedHash, v, r, s);
- [ok] proxy-impl-sibling: the VaultHandlerV8Upgradable proxy 0x23859b51 points at another implementation, 0x10980d8f, not this address
    {"storage": "0x23859b51117dbfbcdef5b757028b18d7759a4460", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000010980d8f4542ebee4ef972fd909eee3d472294e9"}
    found: 0x00000000000000000000000010980d8f4542ebee4ef972fd909eee3d472294e9
- [ok] proxy-getter: the proxy's admin-only implementation getter returns 0x10980d8f, not this address
    {"call": "0x23859b51117dbfbcdef5b757028b18d7759a4460", "fn": "implementation()(address)", "from": "0xe276578235fb10f4d02a070be48a1503a98fd256", "is": "0x10980d8f4542ebee4ef972fd909eee3d472294e9"}
    found: 0x10980d8f4542ebee4ef972fd909eee3d472294e9
- [ok] sibling-code: the implementation the VaultHandlerV8Upgradable proxy runs is contract code
    {"code": "0x10980d8f4542ebee4ef972fd909eee3d472294e9", "is": "contract"}
    found: contract, 21,604 bytes
