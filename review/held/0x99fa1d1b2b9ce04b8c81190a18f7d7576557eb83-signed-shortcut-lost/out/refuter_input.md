# The author proposes: not-affected

This address is implementation code that only its proxy uses. The proxy at 0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5 keeps this address in its implementation slot and holds the token's state: name reads USDte there and the supply is 1,483,695 units of 6 decimals, while this address's own name is empty and its supply is 0. Its constructor disables initializers, so it can never be initialized or hold token state, and the study's 90-day read shows no transaction to it. A permit call at this address would act on this empty storage, so the signed shortcut the row describes is the proxy's: the reader should file the proxy's address, not this one.

# The author's checks, as run

- [ok] proxy-impl: the proxy's EIP-1967 implementation slot names this address: the token's logic runs from here only behind that proxy
    {"storage": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000099fa1d1b2b9ce04b8c81190a18f7d7576557eb83"}
    found: 0x00000000000000000000000099fa1d1b2b9ce04b8c81190a18f7d7576557eb83
- [ok] proxy-name: the token's state is at the proxy: its name reads USDte there
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "name()(string)", "is": "USDte"}
    found: USDte
- [ok] proxy-supply: the proxy's supply is 1,483,695: the token's state runs behind the proxy
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "totalSupply()(uint256)", "is": "1483695"}
    found: 1483695
- [ok] proxy-decimals: the token's decimals read 6 at the proxy: its supply of 1,483,695 is 1,483,695 units of 6 decimals
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "decimals()(uint8)", "is": "6"}
    found: 6
- [ok] impl-name: this address's own token storage is empty: it was never used as the token
    {"call": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-supply: this address's own supply is 0
    {"call": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] no-init: the implementation's constructor disables initializers, so this address can never be initialized or hold state
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 95, "has": "_disableInitializers();"}
    found: src/USDte.sol lines 95-95: _disableInitializers();
