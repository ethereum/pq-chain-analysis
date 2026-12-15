# The author proposes: not-affected

This Eternal Token Auth Manager is implementation code that is not used on its own: at the block its governor is the zero address, and only the governor can add a signer, so no signer is trusted here. It holds no ETH. Its proxy 0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b runs it at the block and is its own row.

# The author's checks, as run

- [ok] code: the address holds contract code at the block
    {"code": "0x1cd10f5b654613d48410014e946946794e865ecc", "is": "contract"}
    found: contract, 9,537 bytes
- [ok] recovery: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "60015afa"}
    found: present in 9,537 bytes
- [ok] name: the contract names itself Eternal Token Auth Manager
    {"call": "0x1cd10f5b654613d48410014e946946794e865ecc", "fn": "name()(string)", "args": [], "is": "Eternal Token Auth Manager (ethereum)"}
    found: Eternal Token Auth Manager (ethereum)
- [ok] governor: no governor is set at the block
    {"call": "0x1cd10f5b654613d48410014e946946794e865ecc", "fn": "governor()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] addsigner-gated: addSigner refuses a caller that is not the governor
    {"call": "0x1cd10f5b654613d48410014e946946794e865ecc", "fn": "addSigner(address)(uint256)", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0x1111111111111111111111111111111111111111", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1cd10f5b654613d48410014e946946794e865ecc"], "is": "0"}
    found: 0
- [ok] proxy-now: the proxy's implementation slot at the block
    {"storage": "0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001cd10f5b654613d48410014e946946794e865ecc"}
    found: 0x0000000000000000000000001cd10f5b654613d48410014e946946794e865ecc
