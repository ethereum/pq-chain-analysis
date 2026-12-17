# The author proposes: not-affected

0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10 is implementation code, not a proxy itself (its EIP-1967 implementation slot is zero), and it was never initialized at its own address: the initializer flag in slot 0 is zero, an unprivileged call of init(address,address,address,string,address,address,address) still succeeds, and its platformSigner, token, entryPoint and userWalletBeacon getters all return the zero address while platformId is empty. It holds no ETH. Its code runs at the EIP-1967 proxy 0xf2f662a8adc47a2cf633212603ff755dac649d43, whose implementation slot names this address and whose own state is initialized (slot 0 is 1, platformId is TOKENIQ, platformSigner is 0x298694225Dcb938240Bd25e74FC7F200434a7173, token is 0xe4173f254FaEe346c8313d46D3409944F48dBef4 and entryPoint is 0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108). That proxy is the address in use and belongs in its own row. Not used on its own, so not affected here. The code has no verified source; this is judged from bytecode and state at block 26,438,999.

# The author's checks, as run

- [ok] code: this address holds 21,284 bytes of contract code
    {"code": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "is": "contract", "bytes": 21284}
    found: contract, 21,284 bytes
- [ok] impl-slot: the EIP-1967 implementation slot at this address is zero, so it is not a proxy
    {"storage": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] never-init: the initializer flag in slot 0 is zero: this address was never initialized
    {"storage": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-open: init(...) still succeeds from an unprivileged caller at the block
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "data": "0x5493d66f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000009", "is": "0x"}
    found: 0x
- [ok] signer-zero: no platform signer key is set at this address
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "platformSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] token-zero: no token is set at this address
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "token()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] entrypoint-zero: no entry point is set at this address
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "entryPoint()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] beacon-zero: no wallet beacon is set at this address
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "userWalletBeacon()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] platformid-empty: the platform id string is empty at this address
    {"call": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "platformId()(string)", "is": ""}
    found: 
- [ok] eth-zero: this address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10"], "is": 0}
    found: 0
- [ok] proxy-code: the proxy holds 2,196 bytes of contract code
    {"code": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "is": "contract", "bytes": 2196}
    found: contract, 2,196 bytes
- [ok] proxy-impl: the proxy's EIP-1967 implementation slot names this address
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000095cf7b20fe45b85d9e010823a63ba5e6c3e60b10"}
    found: 0x00000000000000000000000095cf7b20fe45b85d9e010823a63ba5e6c3e60b10
- [ok] proxy-delegatecall: the proxy's fallback copies calldata and delegatecalls to its implementation
    {"bytecode": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "has": "3660008037600080366000845af4"}
    found: present in 2,196 bytes
- [ok] proxy-admin: the proxy's admin slot holds 0xff64a8a1b41d64d01f79ce7be4d40f62c631b522
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x000000000000000000000000ff64a8a1b41d64d01f79ce7be4d40f62c631b522"}
    found: 0x000000000000000000000000ff64a8a1b41d64d01f79ce7be4d40f62c631b522
- [ok] proxy-init: the proxy's initializer flag in slot 0 is set: the proxy is initialized
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0x0", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-signer: the proxy's stored platform signer is 0x298694225Dcb938240Bd25e74FC7F200434a7173
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "platformSigner()(address)", "is": "0x298694225Dcb938240Bd25e74FC7F200434a7173"}
    found: 0x298694225dcb938240bd25e74fc7f200434a7173
- [ok] proxy-platformid: the proxy's platform id is TOKENIQ
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "platformId()(string)", "is": "TOKENIQ"}
    found: TOKENIQ
- [ok] proxy-token: the proxy's token is 0xe4173f254FaEe346c8313d46D3409944F48dBef4
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "token()(address)", "is": "0xe4173f254FaEe346c8313d46D3409944F48dBef4"}
    found: 0xe4173f254faee346c8313d46d3409944f48dbef4
- [ok] proxy-entrypoint: the proxy's entry point is 0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "entryPoint()(address)", "is": "0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108"}
    found: 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
- [ok] proxy-init-revert: init(...) reverts on the proxy: the proxy is already initialized
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "data": "0x5493d66f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000009", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
