# The author proposes: not-affected

Not affected at this address: 0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537 is a bare deployment of the upgradeable StrategyAAVEV3CoreUSDe code (24,419 bytes), not a proxy: its EIP-1967 implementation, admin and beacon slots and its EIP-1822 slot are zero, and its runtime code has no upgradeTo or upgradeToAndCall selector. It was never initialized: the OpenZeppelin 5 Initializable slot is zero, owner(), orderSigner(), rebalancer(), flashloanHelper(), L2Receiver(), cexReceiver() and executor() read the zero address, safeProtocolRatio() reads 0, it holds 0 ETH and zero balances of the tokens it handles (USDe, sUSDe, sENA, USDT, USDC, aUSDe, asUSDe, dUSDT, dUSDC), and the row records 0 calls in the 90 days before the block. The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block (proxies_here 0, copies_direct 0, copies_same_deployer 0, run_by_proxy/delegate/7702 0), so a proxy or clone that runs it, if one turns up, is its own row; the same-named proxies 0xb3e6fc32cd058a1dd5ac8b0246e1701737764399 and 0x9ffe77146cc1da3edb87af163c6c32bab474b464 hold other implementations in their EIP-1967 slots (0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6 and 0x454b18644bf8d65ee5d3cf1c530f17b3e833d637), not this address, and each already has its own card. isValidSignature (StrategyAAVEV3CoreUSDe.sol lines 298-304) returns the ERC-1271 magic value only when ECDSA.recover of the hash equals orderSigner, which is zero here: a valid ECDSA signature returns 0x00000000, and a signature that recovers to no address reverts with ECDSAInvalidSignature (0xf645eedf), so no key is trusted at this address. Its initializer is still open (a simulated initialize from an arbitrary caller succeeds), but that would only set up a fresh instance in this address's own storage under the caller's own keys; Ethena's minting contract, the order flow its source names, does not list this address as a whitelisted benefactor at the block. Implementation code not in use on its own: not affected here.

# The author's checks, as run

- [ok] code: the address holds 24,419 bytes of StrategyAAVEV3CoreUSDe contract code, not a delegation
    {"code": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "is": "contract", "bytes": 24419}
    found: contract, 24,419 bytes
- [ok] impl-slot-zero: the EIP-1967 implementation slot is zero: this address is not a proxy
    {"storage": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin-slot-zero: the EIP-1967 admin slot is zero
    {"storage": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] beacon-slot-zero: the EIP-1967 beacon slot is zero
    {"storage": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eip1822-zero: the EIP-1822 proxiable slot is zero
    {"storage": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "slot": "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgradeTo selector
    {"selector": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade-and-call: the runtime code has no upgradeToAndCall selector
    {"selector": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
- [ok] init-slot: the OpenZeppelin 5 Initializable version slot is zero: never initialized
    {"storage": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-slot-src: Initializable keeps its version in the namespaced slot read above
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "dependencies/@openzeppelin-contracts-upgradeable-5.0.2/proxy/utils/Initializable.sol", "line": 77, "has": "bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;"}
    found: dependencies/@openzeppelin-contracts-upgradeable-5.0.2/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] init-src: the code is set up through a public initializer guarded by the initializer modifier
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "line": 137, "has": "function initialize(bytes calldata _initBytes) external initializer {"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 137-137: function initialize(bytes calldata _initBytes) external initializer {
- [ok] init-owner-src: initialize sets the owner from its argument
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "line": 153, "has": "__Ownable_init(admin_);"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 153-153: __Ownable_init(admin_);
- [ok] init-signer-src: initialize sets the order signer from its argument
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "line": 157, "has": "orderSigner = orderSigner_;"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 157-157: orderSigner = orderSigner_;
- [ok] init-guard-src: the initializer runs only while the version is zero
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "dependencies/@openzeppelin-contracts-upgradeable-5.0.2/proxy/utils/Initializable.sol", "lines": [117, 122], "has": "bool initialSetup = initialized == 0 && isTopLevelCall;"}
    found: dependencies/@openzeppelin-contracts-upgradeable-5.0.2/proxy/utils/Initializable.sol lines 117-122: bool initialSetup = initialized == 0 && isTopLevelCall; bool construction = initialized == 1 && address(this).code.lengt
- [ok] init-open: initialize(bytes) succeeds from an arbitrary caller at the block: the initializer is open
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "data": "0x439fab91000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000b000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000d", "from": "0x0000000000000000000000000000000000000001", "is": "0x"}
    found: 0x
- [ok] owner-zero: owner() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: the stored order signer is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "orderSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] rebalancer-zero: rebalancer() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "rebalancer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] helper-zero: flashloanHelper() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "flashloanHelper()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] l2-zero: L2Receiver() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "L2Receiver()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] cex-zero: cexReceiver() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "cexReceiver()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] executor-zero: executor() is the zero address at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "executor()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ratio-zero: safeProtocolRatio() is 0 at the block
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "safeProtocolRatio()(uint256)", "is": 0}
    found: 0
