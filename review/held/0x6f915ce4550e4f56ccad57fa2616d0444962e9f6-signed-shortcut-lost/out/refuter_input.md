# The author proposes: not-affected

This address is the implementation that the proxy 0xb532959edb7f83666e999485b7ffc905e9feb5b7 runs, and it is not used on its own. At the block it is not itself a proxy, holds no ETH, and has no token supply at this address; its setup entry point cannot be called here, so nothing can set this copy up today. The token in use is the proxy: it points at this address as its implementation, answers kekeDAO and kk, and has a total supply of 10,000 kk at 18 decimals. The code carries the permit and delegateBySig functions the row names; the signed-shortcut claim belongs to that proxy, which is the copy in use and needs its own row.

# The author's checks, as run

- [ok] proxy-slot: the proxy 0xb532959edb7f83666e999485b7ffc905e9feb5b7 points at this address as its implementation at the block
    {"storage": "0xb532959edb7f83666e999485b7ffc905e9feb5b7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006f915ce4550e4f56ccad57fa2616d0444962e9f6"}
    found: 0x0000000000000000000000006f915ce4550e4f56ccad57fa2616d0444962e9f6
- [ok] not-a-proxy: this address is not itself a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] locked: the setup version slot at this address is at its maximum value, so this copy cannot be set up here
    {"storage": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] setup-call: calling the setup entry point on this address at the block reverts, so nothing can set this copy up today
    {"call": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "data": "0x8129fc1c", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] impl-supply: no token supply exists at this address itself at the block
    {"call": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] impl-eth: this address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6f915ce4550e4f56ccad57fa2616d0444962e9f6"], "is": "0"}
    found: 0
- [ok] proxy-name: the proxy answers the token name kekeDAO: the token lives at the proxy, not at this address
    {"call": "0xb532959edb7f83666e999485b7ffc905e9feb5b7", "fn": "name()(string)", "is": "kekeDAO"}
    found: kekeDAO
- [ok] proxy-symbol: the proxy answers the token symbol kk
    {"call": "0xb532959edb7f83666e999485b7ffc905e9feb5b7", "fn": "symbol()(string)", "is": "kk"}
    found: kk
- [ok] proxy-decimals: the proxy token uses 18 decimals
    {"call": "0xb532959edb7f83666e999485b7ffc905e9feb5b7", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] proxy-supply: the proxy's total supply is 10,000 kk at 18 decimals: the supply lives at the proxy, not at this address
    {"call": "0xb532959edb7f83666e999485b7ffc905e9feb5b7", "fn": "totalSupply()(uint256)", "is": "10000000000000000000000"}
    found: 10000000000000000000000
- [ok] permit-sel: the code has the permit function the row names
    {"selector": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] bysig-sel: the code has the delegateBySig function the row names
    {"selector": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xc3cda520 present
- [ok] code: this address holds contract code
    {"code": "0x6f915ce4550e4f56ccad57fa2616d0444962e9f6", "is": "contract", "bytes": 14523}
    found: contract, 14,523 bytes
