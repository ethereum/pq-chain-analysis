# The author proposes: not-affected

This address is the implementation that the ERC-1967 proxy 0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a runs, and no committee of signers is recorded at this address: committee() answers the zero address, so no signature is checked here. Its initializer is disabled for good and it holds no ETH, and an upgrade sent straight to it is refused, so its code cannot be replaced here. The signing committee lives in the proxy's own storage, where committee() answers the proxy itself.

# The author's checks, as run

- [ok] impl-code: the address holds 9,337 bytes of contract code, the committee implementation
    {"code": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "is": "contract", "bytes": 9337}
    found: contract, 9,337 bytes
- [ok] not-proxy: the code answers the upgradeable-implementation question at its own address (it reverts when asked through a proxy), so this address is the implementation, not a proxy
    {"call": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] impl-slot-empty: the standard implementation slot of this address is empty: nothing is delegated from here
    {"storage": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-off: the set-up function cannot be called at this address: it reverts with the initialization error 0xf92ee8a9 (InvalidInitialization), so the implementation refuses every initialization
    {"call": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "fn": "initialize(address[],uint16[],uint16)", "args": [["0x0000000000000000000000000000000000000001"], [1], 1], "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] init-slot-max: the initialization counter of this address is at its maximum, the mark a constructor leaves when it disables initialization for good
    {"storage": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] no-committee: no committee is recorded at this address
    {"call": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "fn": "committee()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594"], "is": 0}
    found: 0
- [ok] proxy-runs-it: the proxy 0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a delegates to this address
    {"storage": "0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000003f02cc2b75b69f4719ca5aa66dc24ce08f1d594"}
    found: 0x00000000000000000000000003f02cc2b75b69f4719ca5aa66dc24ce08f1d594
- [ok] proxy-committee: the committee is recorded in the proxy's own storage, where the proxy answers for itself
    {"call": "0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a", "fn": "committee()(address)", "is": "0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a"}
    found: 0x8fe86a30cc33a21a8086e3b7ccb4453020c2415a
- [ok] upgrade-refused: an upgrade sent straight to this address is refused with the unauthorized-call error 0xe07c8dba (UUPSUnauthorizedCallContext), so its code cannot be replaced here
    {"call": "0x03f02cc2b75b69f4719ca5aa66dc24ce08f1d594", "fn": "upgradeToAndCall(address,bytes)", "args": ["0x0000000000000000000000000000000000000003", "0x"], "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0xe07c8dba"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe07c8dba'})