- [ok] setter-src: after initialization only the owner can replace the order signer
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "lines": [215, 219], "has": "function updateOrderSigner(address _newOrderSigner) external onlyOwner {"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 215-219: function updateOrderSigner(address _newOrderSigner) external onlyOwner { if (_newOrderSigner == address(0)) revert Error
- [ok] setter-reverts: updateOrderSigner reverts for an arbitrary caller with OwnableUnauthorizedAccount
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "updateOrderSigner(address)", "args": ["0x0000000000000000000000000000000000000009"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'})
- [ok] eth-zero: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] usde-zero: the address holds no USDe at the block
    {"call": "0x4c9edd5852cd905f086c759e8383e09bff1e68b3", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] susde-zero: the address holds no sUSDe at the block
    {"call": "0x9d39a5de30e57443bff2a8307a4256c8797a3497", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] sena-zero: the address holds no sENA at the block
    {"call": "0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] usdt-zero: the address holds no USDT at the block
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] usdc-zero: the address holds no USDC at the block
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] ausde-zero: the address holds no aUSDe at the block
    {"call": "0x4f5923fc5fd4a93352581b38b7cd26943012decf", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] asusde-zero: the address holds no asUSDe at the block
    {"call": "0x4579a27af00a62c0eb156349f31b345c08386419", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] dusdt-zero: the address holds no dUSDT at the block
    {"call": "0x6df1c1e379bc5a00a7b4c6e67a203333772f45a8", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] dusdc-zero: the address holds no dUSDC at the block
    {"call": "0x72e95b8931767c79ba4eee721354d6e99a61d004", "fn": "balanceOf(address)(uint256)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": 0}
    found: 0
- [ok] isvalid-src: isValidSignature returns the ERC-1271 magic value only when ECDSA recovers orderSigner
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "lines": [298, 304], "has": "if (ECDSA.recover(_hash, _signature) == orderSigner) {"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 298-304: function isValidSignature(bytes32 _hash, bytes calldata _signature) external view returns (bytes4 magic) { if (ECDSA.rec
- [ok] isvalid-else-src: any other recovery returns the invalid magic value 0x00000000
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "line": 302, "has": "magic = hex\"00000000\";"}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 302-302: magic = hex"00000000";
- [ok] ecdsa-zero-src: a recovery that yields no address is treated as an invalid signature
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol", "lines": [142, 144], "has": "if (signer == address(0)) {"}
    found: dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol lines 142-144: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw-src: ECDSA.recover turns that invalid signature into an ECDSAInvalidSignature revert
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol", "lines": [166, 167], "has": "revert ECDSAInvalidSignature();"}
    found: dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol lines 166-167: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [ok] isvalid-reverts: a 65-byte signature that recovers to no address makes isValidSignature revert with ECDSAInvalidSignature
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "reverts_with": "0xf645eedf"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf645eedf'})
- [ok] isvalid-invalid: a valid ECDSA signature does not match the zero order signer and returns 0x00000000
    {"call": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c"], "is": "0x00000000"}
    found: 0x00000000
- [ok] ethena-src: the source names the order signer as the key for Ethena orders
    {"source": "0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537", "file": "src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol", "lines": [83, 84], "has": "// For ethena order."}
    found: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol lines 83-84: // For ethena order. address public orderSigner;
- [ok] ethena-benefactor: Ethena's minting contract does not list this address as a whitelisted benefactor at the block
    {"call": "0xe3490297a08d6fc8da46edb7b6142e4f461b62d3", "fn": "isWhitelistedBenefactor(address)(bool)", "args": ["0x9bb8bc607a6ef3bcc1b4f77ea2ddeda2bc931537"], "is": false}
    found: False
- [ok] proxy1-slot: the same-named proxy 0xb3e6fc32 runs another implementation 0x64c0368e, not this address
    {"storage": "0xb3e6fc32cd058a1dd5ac8b0246e1701737764399", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000064c0368e496676926cb9b92eecea8f5f8a5bd2e6"}
    found: 0x00000000000000000000000064c0368e496676926cb9b92eecea8f5f8a5bd2e6
- [ok] proxy2-slot: the same-named proxy 0x9ffe7714 runs another implementation 0x454b1864, not this address
    {"storage": "0x9ffe77146cc1da3edb87af163c6c32bab474b464", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000454b18644bf8d65ee5d3cf1c530f17b3e833d637"}
    found: 0x000000000000000000000000454b18644bf8d65ee5d3cf1c530f17b3e833d637
- [ok] other-impl1-code: the implementation the 0xb3e6fc32 proxy runs is contract code
    {"code": "0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6", "is": "contract"}
    found: contract, 24,419 bytes
- [ok] other-impl2-code: the implementation the 0x9ffe7714 proxy runs is contract code
    {"code": "0x454b18644bf8d65ee5d3cf1c530f17b3e833d637", "is": "contract"}
    found: contract, 24,554 bytes
