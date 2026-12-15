# The author proposes: not-affected

This address is a Safe 1.3.0 master copy that was never set up: its constructor set the threshold to 1, so setup always reverts, and it has no owners and no modules at the block. Every signature branch of checkNSignatures, the two ECDSA ones included, requires the signer to be a stored owner, so no recovered address can count here and nothing can add an owner (owner changes need a Safe transaction or a module). Its nonce is 0 and it holds nothing. Safes that run this code through proxies keep their own owners and are their own rows.

# The author's checks, as run

- [ok] ctor: the constructor sets threshold 1 so that setup can never be called on the master copy
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "lines": [59, 64], "has": "threshold = 1;"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 59-64: constructor() { // By setting the threshold it is not possible to call setup anymore, // so we create a Safe with 0 owne
- [ok] gs200: setupOwners reverts once a threshold is set
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/base/OwnerManager.sol", "line": 25, "has": "require(threshold == 0, \"GS200\");"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/base/OwnerManager.sol lines 25-25: require(threshold == 0, "GS200");
- [ok] gs026: every signature branch, ECDSA included, requires the signer to be a stored owner
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "line": 301, "has": "owners[currentOwner] != address(0)"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 301-301: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, "GS026");
- [ok] auth: adding an owner needs a call from the Safe itself
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/base/OwnerManager.sol", "line": 51, "has": "function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/base/OwnerManager.sol lines 51-51: function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized {
- [ok] modreq: module execution needs an enabled module
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/base/ModuleManager.sol", "line": 68, "has": "modules[msg.sender] != address(0), \"GS104\");"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/base/ModuleManager.sol lines 68-68: require(msg.sender != SENTINEL_MODULES && modules[msg.sender] != address(0), "GS104");
- [ok] thr: threshold is 1, as the constructor set it, so setup reverts
    {"storage": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "slot": "0x4", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] cnt: ownerCount is 0
    {"storage": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sent: owners[0x1], the head of the owner list, is unset: the list is empty
    {"storage": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "slot": "0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] mods: modules[0x1], the head of the module list, is unset: no module is enabled
    {"storage": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "slot": "0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nonce: no Safe transaction ever ran at this address
    {"call": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "fn": "nonce()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] setupsel: the deployed code has the setup function the source describes
    {"selector": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "fn": "setup(address[],uint256,address,bytes,address,address,uint256,address)"}
    found: 0xb63e800d present
- [ok] ver: the code is Safe 1.3.0
    {"call": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "fn": "VERSION()(string)", "args": [], "is": "1.3.0"}
    found: 1.3.0
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5"], "is": "0"}
    found: 0
