# The author proposes: not-affected

Not affected at this address: the one transaction in the study's record that fails under the change, 0xddfee4c7 (block 26,341,531), is sent to the escrow 0x3358C67d, a 45-byte EIP-1167 clone that runs SwapEscrowV7's code at 0x2D4aB327, not to this factory. Its forward call asks this factory's requireApprovals for the approval check, which is where the three recoveries run, so the gas limit that runs out is the sender's for the escrow call: the same call at block 26,341,530 needs 181,021 gas against the 181,646 the sender gave, 625 spare, below the 9,300 that three cold recoveries add. The card belongs to that escrow, which the reader adds as its own row.

# The author's checks, as run

- [ok] tx: the real transaction succeeded as sent and was sent to the escrow, not to this factory
    {"tx": "0xddfee4c75ab004293d599e7fac73626b13763110773381b21f3ce3329ccec58c", "to": "0x3358C67dEc7A40f0309476a07B1c87174bf04762", "ok": true}
    found: block 26,341,531, to 0x3358c67dec7a40f0309476a07b1c87174bf04762, succeeded
- [ok] replay-today: the study's replay of that transaction reproduces the real receipt under today's rules
    {"replay": "0xddfee4c75ab004293d599e7fac73626b13763110773381b21f3ce3329ccec58c", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: the same transaction fails under EIP-8151 alone, with no code at the signers
    {"replay": "0xddfee4c75ab004293d599e7fac73626b13763110773381b21f3ce3329ccec58c", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] escrow-code: the contract the failing transaction calls is a 45-byte EIP-1167 minimal proxy
    {"code": "0x3358C67dEc7A40f0309476a07B1c87174bf04762", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] escrow-factory: that escrow reads this factory for its operator and approval checks
    {"call": "0x3358C67dEc7A40f0309476a07B1c87174bf04762", "fn": "factory()(address)", "is": "0x9003B460c25b26C6B54CeC0cC741C2a6a206e98A"}
    found: 0x9003b460c25b26c6b54cec0cc741c2a6a206e98a
- [ok] impl-forward: the code the escrow runs carries the forward function the failing transaction calls
    {"selector": "0x2D4aB3271780265731B41A6E98aa2d085a0139BC", "fn": "forward(address,address,uint256,uint256,uint256,bytes[])"}
    found: 0x20b743a4 present
- [ok] escrow-approve: the escrow's code calls this factory's requireApprovals before moving funds
    {"source": "0x9003b460c25b26c6b54cec0cc741c2a6a206e98a", "file": "contracts/EscrowFactoryV7.sol", "line": 123, "has": "IEscrowFactoryV7(factory).requireApprovals(action, token, target, amount, dataHash, approvalNonce, deadline, approvals);"}
    found: contracts/EscrowFactoryV7.sol lines 123-123: IEscrowFactoryV7(factory).requireApprovals(action, token, target, amount, dataHash, approvalNonce, deadline, approvals);
- [ok] factory-recover: the factory recovers the approver signatures inside requireApprovals
    {"source": "0x9003b460c25b26c6b54cec0cc741c2a6a206e98a", "file": "contracts/ApproverRegistryV2.sol", "line": 97, "has": "address signer = _recover(digest, approvals[i]);"}
    found: contracts/ApproverRegistryV2.sol lines 97-97: address signer = _recover(digest, approvals[i]);
- [ok] recover-builtin: the recovery is the ecrecover builtin, which Solidity gives all remaining gas
    {"source": "0x9003b460c25b26c6b54cec0cc741c2a6a206e98a", "file": "contracts/ApproverRegistry.sol", "line": 151, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: contracts/ApproverRegistry.sol lines 151-151: address signer = ecrecover(digest, v, r, s);
- [ok] forwarded: the escrow emitted the Forwarded event of SwapEscrowV7 in that transaction
    {"logs": "0x3358C67dEc7A40f0309476a07B1c87174bf04762", "topic": "0x0571d85fc9cce8d2ebf18e983becef6cc884e37503f377f9b6383d65850f96d2", "from": 26341531, "to": 26341531, "count": 1}
    found: 1 logs in blocks 26,341,531 to 26,341,531, the last in block 26,341,531
- [ok] create: the factory's own permissionless entry point takes no approvals, so no recovery runs in a call to it
    {"source": "0x9003b460c25b26c6b54cec0cc741c2a6a206e98a", "file": "contracts/EscrowFactoryV7.sol", "line": 377, "has": "function createEscrow(bytes32 salt, address userRefund) external returns (address escrow) {"}
    found: contracts/EscrowFactoryV7.sol lines 377-377: function createEscrow(bytes32 salt, address userRefund) external returns (address escrow) {
- [ok] impl-factory: the code the escrow runs was deployed by this factory, which it names as its factory
    {"call": "0x2D4aB3271780265731B41A6E98aa2d085a0139BC", "fn": "factory()(address)", "is": "0x9003B460c25B26C6B54CeC0cC741C2a6a206e98A"}
    found: 0x9003b460c25b26c6b54cec0cc741c2a6a206e98a
