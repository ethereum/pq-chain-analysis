# The author proposes: not-affected

This address is not a proxy itself: it is the implementation that the proxy 0xd9c225efcc4162173a7369a14fd559de4e4aadae (The Shards) runs, and the proxy's EIP-1967 slot names it. The implementation was never set up on its own and cannot be: its initializer was disabled at deployment (its first storage slot holds 0xff00, the initializer flag at 255, and initialize reverts 'Initializable: contract is already initialized'), owner() is zero, name and symbol are empty, totalSupply is zero, no box contract is set and it holds no ETH. The signed path is closed for good at this address: permit reverts NOT_MINTED because no token exists to have an owner, setOwner answers only to the owner, which is unset (a call from another account reverts UNAUTHORIZED), and upgradeTo refuses a direct call. The code recovers signatures with a staticcall to address 1 that forwards all remaining gas. The code is in use through the proxy, which has its own owner 0x39e0c6E610A8D7F408dD688011591583cbc1c3ce and 3,684 tokens; that proxy needs its own row.

# The author's checks, as run

- [ok] impl-code: this address holds 11,303 bytes of code
    {"code": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "is": "contract", "bytes": 11303}
    found: contract, 11,303 bytes
- [ok] impl-implslot: this address is not a proxy itself: its EIP-1967 implementation slot is empty
    {"storage": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-slot0: its first storage slot holds 0xff00: the initializer flag is 255 (disabled at deployment) and the pause flag is clear
    {"storage": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "slot": "0x0", "is": "0xff00"}
    found: 0x000000000000000000000000000000000000000000000000000000000000ff00
- [ok] impl-selector: the code has a permit function that takes a spender, a token id and a signature
    {"selector": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "permit(address,uint256,(uint8,bytes32,bytes32,uint256))"}
    found: 0x7ef67f99 present
- [ok] impl-ecrecover: the code recovers a signature with a staticcall to address 1 that forwards all remaining gas
    {"bytecode": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 11,303 bytes
- [ok] impl-owner: the owner is unset at this address: it was never set up
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-name: the name is empty at this address
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-symbol: the symbol is empty at this address
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "symbol()(string)", "is": ""}
    found: 
- [ok] impl-supply: no token was ever minted at this address
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-box: no box contract is set at this address, so the mint path has nothing to burn
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "getBoxAddr()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x87aced3c18ae7e0d5b00913d3384ec80c816cf89"], "is": 0}
    found: 0
- [ok] impl-init: the initializer was disabled at deployment: this address can never be set up
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "initialize(address,address,string,string,string)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "x", "y", "z"], "reverts_with": "already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] impl-setowner: setOwner needs the caller to be the owner, which is unset: another account cannot set an owner
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "setOwner(address)", "args": ["0x0000000000000000000000000000000000000002"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "UNAUTHORIZED"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: UNAUTHORIZED', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000)
- [ok] impl-upgrade: a direct call to upgradeTo reverts: this implementation's code can only be upgraded through a proxy
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "upgradeTo(address)", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "delegatecall"}
    found: reverted (eth_call: {'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000)
- [ok] impl-permit: the signed path reverts at this address because no token exists to have an owner
    {"call": "0x87aced3c18ae7e0d5b00913d3384ec80c816cf89", "fn": "permit(address,uint256,(uint8,bytes32,bytes32,uint256))", "args": ["0x0000000000000000000000000000000000000001", 1, [27, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001", 0]], "reverts_with": "NOT_MINTED"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: NOT_MINTED', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000)
- [ok] proxy-impl: the proxy runs this address's code
    {"storage": "0xd9c225efcc4162173a7369a14fd559de4e4aadae", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000087aced3c18ae7e0d5b00913d3384ec80c816cf89"}
    found: 0x00000000000000000000000087aced3c18ae7e0d5b00913d3384ec80c816cf89
- [ok] proxy-name: the proxy is The Shards
    {"call": "0xd9c225efcc4162173a7369a14fd559de4e4aadae", "fn": "name()(string)", "is": "The Shards"}
    found: The Shards
- [ok] proxy-owner: the proxy is set up with its own owner
    {"call": "0xd9c225efcc4162173a7369a14fd559de4e4aadae", "fn": "owner()(address)", "is": "0x39e0c6E610A8D7F408dD688011591583cbc1c3ce"}
    found: 0x39e0c6e610a8d7f408dd688011591583cbc1c3ce
- [ok] proxy-supply: the proxy holds the 3,684 tokens: the code is in use there
    {"call": "0xd9c225efcc4162173a7369a14fd559de4e4aadae", "fn": "totalSupply()(uint256)", "is": 3684}
    found: 3684
