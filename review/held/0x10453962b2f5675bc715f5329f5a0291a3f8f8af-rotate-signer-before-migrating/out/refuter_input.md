# The author proposes: not-affected

This address is the Daily Cargo implementation, not a contract in use. Its only signed function, getDailyCargo, is onlyProxy and reverts when called here ('Function must be called through delegatecall'); upgradeTo is onlyProxy too, so nobody can change that at this address. It has minted nothing (totalSupply 0). The Daily Cargo proxy 0xca6d7604ae55ba1ba864c26692a91979f25cdb96 has minted 15,805 tokens and runs another implementation, 0x27427a8f21a499b766a51a4b6efa547d943fe6fd, whose code differs from this one; that proxy is the address to review as its own row.

# The author's checks, as run

- [ok] onlyproxy-src: onlyProxy reverts when the code runs at its own address, or through a proxy that does not point to it
    {"source": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol", "lines": [38, 40], "has": "Function must be called through delegatecall"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol lines 38-40: modifier onlyProxy() { require(address(this) != __self, "Function must be called through delegatecall"); require(_getImp
- [ok] signed-fn: the signed mint, which checks the stored signer, runs only through a proxy
    {"source": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "file": "contracts/DailyCargo.sol", "line": 136, "has": "function getDailyCargo(bytes calldata _signature) public nonReentrant onlyProxy {"}
    found: contracts/DailyCargo.sol lines 136-136: function getDailyCargo(bytes calldata _signature) public nonReentrant onlyProxy {
- [ok] direct-revert: calling the signed function at this address reverts before any signature check
    {"call": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "fn": "getDailyCargo(bytes)()", "args": ["0x"], "reverts_with": "Function must be called through delegatecall"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a00000000000000000000000000000000000000000)
- [ok] upgrade-revert: even the owner cannot upgrade this address to other code
    {"call": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "fn": "upgradeTo(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0xdda089b7a30b3f2aa819acbef6e96cc4627e1a4a", "reverts_with": "Function must be called through delegatecall"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a00000000000000000000000000000000000000000)
- [ok] upgrade-onlyproxy: upgradeTo and upgradeToAndCall are onlyProxy
    {"source": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol", "lines": [72, 85], "has": "function upgradeTo(address newImplementation) external virtual onlyProxy {"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol lines 72-85: function upgradeTo(address newImplementation) external virtual onlyProxy { _authorizeUpgrade(newImplementation); _upgrad
- [ok] supply: nothing was ever minted at this address
    {"call": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] impl-slot-here: this address is not a proxy itself
    {"storage": "0x10453962b2f5675bc715f5329f5a0291a3f8f8af", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] proxy-impl: the Daily Cargo proxy runs implementation 0x27427a8f…, not this address
    {"storage": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd"}
    found: 0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd
- [ok] proxy-name: the proxy is the Daily Cargo collection
    {"call": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "fn": "name()(string)", "is": "Daily Cargo"}
    found: Daily Cargo
- [ok] proxy-supply: the proxy is the collection in use
    {"call": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "fn": "totalSupply()(uint256)", "is": "15805"}
    found: 15805
- [ok] other-impl-code: the proxy's implementation is other code (23,769 bytes, against 24,441 here)
    {"code": "0x27427a8f21a499b766a51a4b6efa547d943fe6fd", "is": "contract", "bytes": 23769}
    found: contract, 23,769 bytes
