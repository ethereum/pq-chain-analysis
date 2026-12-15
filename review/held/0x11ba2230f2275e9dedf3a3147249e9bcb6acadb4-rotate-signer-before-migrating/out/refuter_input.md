# The author proposes: not-affected

This address is the implementation behind the EIP-1967 proxy 0xc33f8610941be56fb0d84e25894c0d928cc97dde, which holds the state in use (owner 0x92545caf654109b354ff5bcc7b5a4343f77bf269, two indexers), and it is not used on its own. At this address no owner is set, nobody holds the admin or indexer role (the signed withdraw and transfer paths require a signature recovered to an indexer), and it holds no ETH. The proxy has a row of its own.

# The author's checks, as run

- [ok] impl-slot: the proxy 0xc33f8610 runs this address's code through its EIP-1967 implementation slot
    {"storage": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000011ba2230f2275e9dedf3a3147249e9bcb6acadb4"}
    found: 0x00000000000000000000000011ba2230f2275e9dedf3a3147249e9bcb6acadb4
- [ok] no-owner: no owner is set at this address
    {"call": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-admin: nobody holds the admin role at this address
    {"call": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] no-indexer: nobody holds the indexer role at this address
    {"call": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad"], "is": 0}
    found: 0
- [ok] indexer-role: the indexer role id
    {"call": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "INDEXER_ROLE()(bytes32)", "is": "0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad"}
    found: 0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad
- [ok] no-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4"], "is": 0}
    found: 0
- [ok] proxy-indexers: the proxy has two indexers
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad"], "is": 2}
    found: 2
- [ok] proxy-owner: the proxy has an owner set
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "owner()(address)", "is": "0x92545Caf654109b354ff5BcC7b5a4343f77BF269"}
    found: 0x92545caf654109b354ff5bcc7b5a4343f77bf269
- [ok] sel-withdraw: the code has the signed withdraw function
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "bulkWithdrawItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))"}
    found: 0xeaa2fcda present
- [ok] sel-transfer: the code has the signed transfer function
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "bulkTransferItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))"}
    found: 0xf28396cf present
