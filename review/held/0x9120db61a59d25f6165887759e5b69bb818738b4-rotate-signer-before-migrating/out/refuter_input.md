# The author proposes: not-affected

Not affected at this address: 0x9120db61a59d25f6165887759e5b69bb818738b4 is the implementation contract behind a UUPS proxy, never initialized and not an instance in use. It is not a proxy itself: its EIP-1967 implementation slot is zero and its upgrade entry point reverts UUPSUnauthorizedCallContext here. Its initializer is disabled: the OpenZeppelin 5 Initializable storage slot holds type(uint64).max and initialize reverts InvalidInitialization. At the block adminCount, adminNonce, minApprovals and relationship all read zero, its EIP-712 name and version are empty, and it holds 0 ETH, so no admin key or signer is configured here. The code is used through the proxy 0xf4b306fa2a554111be655c9368626da92ba776d9, whose EIP-1967 implementation slot points to this address and whose state is initialized as RelationshipStorageV2Upgradable with 6 admins, minApprovals 3 and relationship 0xf4b11279fed4f6236db5e1146d299352cf659a5a; that proxy is the copy in use and needs its own row. The code is unverified, so this rests on bytecode and on-chain reads at block 26,438,999.

# The author's checks, as run

- [ok] code-here: the address holds the 8,657-byte implementation code
    {"code": "0x9120db61a59d25f6165887759e5b69bb818738b4", "is": "contract", "bytes": 8657}
    found: contract, 8,657 bytes
- [ok] impl-slot: the EIP-1967 implementation slot at this address is zero, so this address is not a proxy
    {"storage": "0x9120db61a59d25f6165887759e5b69bb818738b4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] upgrade-reverts: the UUPS upgrade entry point reverts UUPSUnauthorizedCallContext on this address
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "upgradeToAndCall(address,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x"], "reverts_with": "0xe07c8dba"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe07c8dba'})
- [ok] upgrade-sig-reverts: the signed upgrade entry point also reverts UUPSUnauthorizedCallContext on this address
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "upgradeToWithSig(address,bytes[])", "args": ["0x0000000000000000000000000000000000000001", []], "reverts_with": "0xe07c8dba"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xe07c8dba', 'code': 3})
- [ok] init-slot: the Initializable storage slot holds type(uint64).max, the disabled-initializers marker
    {"storage": "0x9120db61a59d25f6165887759e5b69bb818738b4", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] init-slot-const: the runtime code carries the OpenZeppelin 5 Initializable storage slot constant
    {"bytecode": "0x9120db61a59d25f6165887759e5b69bb818738b4", "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: present in 8,657 bytes
- [ok] init-reverts: initialize reverts InvalidInitialization, so this address cannot be set up
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "initialize(address,address[],uint256)", "args": ["0x0000000000000000000000000000000000000001", ["0x0000000000000000000000000000000000000002"], 1], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] version: the code answers with the OpenZeppelin 5 UUPS interface version
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "UPGRADE_INTERFACE_VERSION()(string)", "is": "5.0.0"}
    found: 5.0.0
- [ok] admin-count: no admin is stored at this address at the block
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "adminCount()(uint256)", "is": 0}
    found: 0
- [ok] admin-nonce: the admin nonce is zero at this address
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "adminNonce()(uint256)", "is": 0}
    found: 0
- [ok] min-approvals: the approval threshold is zero at this address
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "minApprovals()(uint256)", "is": 0}
    found: 0
- [ok] relationship: the relationship address is unset at this address
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "relationship()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eip712-impl: the implementation's EIP-712 name and version are empty, as on an uninitialized contract
    {"call": "0x9120db61a59d25f6165887759e5b69bb818738b4", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32)", "is": ["0x0f", "", "", 1, "0x9120db61a59d25f6165887759e5b69bb818738b4", "0x0000000000000000000000000000000000000000000000000000000000000000"]}
    found: 0x0f, , , 1, 0x9120db61a59d25f6165887759e5b69bb818738b4, 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth-bal: the address holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9120db61a59d25f6165887759e5b69bb818738b4"], "is": 0}
    found: 0
- [ok] proxy-code: the proxy 0xf4b306fa2a554111be655c9368626da92ba776d9 holds its 225-byte proxy code
    {"code": "0xf4b306fa2a554111be655c9368626da92ba776d9", "is": "contract", "bytes": 225}
    found: contract, 225 bytes
- [ok] proxy-impl-slot: the proxy's EIP-1967 implementation slot points to this address
    {"storage": "0xf4b306fa2a554111be655c9368626da92ba776d9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009120db61a59d25f6165887759e5b69bb818738b4"}
    found: 0x0000000000000000000000009120db61a59d25f6165887759e5b69bb818738b4
- [ok] proxy-admin-count: the proxy has six admins
    {"call": "0xf4b306fa2a554111be655c9368626da92ba776d9", "fn": "adminCount()(uint256)", "is": 6}
    found: 6
- [ok] proxy-min-approvals: the proxy requires three approvals
    {"call": "0xf4b306fa2a554111be655c9368626da92ba776d9", "fn": "minApprovals()(uint256)", "is": 3}
    found: 3
- [ok] proxy-relationship: the proxy's relationship address is set
    {"call": "0xf4b306fa2a554111be655c9368626da92ba776d9", "fn": "relationship()(address)", "is": "0xf4b11279fed4f6236db5e1146d299352cf659a5a"}
    found: 0xf4b11279fed4f6236db5e1146d299352cf659a5a
- [ok] proxy-eip712: the proxy is initialized with the RelationshipStorageV2Upgradable domain
    {"call": "0xf4b306fa2a554111be655c9368626da92ba776d9", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32)", "is": ["0x0f", "RelationshipStorageV2Upgradable", "1", 1, "0xf4b306fa2a554111be655c9368626da92ba776d9", "0x0000000000000000000000000000000000000000000000000000000000000000"]}
    found: 0x0f, RelationshipStorageV2Upgradable, 1, 1, 0xf4b306fa2a554111be655c9368626da92ba776d9, 0x0000000000000000000000000000000000000000000000000000000000000000
