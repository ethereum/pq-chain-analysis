# The author proposes: not-affected

This address is uninitialized implementation code: its constructor locked initialize, and owner and signerAddress are both zero at the block. Both signed mints require a recovered address that is nonzero and equal to signerAddress, so no signature can pass, and with a zero owner nobody can call updateSignerAddress, launchFreeMint or transferOwnership to reopen it. It has no upgrade function and holds no ETH. Any proxy that runs this code keeps its own state and is its own row.

# The author's checks, as run

- [ok] ctor: the constructor marks this address as initialized, so initialize cannot run here
    {"source": "0x14e8f381303d0e849094b212d614240dbe7c73da", "file": "contracts/ShibaDogeArmy_V1_5.sol", "line": 115, "has": "constructor() initializer {}"}
    found: contracts/ShibaDogeArmy_V1_5.sol lines 115-115: constructor() initializer {}
- [ok] init-locked: initialize cannot be called at this address
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "initialize(string,string,string,address,address)", "args": ["a", "b", "c", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] slot0: the initialized flag is set (by the constructor)
    {"storage": "0x14e8f381303d0e849094b212d614240dbe7c73da", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] owner: the owner is the zero address
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] pending: no pending owner can accept ownership
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "pendingOwner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer: the signer key is unset
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "signerAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] cmp-mint: mintNFT's check needs a nonzero recovered address equal to signerAddress
    {"source": "0x14e8f381303d0e849094b212d614240dbe7c73da", "file": "contracts/ShibaDogeArmy_V1_5.sol", "lines": [390, 392], "has": "receivedAddress != address(0) &&"}
    found: contracts/ShibaDogeArmy_V1_5.sol lines 390-392: address receivedAddress = ECDSA.recover(message, signature); return (receivedAddress != address(0) && receivedAddress ==
- [ok] cmp-free: freeMint's check needs a nonzero recovered address equal to signerAddress
    {"source": "0x14e8f381303d0e849094b212d614240dbe7c73da", "file": "contracts/ShibaDogeArmy_V1_5.sol", "lines": [409, 411], "has": "receivedAddress == signerAddress);"}
    found: contracts/ShibaDogeArmy_V1_5.sol lines 409-411: address receivedAddress = ECDSA.recover(message, signature); return (receivedAddress != address(0) && receivedAddress ==
- [ok] setter: only the owner can set the signer
    {"source": "0x14e8f381303d0e849094b212d614240dbe7c73da", "file": "contracts/ShibaDogeArmy_V1_5.sol", "line": 416, "has": "function updateSignerAddress(address _signer) public onlyOwner {"}
    found: contracts/ShibaDogeArmy_V1_5.sol lines 416-416: function updateSignerAddress(address _signer) public onlyOwner {
- [ok] setter-call: a non-owner cannot set the signer
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "updateSignerAddress(address)", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x000000000000000000000000000000000000dEaD", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] freemint-off: the free mint is not enabled
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "freeMintEnabled()(bool)", "is": "false"}
    found: False
- [ok] freemint-call: freeMint reverts before any signature is read
    {"call": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "freeMint(uint256,bytes)", "args": ["99999999999", "0x"], "reverts_with": "Free mint not enabled"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Free mint not enabled', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002)
- [ok] no-upgrade: the code has no upgradeTo function
    {"selector": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade2: the code has no upgradeToAndCall function
    {"selector": "0x14e8f381303d0e849094b212d614240dbe7c73da", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x14e8f381303d0e849094b212d614240dbe7c73da"], "is": "0"}
    found: 0
