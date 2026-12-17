# The author proposes: not-affected

This address is the implementation that the live proxy runs, not a token in use at this address itself. Its constructor permanently disables initializers, and roles are granted only inside initialize, so this copy can never be initialized: at the block its name is empty and its supply is zero, and with no admin or minter role ever settable nothing can be minted, transferred or upgraded on this copy. The permit shortcut the row claims is a property of the token code, and the copy in use is the proxy 0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e, which points at this address as its implementation and is the initialized, live copy (named Plutus CYPH, supply 1,222,480.77 plsCYPH at 18 decimals). That live copy is where the row's claim belongs, as its own row.

# The author's checks, as run

- [ok] proxy-slot: the proxy 0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e points at this address as its implementation (EIP-1967 slot) at the block
    {"storage": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000007106003caba9a49d8098b67b49d8b95c3ff66126"}
    found: 0x0000000000000000000000007106003caba9a49d8098b67b49d8b95c3ff66126
- [ok] initializers-disabled: the copy at this address runs a constructor that permanently disables its initializers, so it can never be initialized
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "src/PlsCYPHToken.sol", "line": 24, "has": "_disableInitializers();"}
    found: src/PlsCYPHToken.sol lines 24-24: _disableInitializers();
- [ok] roles-only-in-initialize: the only place a role is granted is initialize, which the disabled initializers stop from ever running on this copy; mint and burn are minter-only and upgrades need the admin role, so no token act can ever succeed on this copy
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "src/PlsCYPHToken.sol", "lines": [27, 33], "has": "_grantRole(DEFAULT_ADMIN_ROLE, initialOwner);"}
    found: src/PlsCYPHToken.sol lines 27-33: function initialize(address initialOwner) public initializer { __ERC20_init("Plutus CYPH", "plsCYPH"); __ERC20Permit_ini
- [ok] impl-name-empty: this copy's token name is empty at the block: it was never initialized
    {"call": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-supply-zero: no supply was ever minted on this copy
    {"call": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] proxy-name: the proxy is the initialized, live token at the block
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "name()(string)", "is": "Plutus CYPH"}
    found: Plutus CYPH
- [ok] proxy-supply: the live copy's supply is 1,222,480.77 plsCYPH at its 18 decimals: holders' balances sit behind the proxy, not at this address
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "totalSupply()(uint256)", "is": "1222480768573919485846495"}
    found: 1222480768573919485846495
