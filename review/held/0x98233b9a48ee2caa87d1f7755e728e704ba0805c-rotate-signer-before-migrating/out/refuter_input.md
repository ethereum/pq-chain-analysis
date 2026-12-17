# The author proposes: not-affected

This address is implementation code that was never initialized or used alone: isInitialized() is false, owner(), validatorContract(), erc677token() and feeManagerContract() are unset, deployedAtBlock() is 0, and it holds no ETH; requiredSignatures() and executeSignatures revert because no validator contract is set. Its initializer is still open (a simulated initialize succeeds), but it would write only this address's own storage. The upgradeability proxy 0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0 delegatecalls to it (implementation() and storage slot 2 return this address) and runs its code with its own state: isInitialized() is true, owner 0x131c608ee32e18430edb439296d1d40819b509e9, validatorContract 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1, requiredSignatures 1, deployedAtBlock 7354429. That proxy is the copy in use; not affected here.

# The author's checks, as run

- [ok] code-impl: this address holds 14,771 bytes of contract code, not an EIP-7702 delegation
    {"code": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "is": "contract", "bytes": 14771}
    found: contract, 14,771 bytes
- [ok] no-proxy-impl-slot: the EIP-1967 implementation slot is zero: this address is not a proxy
    {"storage": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-proxy-admin-slot: the EIP-1967 admin slot is zero
    {"storage": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-proxy-beacon-slot: the EIP-1967 beacon slot is zero
    {"storage": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-proxiable-slot: the EIP-1822 proxiable slot is zero
    {"storage": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "slot": "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-no-proxyowner: the proxy's proxyOwner() entry is absent from this address: a call reverts
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "proxyOwner()(address)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] impl-no-implementation: the proxy's implementation() entry is absent from this address: a call reverts
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "implementation()(address)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] uninit: this address was never initialized
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "isInitialized()(bool)", "is": false}
    found: False
- [ok] no-owner: no owner is set at this address
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-validator: no validator contract is set at this address
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-erc677: no ERC-677 token is set at this address
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "erc677token()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-feemanager: no fee manager is set at this address
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "feeManagerContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-deployed: the recorded deployment block is zero: initialize never ran here
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "deployedAtBlock()(uint256)", "is": 0}
    found: 0
- [ok] no-eth: this address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x98233b9a48ee2caa87d1f7755e728e704ba0805c"], "is": 0}
    found: 0
- [ok] req-sig-reverts: requiredSignatures() reverts at this address because no validator contract is set
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "requiredSignatures()(uint256)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] exec-reverts: a call to executeSignatures carrying a 65-byte signature reverts at this address, where no validator contract is set
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] init-open: a simulated initialize from an unprivileged caller succeeds at this address: its initializer is still open
    {"call": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "initialize(address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address)(bool)", "args": ["0x6faA16BfC8A0014Fd04ec04Cc0C57390BBE63dd1", "0xAe2dc7508767a8ee157d97D81261CeB8A7FCf62a", 2000000000000000000001, 2000000000000000000000, 1000000000000000000, 2000000000000000, 1, 15000000000, 8, "0x000000000000000000000000000000000000dEaD"], "from": "0x0000000000000000000000000000000000000001", "is": true}
    found: True
- [ok] proxy-code: the proxy address holds 1,137 bytes of contract code
    {"code": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "is": "contract", "bytes": 1137}
    found: contract, 1,137 bytes
- [ok] proxy-delegatecall: the proxy's runtime code contains a DELEGATECALL and copies the returned data
    {"bytecode": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "has": "5af43d82016040523d6000833e"}
    found: present in 1,137 bytes
- [ok] proxy-impl: the proxy's implementation() returns this address
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "implementation()(address)", "is": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"}
    found: 0x98233b9a48ee2caa87d1f7755e728e704ba0805c
- [ok] proxy-slot: the proxy's implementation storage slot 2 holds this address
    {"storage": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "slot": "0x2", "is": "0x00000000000000000000000098233b9a48ee2caa87d1f7755e728e704ba0805c"}
    found: 0x00000000000000000000000098233b9a48ee2caa87d1f7755e728e704ba0805c
- [ok] proxy-init: the proxy has its own initialized state: true
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "isInitialized()(bool)", "is": true}
    found: True
- [ok] proxy-owner: the proxy's owner is 0x131c608ee32e18430edb439296d1d40819b509e9
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "owner()(address)", "is": "0x131c608EE32e18430eDb439296d1d40819b509E9"}
    found: 0x131c608ee32e18430edb439296d1d40819b509e9
- [ok] proxy-validator: the proxy's validator contract is 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "validatorContract()(address)", "is": "0x6faA16BfC8A0014Fd04ec04Cc0C57390BBE63dd1"}
    found: 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1
- [ok] proxy-required: the proxy requires 1 validator signature
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "requiredSignatures()(uint256)", "is": 1}
    found: 1
- [ok] proxy-deployed: the proxy's recorded deployment block is 7,354,429, so its initialize ran
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "deployedAtBlock()(uint256)", "is": 7354429}
    found: 7354429
