# The author proposes: not-affected

0x88da4af4556365e06617ed74ae6e299a35a58463 is a UUPS implementation contract, not a proxy: its EIP-1967 implementation slot is zero, its code inherits UUPSUpgradeable, and its upgrade entry point is in the runtime code. It was never initialized: its initializer flag at slot 0 is zero, and its AccessManager and all six other configured addresses are zero. Its code recovers purchase signatures with ecrecover and requires the back-end role in AccessManager, but a purchase call reverts at the block and it holds no ETH. The public initializer has no access check and succeeds from an arbitrary caller; calling it sets up a fresh instance in this address's own storage with the AccessManager the caller passes, so this address is not in use.

# The author's checks, as run

- [ok] code: the address holds the 13,057-byte SalesManager contract code
    {"code": "0x88da4af4556365e06617ed74ae6e299a35a58463", "is": "contract", "bytes": 13057}
    found: contract, 13,057 bytes
- [ok] impl: the code is a UUPS implementation contract
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/SalesManager.sol", "line": 15, "has": "contract SalesManager is ISalesManager, PausableUpgradeable, UUPSUpgradeable {"}
    found: contracts/implementations/SalesManager.sol lines 15-15: contract SalesManager is ISalesManager, PausableUpgradeable, UUPSUpgradeable {
- [ok] notproxy: the EIP-1967 implementation slot is zero, so this address is not a proxy
    {"storage": "0x88da4af4556365e06617ed74ae6e299a35a58463", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] uups: the UUPS upgrade entry point is in the runtime code
    {"selector": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "upgradeToAndCall(address,bytes)"}
    found: 0x4f1ef286 present
- [ok] ecdsa: each signature is recovered with a bare ecrecover
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/libraries/SigRecovery.sol", "line": 45, "has": "recoveredAddress = ecrecover(hashOfMessage, v, r, s);"}
    found: contracts/implementations/libraries/SigRecovery.sol lines 45-45: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
- [ok] role: a signature counts only if the recovered address holds the back-end role
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/SalesManager.sol", "line": 82, "has": "if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {"}
    found: contracts/implementations/SalesManager.sol lines 82-82: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
- [ok] purchase: purchases call the signature check
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/SalesManager.sol", "line": 184, "has": "_verifyPurchaseSignature(_authorisationParams);"}
    found: contracts/implementations/SalesManager.sol lines 184-184: _verifyPurchaseSignature(_authorisationParams);
- [ok] no1271: the runtime code has no ERC-1271 selector
    {"bytecode": "0x88da4af4556365e06617ed74ae6e299a35a58463", "has": "1626ba7e", "absent": true}
    found: absent in 13,057 bytes
- [ok] init: the contract is set up by a public initializer
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/SalesManager.sol", "line": 35, "has": "function initialize(ConstructorParams memory _params) public initializer {"}
    found: contracts/implementations/SalesManager.sol lines 35-35: function initialize(ConstructorParams memory _params) public initializer {
- [ok] init-set: the initializer sets the access manager from its parameter
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "contracts/implementations/SalesManager.sol", "line": 51, "has": "AccessManager = _params.AccessManager;"}
    found: contracts/implementations/SalesManager.sol lines 51-51: AccessManager = _params.AccessManager;
- [ok] initflag: the initializer flag is the first storage variable
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 63, "has": "uint8 private _initialized;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] initwrite: the initializer sets that flag when it runs
    {"source": "0x88da4af4556365e06617ed74ae6e299a35a58463", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 90, "has": "_initialized = 1;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 90-90: _initialized = 1;
- [ok] slot0: the initializer flag is zero: the contract was never initialized
    {"storage": "0x88da4af4556365e06617ed74ae6e299a35a58463", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] am-zero: the access manager is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "AccessManager()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impt-zero: the platform token address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "IMPTAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] usdc-zero: the USDC address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "USDCAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] weth-zero: the WETH address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "WETHAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] nft-zero: the carbon credit NFT address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "CarbonCreditNFTContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] soul-zero: the soulbound token address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "SoulboundToken()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] treasury-zero: the treasury address is unset at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "fn": "IMPTTreasuryAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth-zero: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x88da4af4556365e06617ed74ae6e299a35a58463"], "is": 0}
    found: 0
- [ok] purchase-reverts: a purchase call on this address reverts at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "data": "0x8db15e7000000000000000000000000000000000000000000000000000000000000000200101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] init-open: the public initializer succeeds from an arbitrary caller at the block
    {"call": "0x88da4af4556365e06617ed74ae6e299a35a58463", "data": "0x67d5f3370000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000007", "from": "0x0000000000000000000000000000000000000001", "is": "0x"}
    found: 0x
