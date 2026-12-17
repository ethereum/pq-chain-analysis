# The author proposes: not-affected

Not used on its own; its proxy ran it. This address is a VaultHandlerV8Upgradable implementation that was never initialized: its owner is the zero address, initialized() is false, its initializer slot is zero and it holds no ETH, so no signer is listed and nothing here trusts a key. Proxy 0x23859b51117dbfbcdef5b757028b18d7759a4460 pointed its EIP-1967 implementation slot here at block 22,000,000 and points to 0x10980d8f4542ebee4ef972fd909eee3d472294e9 at block 26,438,999; that proxy already has its own card (vaulthandlerv8upgradable-23859b51-rotate-signer-before-migrating).

# The author's checks, as run

- [ok] code: the address holds contract code at the block
    {"code": "0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f", "is": "contract"}
    found: contract, 24,072 bytes
- [ok] owner-zero: the implementation has no owner, so it was never initialized
    {"call": "0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] not-initialized: the contract's own initialized flag is false at its address
    {"call": "0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f", "fn": "initialized()(bool)", "is": false}
    found: False
- [ok] init-slot: the initializer flag (slot 3, after ReentrancyGuard's slot 0) is zero here
    {"storage": "0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] zero-unlisted: the zero owner was never listed as a signer
    {"call": "0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f", "fn": "witnesses(address)(bool)", "args": ["0x0000000000000000000000000000000000000000"], "is": false}
    found: False
- [ok] no-eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7fda6e8c2147fb8ffe7993b2021025f6d2eabc4f"], "is": 0}
    found: 0
- [ok] proxy-then: the proxy ran this implementation at block 22,000,000
    {"storage": "0x23859b51117dbfbcdef5b757028b18d7759a4460", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 22000000, "is": "0x0000000000000000000000007fda6e8c2147fb8ffe7993b2021025f6d2eabc4f"}
    found: 0x0000000000000000000000007fda6e8c2147fb8ffe7993b2021025f6d2eabc4f
- [ok] proxy-now: the proxy runs another implementation at the block
    {"storage": "0x23859b51117dbfbcdef5b757028b18d7759a4460", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000010980d8f4542ebee4ef972fd909eee3d472294e9"}
    found: 0x00000000000000000000000010980d8f4542ebee4ef972fd909eee3d472294e9
