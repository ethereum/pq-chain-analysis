# The author proposes: not-affected

0x6ffa613ed41585b1c1e517a78d140cfbd68be639 is implementation code, not used on its own: it is what the ERC-1967 proxy 0xcbe26dbc91b05c160050167107154780f36ceaab runs. The proxy's implementation slot reads this address and its code holds the EIP-1967 implementation slot constant; through this code the proxy answers the token's name "Reward ETH Harbour", symbol "rETH-h" and total supply of 923.756070105114596218 rETH-h (18 decimals). This address is not itself a proxy, its own total supply is 0, it holds no ETH, and its transaction count is 1, its deployment. The permit and direct approve the row is about are in this code, but the token's supply lives in the proxy's storage, so the row belongs to the proxy 0xcbe26dbc91b05c160050167107154780f36ceaab, which the reader files as its own row.

# The author's checks, as run

- [ok] code-here: this address holds the 16,166-byte RewardEthToken implementation code
    {"code": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "is": "contract", "bytes": 16166}
    found: contract, 16,166 bytes
- [ok] proxy-slot: the proxy's implementation slot reads this address: the proxy runs this code
    {"storage": "0xcbe26dbc91b05c160050167107154780f36ceaab", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006ffa613ed41585b1c1e517a78d140cfbd68be639"}
    found: 0x0000000000000000000000006ffa613ed41585b1c1e517a78d140cfbd68be639
- [ok] proxy-erc1967: the proxy's code holds the EIP-1967 implementation slot constant: it is an ERC-1967 proxy
    {"bytecode": "0xcbe26dbc91b05c160050167107154780f36ceaab", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 2,141 bytes
- [ok] proxy-name: the proxy answers the token name Reward ETH Harbour through this code
    {"call": "0xcbe26dbc91b05c160050167107154780f36ceaab", "fn": "name()(string)", "is": "Reward ETH Harbour"}
    found: Reward ETH Harbour
- [ok] proxy-symbol: the proxy answers the token symbol rETH-h through this code
    {"call": "0xcbe26dbc91b05c160050167107154780f36ceaab", "fn": "symbol()(string)", "is": "rETH-h"}
    found: rETH-h
- [ok] proxy-supply: the proxy holds the token supply: 923.756070105114596218 rETH-h at 18 decimals
    {"call": "0xcbe26dbc91b05c160050167107154780f36ceaab", "fn": "totalSupply()(uint256)", "is": "923756070105114596218"}
    found: 923756070105114596218
- [ok] not-a-proxy: this address is not itself a proxy
    {"storage": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: no token supply exists at this address itself
    {"call": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6ffa613ed41585b1c1e517a78d140cfbd68be639"], "is": 0}
    found: 0
- [ok] impl-nonce: its transaction count is 1, its deployment: it never created a contract
    {"nonce": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "is": 1}
    found: 1
- [ok] permit-recover: permit checks the holder's ECDSA signature in this code
    {"source": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "file": "contracts/tokens/ERC20PermitUpgradeable.sol", "line": 67, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: contracts/tokens/ERC20PermitUpgradeable.sol lines 67-67: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] permit-match: permit reverts unless the recovered address equals the owner named in the call
    {"source": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "file": "contracts/tokens/ERC20PermitUpgradeable.sol", "line": 68, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/tokens/ERC20PermitUpgradeable.sol lines 68-68: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve: approve sets the caller's allowance by a direct call, beside permit
    {"source": "0x6ffa613ed41585b1c1e517a78d140cfbd68be639", "file": "contracts/tokens/ERC20Upgradeable.sol", "lines": [124, 127], "has": "function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(msg.sender, spender, amount); return true; }"}
    found: contracts/tokens/ERC20Upgradeable.sol lines 124-127: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(msg.sender, spender,
