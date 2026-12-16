# The author proposes: not-affected

Not affected at this address: this is an upgradeable implementation contract (WasabiShortPool, built on OpenZeppelin Initializable, OwnableUpgradeable, UUPSUpgradeable, EIP712Upgradeable and ReentrancyGuardUpgradeable; its initialize is the 'initializer for proxy', WasabiShortPool.sol lines 13-17), not a proxy and not a standalone contract in use. It was never initialized at its own address: the initializer version slot is zero, owner() and addressProvider() are the zero address, and the address holds 0 ETH. Its only signature check recovers an ECDSA signer with ecrecover and compares it with owner() (BaseWasabiPool.sol lines 204-210), so no signer key is set here, and the code has no ERC-1271 selector. The setup function initialize is still open: whoever calls it becomes owner and chooses the addressProvider, starting a fresh empty pool in this address's own storage (a simulated call from an arbitrary sender succeeds). The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block (proxies_here 0, copies_direct 0, copies_same_deployer 0, run_by_proxy/delegate/7702 0), and the known Wasabi pool proxy 0x0fdc7b5ce282763d5372a44b01db65e14830d8ff runs another implementation (0x61d0df7c0978d04071c6f1e94beba96e075ebe12), not this address. It is implementation code never used on its own, so not affected here.

# The author's checks, as run

- [ok] code: the address holds the 18,903-byte WasabiShortPool contract code
    {"code": "0x92361209071c76e031133def9092d4920a9312f2", "is": "contract", "bytes": 18903}
    found: contract, 18,903 bytes
- [ok] recover: the signature check recovers a signer with ecrecover and requires it to equal owner()
    {"source": "0x92361209071c76e031133def9092d4920a9312f2", "file": "contracts/BaseWasabiPool.sol", "lines": [204, 210], "has": "address signer = ecrecover(typedDataHash, _signature.v, _signature.r, _signature.s); if (owner() != signer)"}
    found: contracts/BaseWasabiPool.sol lines 204-210: function _validateSignature(bytes32 _structHash, IWasabiPerps.Signature calldata _signature) internal view { bytes32 typ
- [ok] owner: no owner key is set at the block
    {"call": "0x92361209071c76e031133def9092d4920a9312f2", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] initialized: the initializer version is zero: the contract was never initialized
    {"storage": "0x92361209071c76e031133def9092d4920a9312f2", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] address-provider: the address provider set during initialization is unset at the block
    {"call": "0x92361209071c76e031133def9092d4920a9312f2", "fn": "addressProvider()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-fn: the contract is set up by a public initializer
    {"source": "0x92361209071c76e031133def9092d4920a9312f2", "file": "contracts/WasabiShortPool.sol", "line": 15, "has": "function initialize(IAddressProvider _addressProvider) public initializer"}
    found: contracts/WasabiShortPool.sol lines 15-15: function initialize(IAddressProvider _addressProvider) public initializer {
- [ok] init-sets: initialization sets the owner to the caller
    {"source": "0x92361209071c76e031133def9092d4920a9312f2", "file": "contracts/BaseWasabiPool.sol", "lines": [40, 48], "has": "__Ownable_init(msg.sender);"}
    found: contracts/BaseWasabiPool.sol lines 40-48: function __BaseWasabiPool_init(bool _isLongPool, IAddressProvider _addressProvider) public onlyInitializing { __Ownable_
- [ok] initialize-open: the initializer is still open: a call with an address provider contract succeeds and would set up a new owner and empty pool
    {"call": "0x92361209071c76e031133def9092d4920a9312f2", "data": "0xc4d66de8000000000000000000000000000000000000000000000000000000000000beef", "from": "0x0000000000000000000000000000000000000001", "is": "0x", "override": {"0x000000000000000000000000000000000000beef": {"code": "0x73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc260005260206000f3"}}}
    found: 0x
- [ok] no-eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x92361209071c76e031133def9092d4920a9312f2"], "is": 0}
    found: 0
- [ok] not-proxy: this address is not itself a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0x92361209071c76e031133def9092d4920a9312f2", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x92361209071c76e031133def9092d4920a9312f2", "has": "0x1626ba7e", "absent": true}
    found: absent in 18,903 bytes
- [ok] proxy-impl: the known Wasabi pool proxy points at another implementation, not this address
    {"storage": "0x0fdc7b5ce282763d5372a44b01db65e14830d8ff", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000061d0df7c0978d04071c6f1e94beba96e075ebe12"}
    found: 0x00000000000000000000000061d0df7c0978d04071c6f1e94beba96e075ebe12
- [ok] uuys: the contract is a UUPS-upgradeable implementation built on OpenZeppelin upgradeable base contracts
    {"source": "0x92361209071c76e031133def9092d4920a9312f2", "file": "contracts/BaseWasabiPool.sol", "line": 18, "has": "abstract contract BaseWasabiPool is IWasabiPerps, UUPSUpgradeable, OwnableUpgradeable, ReentrancyGuardUpgradeable, EIP712Upgradeable {"}
    found: contracts/BaseWasabiPool.sol lines 18-18: abstract contract BaseWasabiPool is IWasabiPerps, UUPSUpgradeable, OwnableUpgradeable, ReentrancyGuardUpgradeable, EIP71
- [ok] init-for-proxy: the source documents initialize as the initializer for a proxy
    {"source": "0x92361209071c76e031133def9092d4920a9312f2", "file": "contracts/WasabiShortPool.sol", "line": 13, "has": "/// @dev initializer for proxy"}
    found: contracts/WasabiShortPool.sol lines 13-13: /// @dev initializer for proxy
