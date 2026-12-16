# The author proposes: not-affected

This address is the implementation code (name() says "MetaWealth Moderator") that proxy 0xa4278af4fc6bf6469eb480f675379f7ea1768cea runs through its EIP-1967 slot. It was never initialized here: its initializer version, domain separator, currency and treasury are empty, while the proxy's are set, and initialize still succeeds here while the proxy refuses it. The proxy is the copy in use and gets its own row.

# The author's checks, as run

- [ok] name: the code names itself MetaWealth Moderator
    {"call": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "fn": "name()(string)", "args": [], "is": "MetaWealth Moderator"}
    found: MetaWealth Moderator
- [ok] proxy-slot: the proxy's EIP-1967 implementation slot names this address
    {"storage": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000395206ae0ce607f9e4ce1e8e305ba1a364ed99ca"}
    found: 0x000000000000000000000000395206ae0ce607f9e4ce1e8e305ba1a364ed99ca
- [ok] init-here: the initializer version at this address is 0: never initialized
    {"storage": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-proxy: the same slot at the proxy is 1: the proxy was initialized
    {"storage": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] domain-here: no signing domain was ever set at this address
    {"call": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "fn": "DOMAIN_SEPARATOR()(bytes32)", "args": [], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] domain-proxy: the proxy has its signing domain set
    {"call": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "fn": "DOMAIN_SEPARATOR()(bytes32)", "args": [], "is": "0x89bc23cb03e440dcf9fb06f0cf8b85624f8372b1548a6d5a60055eaa69810774"}
    found: 0x89bc23cb03e440dcf9fb06f0cf8b85624f8372b1548a6d5a60055eaa69810774
- [ok] currency-here: no default currency is set at this address
    {"call": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "fn": "defaultCurrency()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] currency-proxy: the proxy has a default currency set
    {"call": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "fn": "defaultCurrency()(address)", "args": [], "is": "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"}
    found: 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
- [ok] treasury-here: no treasury is set at this address
    {"call": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "fn": "treasuryWallet()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] treasury-proxy: the proxy has a treasury set
    {"call": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "fn": "treasuryWallet()(address)", "args": [], "is": "0x4c72c051f8a9ca0f813c07b08f073fc219f26779"}
    found: 0x4c72c051f8a9ca0f813c07b08f073fc219f26779
- [ok] initialize-open-here: initialize still succeeds at this address: it was never set up here
    {"call": "0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca", "data": "0x96c9f17e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111", "from": "0x1111111111111111111111111111111111111111", "is": "0x"}
    found: 0x
- [ok] initialize-closed-proxy: the proxy refuses initialize: it is the instance in use
    {"call": "0xa4278af4fc6bf6469eb480f675379f7ea1768cea", "data": "0x96c9f17e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111", "from": "0x1111111111111111111111111111111111111111", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
- [ok] eth-here: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca"], "is": "0"}
    found: 0
