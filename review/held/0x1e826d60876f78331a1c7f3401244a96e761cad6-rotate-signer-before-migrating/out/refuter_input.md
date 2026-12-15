# The author proposes: not-affected

This address is upgradeable implementation code that is not in use on its own. Its initializers are locked (version 255), so initialize reverts and it was never set up here: its owner and administrator are the zero address and it holds no ETH. The proxy 0xa3d8b9674f316964970ba2f7311bf47354250174 runs this code through its EIP-1967 slot with its own state, and is where any signer key is used.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] init-reverts: nobody can initialize this address any more
    {"call": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "fn": "initialize(address,address,address)()", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] owner-zero: this address has no owner
    {"call": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] admin-zero: this address has no administrator
    {"call": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "fn": "administrator()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth-zero: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1e826d60876f78331a1c7f3401244a96e761cad6"], "is": 0}
    found: 0
- [ok] proxy-impl: the proxy 0xa3d8b967 runs this code as its EIP-1967 implementation
    {"storage": "0xa3d8b9674f316964970ba2f7311bf47354250174", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001e826d60876f78331a1c7f3401244a96e761cad6"}
    found: 0x0000000000000000000000001e826d60876f78331a1c7f3401244a96e761cad6
