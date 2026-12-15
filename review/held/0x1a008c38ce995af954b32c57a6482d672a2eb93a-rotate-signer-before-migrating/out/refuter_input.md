# The author proposes: not-affected

This address is FlashMillionaireRegistry implementation code that is not used on its own: at the block it has no admin, no approval key, no token and no ETH, and it was never called. Nothing here relies on any key, so no key holder exists whose migration could break it. The EIP-1967 proxy 0xa5725d976cd13af882bc4e7f415b70f9eab079c4 runs this code with its own admin and approval key, and has its own row.

# The author's checks, as run

- [ok] admin-zero: the admin is unset
    {"call": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "fn": "admin()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] approval-zero: the approval key is unset
    {"call": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "fn": "approvalAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-token: no token 0 exists at this address
    {"call": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "fn": "ownerOf(uint256)(address)", "args": [0], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] eth-zero: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1a008c38ce995af954b32c57a6482d672a2eb93a"], "is": "0"}
    found: 0
- [ok] compare: the recovered address is compared with the stored approval key
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "line": 207, "has": "recoverSigner(hash, signature) == approvalAddress,"}
    found: contracts/FlashMillionaireRegistry.sol lines 207-207: recoverSigner(hash, signature) == approvalAddress,
- [ok] setter: only the admin can replace the approval key
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "lines": [279, 281], "has": "approvalAddress = newApprovalAddress;"}
    found: contracts/FlashMillionaireRegistry.sol lines 279-281: function setApprovalAddress(address newApprovalAddress) external onlyAdmin { approvalAddress = newApprovalAddress; }
- [ok] proxy-impl: the proxy runs this code with its own state
    {"storage": "0xa5725d976cd13af882bc4e7f415b70f9eab079c4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001a008c38ce995af954b32c57a6482d672a2eb93a"}
    found: 0x0000000000000000000000001a008c38ce995af954b32c57a6482d672a2eb93a
- [ok] proxy-key: the proxy has its own approval key
    {"call": "0xa5725d976cd13af882bc4e7f415b70f9eab079c4", "fn": "approvalAddress()(address)", "is": "0x0f2459046323955ea7a72d9460271dee59ef5e54"}
    found: 0x0f2459046323955ea7a72d9460271dee59ef5e54
