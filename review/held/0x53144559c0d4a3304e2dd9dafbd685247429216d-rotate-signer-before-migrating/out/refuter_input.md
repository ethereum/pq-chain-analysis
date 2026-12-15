# The author proposes: not-affected

At the block the proxy runs implementation 0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a, which checks no signature: its manager functions require msg.sender == manager (a plain caller check), and the code has no ecrecover and no isValidSignature. The manager is an account without code that calls directly, so it keeps working if it takes real code. The earlier implementation's signature check no longer runs here; only an owner upgrade could bring one back.

# The author's checks, as run

- [ok] impl: the proxy runs implementation 0xe801b59e at the block
    {"call": "0x53144559c0d4a3304e2dd9dafbd685247429216d", "fn": "getImplementation()(address)", "is": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a"}
    found: 0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a
- [ok] onlymgr: manager functions authorise by the caller's address, not by a signature
    {"source": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a", "file": "contracts/TreasuryManager.sol", "lines": [96, 99], "has": "require(msg.sender == manager, \"Unauthorized\");"}
    found: contracts/TreasuryManager.sol lines 96-99: modifier onlyManager() { require(msg.sender == manager, "Unauthorized"); _; }
- [ok] no1271: the current implementation has no ERC-1271 isValidSignature function
    {"selector": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: the current implementation does not hold the ERC-1271 selector anywhere, so it neither answers nor asks isValidSignature
    {"bytecode": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a", "has": "1626ba7e", "absent": true}
    found: absent in 16,065 bytes
- [ok] mgr: a manager is set at the block
    {"call": "0x53144559c0d4a3304e2dd9dafbd685247429216d", "fn": "manager()(address)", "is": "0x745915418d8b70f39ce9e61a965cbb0c87f9f7ed"}
    found: 0x745915418d8b70f39ce9e61a965cbb0c87f9f7ed
- [ok] mgrcode: the manager is an account without code at the block
    {"code": "0x745915418d8b70f39ce9e61a965cbb0c87f9f7ed", "is": "empty"}
    found: empty, 0 bytes
- [ok] setmgr: the owner replaces the manager by a direct call
    {"source": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a", "file": "contracts/TreasuryManager.sol", "lines": [167, 170], "has": "function setManager(address newManager) external onlyOwner {"}
    found: contracts/TreasuryManager.sol lines 167-170: function setManager(address newManager) external onlyOwner { emit ManagementTransferred(manager, newManager); manager = 
- [ok] upg: only the owner can upgrade the implementation
    {"source": "0xe801b59eb9f6dddd58f35772afdd89e499ec5b0a", "file": "contracts/TreasuryManager.sol", "lines": [194, 196], "has": "internal override onlyOwner {}"}
    found: contracts/TreasuryManager.sol lines 194-196: function _authorizeUpgrade( address /* newImplementation */ ) internal override onlyOwner {}
