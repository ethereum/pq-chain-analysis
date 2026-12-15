# The author proposes: not-affected

This address is the locked implementation of ShortDurationYieldCoin, not a token in use: its constructor ran the initializer, so initialize reverts as already initialized, and owner() is the zero address. The signed withdraw/withdrawTo requires the recovered signer to equal owner() and rejects a zero recovery, so no signature can ever pass at this address. Its other signed function, permit, approves nothing here because no tokens exist. Nobody can set an owner: transferOwnership is onlyOwner, and upgradeTo/upgradeToAndCall are onlyProxy and revert on the implementation itself. It holds no ETH and has no token supply. It is a retired implementation: the USYC proxy 0x136471a3 upgraded to it at block 22976690 and at block 26438999 points to another implementation (EIP-1967 slot read).

# The author's checks, as run

- [ok] owner: the implementation has no owner
    {"call": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "fn": "owner()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init: nobody can initialize the implementation and set an owner
    {"call": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "fn": "initialize(string,string,uint8,address,address,address,address)", "args": ["a", "b", 6, "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] initslot: the Initializable flag is set
    {"storage": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "slot": "0x6", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] ctor: the constructor locks the implementation's initializer
    {"source": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "file": "src/core/coins/ShortDurationYieldCoin.sol", "line": 119, "has": "constructor(address _authority) ERC20() initializer {"}
    found: src/core/coins/ShortDurationYieldCoin.sol lines 119-119: constructor(address _authority) ERC20() initializer {
- [ok] sig: a withdrawal signature must recover to owner() and never to zero
    {"source": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "file": "src/core/coins/ShortDurationYieldCoin.sol", "line": 455, "has": "if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();"}
    found: src/core/coins/ShortDurationYieldCoin.sol lines 455-455: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
- [ok] xfer: only the owner can name a new owner
    {"source": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "file": "lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol", "line": 74, "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol lines 74-74: function transferOwnership(address newOwner) public virtual onlyOwner {
- [ok] onlyproxy: upgrades revert when called on the implementation itself
    {"source": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "file": "lib/openzeppelin-contracts/contracts/proxy/utils/UUPSUpgradeable.sol", "line": 33, "has": "require(address(this) != __self, \"Function must be called through delegatecall\");"}
    found: lib/openzeppelin-contracts/contracts/proxy/utils/UUPSUpgradeable.sol lines 33-33: require(address(this) != __self, "Function must be called through delegatecall");
- [ok] supply: no tokens exist at this address
    {"call": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "fn": "totalSupply()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af"], "is": "0"}
    found: 0
- [ok] usyc: the USYC proxy runs another implementation, not this one
    {"storage": "0x136471a34f6ef19fe571effc1ca711fdb8e49f2b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000bf0f2f3aad6b99893d80c550fbacec915545eb92"}
    found: 0x000000000000000000000000bf0f2f3aad6b99893d80c550fbacec915545eb92
- [ok] permit-src: the token code defines permit, a signed function
    {"source": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "file": "src/core/coins/ERC20.sol", "line": 124, "has": "function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s)"}
    found: src/core/coins/ERC20.sol lines 124-124: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s)
- [ok] permit-sel: permit is in the runtime code at this address
    {"selector": "0xe6b0c4f8766abf8f77ad00c27fb00cef81ccc9af", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
