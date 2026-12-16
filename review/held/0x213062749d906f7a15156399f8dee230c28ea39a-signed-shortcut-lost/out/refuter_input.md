# The author proposes: not-affected

This address is the implementation of the live stkLYRA proxy 0xcb9f85730f57732fc899fb158164b9ed60c77d49, not a used contract on its own: that proxy's implementation slot points at this address, and the proxy answers stkLYRA by running this code, with the stake (total supply about 256.4 million tokens) in the proxy's storage. This address itself is not a proxy, its one-time initialize has never run on it, its own total supply is 0 and it holds no ETH, so no user's stake or action lives here. The claimed signed-shortcut loss belongs to the address that runs this code together with users' state, the proxy, and the reader should give that proxy a row of its own. The study's row stands for five addresses running this code; its own use read for this address shows no transactions calling it in the 90 days before the block.

Questions:
- The study's row stands for five addresses running this code, and its scan names no user for any of them but the one proxy this address implements. Which of the other four copies are in use (a live proxy of their own, or an address callers reach), so the reader can give each its own row?

# The author's checks, as run

- [ok] impl-slot: the live proxy's implementation slot points at this address: this address is that contract's implementation
    {"storage": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000213062749d906f7a15156399f8dee230c28ea39a"}
    found: 0x000000000000000000000000213062749d906f7a15156399f8dee230c28ea39a
- [ok] not-a-proxy: this address is not itself a proxy: its implementation slot is empty
    {"storage": "0x213062749d906f7a15156399f8dee230c28ea39a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: no stake token exists at this address itself: its own total supply is 0
    {"call": "0x213062749d906f7a15156399f8dee230c28ea39a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] proxy-supply: the stake lives at the proxy, not here: about 256.4 million stkLYRA (18 decimals) minted through the proxy
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "totalSupply()(uint256)", "is": 256402873046351527453548266}
    found: 256402873046351527453548266
- [ok] impl-uninitialized: the one-time initialize has never run on this address itself (initialize is the only writer of this value), so it serves no user on its own
    {"call": "0x213062749d906f7a15156399f8dee230c28ea39a", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-no-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x213062749d906f7a15156399f8dee230c28ea39a"], "is": 0}
    found: 0
- [ok] proxy-symbol: the proxy answers stkLYRA through this code: it runs this implementation against its own storage, and is the copy in use
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "symbol()(string)", "is": "stkLYRA"}
    found: stkLYRA
- [ok] init-by-proxy: initialize, the state setup this code waits for, is written to be called on the proxy, not on the implementation
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "VirtualAAVEStakedToken.sol", "lines": [99, 101], "has": "Called by the proxy contract"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 99-101: * @dev Called by the proxy contract **/ function initialize(string calldata name, string calldata symbol, uint8 decimals
- [ok] signed-path: the signed shortcut this row was about (permit) is real in this code, so the fault shape belongs on the proxy's row, not on this address
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "VirtualAAVEStakedToken.sol", "line": 349, "has": "require(owner == ecrecover(digest, v, r, s)"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 349-349: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
- [ok] lyra-author: the verified source names Lyra as the team behind this safety module
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "LyraSafetyModule.sol", "lines": [11, 13], "has": "@author Lyra"}
    found: contracts/stakedToken/LyraSafetyModule.sol lines 11-13: * @title LyraSafetyModule * @notice Contract to stake Lyra token, tokenize the position and get rewards, inheriting from
