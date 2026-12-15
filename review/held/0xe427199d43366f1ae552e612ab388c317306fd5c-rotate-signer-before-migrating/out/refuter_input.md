# The author proposes: not-affected

This address is Peggy implementation code that was never initialized: its validator checkpoint, power threshold, event nonce and owner are all zero at the block, so no stored validator key exists to rotate and no signed batch or valset update can pass the checkpoint check. Injective's Peggy proxy 0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3 (EIP-1967 implementation slot read at the block) runs a different implementation, 0x100dcb8b78c608d148cb207ac3875935dfe6abdc (9,769 bytes against 14,334 here), which has its own card. No proxy or copy running this code was found.

Questions:
- Does any proxy point its implementation at 0xe427199d43366f1ae552e612ab388c317306fd5c today (an EIP-1967 Upgraded event naming it), or was it only a past implementation of Injective's proxy 0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3? Only event logs show this; the current implementation of that proxy is 0x100dcb8b78c608d148cb207ac3875935dfe6abdc.

# The author's checks, as run

- [ok] checkpoint: no validator set checkpoint is stored at this address
    {"call": "0xe427199d43366f1ae552e612ab388c317306fd5c", "fn": "state_lastValsetCheckpoint()(bytes32)", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] threshold: no power threshold was set
    {"call": "0xe427199d43366f1ae552e612ab388c317306fd5c", "fn": "state_powerThreshold()(uint256)", "is": "0"}
    found: 0
- [ok] eventnonce: the event nonce that initialize and every bridge action increment is still zero
    {"call": "0xe427199d43366f1ae552e612ab388c317306fd5c", "fn": "state_lastEventNonce()(uint256)", "is": "0"}
    found: 0
- [ok] owner: no owner was set, so initialize never ran here
    {"call": "0xe427199d43366f1ae552e612ab388c317306fd5c", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-nonce: initialize increments the event nonce, so a zero nonce means it never ran
    {"source": "0xe427199d43366f1ae552e612ab388c317306fd5c", "file": "Peggy.sol", "line": 1227, "has": "state_lastEventNonce = state_lastEventNonce + 1;"}
    found: Peggy.sol lines 1227-1227: state_lastEventNonce = state_lastEventNonce + 1;
- [ok] checkpoint-require: updateValset requires the supplied validator set to hash to the stored checkpoint, which is zero here
    {"source": "0xe427199d43366f1ae552e612ab388c317306fd5c", "file": "Peggy.sol", "lines": [1380, 1381], "has": "state_lastValsetCheckpoint,"}
    found: Peggy.sol lines 1380-1381: makeCheckpoint(_currentValset, state_peggyId) == state_lastValsetCheckpoint,
- [ok] ecdsa: the code would compare recovered signers with the supplied validator addresses
    {"source": "0xe427199d43366f1ae552e612ab388c317306fd5c", "file": "Peggy.sol", "line": 1259, "has": "return _signer == ecrecover(messageDigest, _v, _r, _s);"}
    found: Peggy.sol lines 1259-1259: return _signer == ecrecover(messageDigest, _v, _r, _s);
- [ok] proxy-impl: Injective's Peggy proxy runs implementation 0x100dcb8b..., not this address
    {"storage": "0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000100dcb8b78c608d148cb207ac3875935dfe6abdc"}
    found: 0x000000000000000000000000100dcb8b78c608d148cb207ac3875935dfe6abdc
- [ok] other-impl: the proxy's implementation is different code (9,769 bytes)
    {"code": "0x100dcb8b78c608d148cb207ac3875935dfe6abdc", "is": "contract", "bytes": 9769}
    found: contract, 9,769 bytes
- [ok] this-code: this address holds 14,334 bytes of code
    {"code": "0xe427199d43366f1ae552e612ab388c317306fd5c", "is": "contract", "bytes": 14334}
    found: contract, 14,334 bytes
- [ok] eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe427199d43366f1ae552e612ab388c317306fd5c"], "is": "0"}
    found: 0
