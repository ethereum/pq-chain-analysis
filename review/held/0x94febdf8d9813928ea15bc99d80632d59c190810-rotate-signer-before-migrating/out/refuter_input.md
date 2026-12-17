# The author proposes: not-affected

NativeRouter at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: OpenZeppelin 4 Initializable's version in slot 50 is 255, initialize reverts "Initializable: contract is already initialized", and no owner, factory or widget fee signer is set (each reads the zero address). It holds 0 ETH and is not a proxy itself. The code runs at the proxy 0xead050515e10fdb3540ccd6f8236c46790508a76, whose EIP-1967 implementation slot names this address and whose own state has an owner and a widget fee signer set; that proxy is the copy in use and has a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] code: the address holds the 22,873-byte NativeRouter implementation code
    {"code": "0x94febdf8d9813928ea15bc99d80632d59c190810", "is": "contract", "bytes": 22873}
    found: contract, 22,873 bytes
- [ok] impl-slot: the EIP-1967 implementation slot at this address is zero, so it is not a proxy
    {"storage": "0x94febdf8d9813928ea15bc99d80632d59c190810", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-getter: getImplementation() at this address returns the zero address
    {"call": "0x94febdf8d9813928ea15bc99d80632d59c190810", "fn": "getImplementation()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] locked: the Initializable version at slot 50 is 255: the initializers are disabled
    {"storage": "0x94febdf8d9813928ea15bc99d80632d59c190810", "slot": "0x32", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] periph-vars: PeripheryState declares three storage variables: factory, WETH9 and weth9Unwrapper
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/libraries/PeripheryState.sol", "lines": [8, 10], "has": "address public override factory; address public override WETH9; address payable public weth9Unwrapper;"}
    found: contracts/libraries/PeripheryState.sol lines 8-10: address public override factory; address public override WETH9; address payable public weth9Unwrapper;
- [ok] periph-gap: PeripheryState reserves 47 slots after its three addresses, 50 slots in all
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/libraries/PeripheryState.sol", "line": 26, "has": "uint256[47] private __gap;"}
    found: contracts/libraries/PeripheryState.sol lines 26-26: uint256[47] private __gap;
- [ok] lock-src: Initializable keeps its version in a state variable
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 63, "has": "uint8 private _initialized;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] disable-src: the constructor disables the initializers at deployment
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "line": 64, "has": "_disableInitializers();"}
    found: contracts/NativeRouter.sol lines 64-64: _disableInitializers();
- [ok] init-src: the setup function initialize is guarded by the initializer modifier
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "line": 52, "has": "function initialize(address factory, address weth9, address _widgetFeeSigner) public initializer {"}
    found: contracts/NativeRouter.sol lines 52-52: function initialize(address factory, address weth9, address _widgetFeeSigner) public initializer {
- [ok] init-revert: initialize reverts from an arbitrary caller: this address can never be set up
    {"call": "0x94febdf8d9813928ea15bc99d80632d59c190810", "fn": "initialize(address,address,address)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "from": "0x0000000000000000000000000000000000000009", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] owner-zero: no owner is set at this address
    {"call": "0x94febdf8d9813928ea15bc99d80632d59c190810", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: no widget fee signer is set at this address
    {"call": "0x94febdf8d9813928ea15bc99d80632d59c190810", "fn": "widgetFeeSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] factory-zero: the factory is unset at this address
    {"call": "0x94febdf8d9813928ea15bc99d80632d59c190810", "fn": "factory()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth-zero: the address holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x94febdf8d9813928ea15bc99d80632d59c190810"], "is": 0}
    found: 0
- [ok] proxy-code: the account that runs this code is a 680-byte proxy contract
    {"code": "0xead050515e10fdb3540ccd6f8236c46790508a76", "is": "contract", "bytes": 680}
    found: contract, 680 bytes
- [ok] proxy-slot: the proxy's EIP-1967 implementation slot names this address
    {"storage": "0xead050515e10fdb3540ccd6f8236c46790508a76", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000094febdf8d9813928ea15bc99d80632d59c190810"}
    found: 0x00000000000000000000000094febdf8d9813928ea15bc99d80632d59c190810
- [ok] proxy-slot0: slot 0 of the running proxy holds its factory, so the layout starts with PeripheryState
    {"storage": "0xead050515e10fdb3540ccd6f8236c46790508a76", "slot": "0x0", "is": "0x00000000000000000000000085b0f66e83515ff4e825dfcaa58e040e08278ef9"}
    found: 0x00000000000000000000000085b0f66e83515ff4e825dfcaa58e040e08278ef9
- [ok] proxy-factory: the proxy's factory getter returns that same address
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "factory()(address)", "is": "0x85b0f66e83515ff4e825dfcaa58e040e08278ef9"}
    found: 0x85b0f66e83515ff4e825dfcaa58e040e08278ef9
- [ok] proxy-slot50: the proxy's Initializable version at slot 50 is 1, as an initialized contract
    {"storage": "0xead050515e10fdb3540ccd6f8236c46790508a76", "slot": "0x32", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-delegatecall: the proxy's fallback copies the calldata and delegatecalls to the implementation
    {"bytecode": "0xead050515e10fdb3540ccd6f8236c46790508a76", "has": "3660008037600080366000845af4"}
    found: present in 680 bytes
- [ok] proxy-impl-getter: the proxy's getImplementation() returns this address
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "getImplementation()(address)", "is": "0x94febdf8d9813928ea15bc99d80632d59c190810"}
    found: 0x94febdf8d9813928ea15bc99d80632d59c190810
- [ok] proxy-owner: the proxy has an owner set
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "owner()(address)", "is": "0x83fc28e6962e41e38f7854308eff827e3f6b906b"}
    found: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- [ok] proxy-signer: the proxy has a widget fee signer set
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "widgetFeeSigner()(address)", "is": "0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae"}
    found: 0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae
