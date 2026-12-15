# The author proposes: not-affected

This address is a Safe 1.3.0 (erc4337Compatible build) singleton, the code Safe proxies run, and is not in use on its own. Its constructor sets the threshold to 1 with no owners, so setup reverts with GS200 and no owner was ever added: the owner count is 0 and the Safe nonce is 0. A signature counts only when the recovered address is a stored owner, and no owner is stored here, so no key at this address can be rotated or lose anything when it moves to real code. It holds no ETH. Proxies that run this code keep their own owners; the dossier and the study's run table list none, and finding them needs logs.

# The author's checks, as run

- [ok] ctor: the constructor sets the threshold to 1 without owners, which locks the singleton
    {"source": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "file": "contracts/GnosisSafe.sol", "lines": [59, 64], "has": "threshold = 1;"}
    found: contracts/GnosisSafe.sol lines 59-64: constructor() { // By setting the threshold it is not possible to call setup anymore, // so we create a Safe with 0 owne
- [ok] threshold: the threshold at this address is 1
    {"call": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "fn": "getThreshold()(uint256)", "is": 1}
    found: 1
- [ok] ownercount: ownerCount is 0: no owner is stored at this address
    {"storage": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] setup-guard: setup runs only while the threshold is 0
    {"source": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "file": "contracts/base/OwnerManager.sol", "line": 25, "has": "require(threshold == 0, \"GS200\");"}
    found: contracts/base/OwnerManager.sol lines 25-25: require(threshold == 0, "GS200");
- [ok] setup-reverts: nobody can set owners at this address
    {"call": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "fn": "setup(address[],uint256,address,bytes,address,address,uint256,address)()", "args": [["0x000000000000000000000000000000000000dEaD"], 1, "0x0000000000000000000000000000000000000000", "0x", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", 0, "0x0000000000000000000000000000000000000000"], "reverts_with": "GS200"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: GS200', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000)
- [ok] safe-nonce: no Safe transaction was ever executed at this address
    {"call": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] owner-check: a recovered signer counts only if it is a stored owner
    {"source": "0x218e0c6d33039e1f6684524895921ebdc08d9b15", "file": "contracts/GnosisSafe.sol", "line": 301, "has": "owners[currentOwner] != address(0)"}
    found: contracts/GnosisSafe.sol lines 301-301: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, "GS026");
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x218e0c6d33039e1f6684524895921ebdc08d9b15"], "is": 0}
    found: 0
