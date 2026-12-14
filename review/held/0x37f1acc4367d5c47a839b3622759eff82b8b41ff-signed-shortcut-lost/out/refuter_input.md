# The author proposes: not-affected

This address is a retired RisingPegStrategy implementation, not a contract in use. Its constructor disables initializers, it has no owner, no router and no shares, and only the router can mint shares, so its permit can never move anything here. Its beacon 0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc now points at 0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50; the strategy proxies 0x46447cb2c4050f5a298bf981282186cf530435bf and 0xef20685fbacf651b82d17972e6b8f6ecf3a5f283 that use that beacon hold the shares and run the permit with their own state, and need rows of their own.

# The author's checks, as run

- [ok] ctor: the constructor disables initialization of the implementation itself
    {"source": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "file": "src/StablePairStrategy.sol", "line": 88, "has": "_disableInitializers();"}
    found: src/StablePairStrategy.sol lines 88-88: _disableInitializers();
- [ok] init-slot: the initializable slot holds the disabled marker
    {"storage": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "slot": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132", "is": "0x000000000000000000000000000000000000000000000001fffffffffffffffe"}
    found: 0x000000000000000000000000000000000000000000000001fffffffffffffffe
- [ok] owner: the implementation has no owner
    {"call": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] router: the implementation has no router
    {"call": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "fn": "router()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply: the implementation has no shares
    {"call": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] mint-router: initialDeposit, which mints the first shares, is callable only by the router
    {"source": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "file": "src/StablePairStrategy.sol", "lines": [141, 167], "has": "onlyRouter"}
    found: src/StablePairStrategy.sol lines 141-167: function initialDeposit(address recipient, uint256 amount0In, uint256 amount1In) public onlyRouter returns (uint256 shar
- [ok] mint-deposit: deposit, the other function that mints shares, is callable only by the router
    {"source": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "file": "src/StablePairStrategy.sol", "line": 177, "has": "function deposit(uint256 amount0In, uint256 amount1In) public onlyRouter returns (uint256 shares) {"}
    found: src/StablePairStrategy.sol lines 177-177: function deposit(uint256 amount0In, uint256 amount1In) public onlyRouter returns (uint256 shares) {
- [ok] set-router: only the owner can set the router
    {"source": "0x37f1acc4367d5c47a839b3622759eff82b8b41ff", "file": "src/access/OwnableWithRouter.sol", "line": 28, "has": "function setRouter(address newRouter) external onlyOwner {"}
    found: src/access/OwnableWithRouter.sol lines 28-28: function setRouter(address newRouter) external onlyOwner {
- [ok] beacon-set: the beacon was pointed at this address when the strategies were deployed
    {"logs": "0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "from": 25993482, "to": 25993482, "has": "37f1acc4367d5c47a839b3622759eff82b8b41ff"}
    found: 1 logs in blocks 25,993,482 to 25,993,482, the last in block 25,993,482
- [ok] beacon-now: at the block the beacon points at another implementation
    {"call": "0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc", "fn": "implementation()(address)", "is": "0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50"}
    found: 0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50
- [ok] proxy1-beacon: the first strategy proxy uses that beacon
    {"storage": "0x46447cb2c4050f5a298bf981282186cf530435bf", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": "0x000000000000000000000000f5dd062ee13d76acbb5fdc1a43679d4e10834cdc"}
    found: 0x000000000000000000000000f5dd062ee13d76acbb5fdc1a43679d4e10834cdc
- [ok] proxy2-beacon: the second strategy proxy uses that beacon
    {"storage": "0xef20685fbacf651b82d17972e6b8f6ecf3a5f283", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": "0x000000000000000000000000f5dd062ee13d76acbb5fdc1a43679d4e10834cdc"}
    found: 0x000000000000000000000000f5dd062ee13d76acbb5fdc1a43679d4e10834cdc
- [ok] proxy1-supply: the first proxy has 577438216437760020733 share units outstanding
    {"call": "0x46447cb2c4050f5a298bf981282186cf530435bf", "fn": "totalSupply()(uint256)", "is": "577438216437760020733"}
    found: 577438216437760020733
- [ok] proxy2-supply: the second proxy has 7569612367839549803619012 share units outstanding
    {"call": "0xef20685fbacf651b82d17972e6b8f6ecf3a5f283", "fn": "totalSupply()(uint256)", "is": "7569612367839549803619012"}
    found: 7569612367839549803619012
