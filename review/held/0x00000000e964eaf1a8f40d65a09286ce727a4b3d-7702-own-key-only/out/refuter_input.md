# The author proposes: not-affected

This address is the DelegatedAccount logic itself, not an account that delegates to it: real code that the ImmutableCreate2Factory deployed with CREATE2 in block 23,462,827, so nobody holds a private key for it. Its signed batch (execWithSignature) runs only if the signature recovers to this address, and its direct batch (exec) runs only for calls from this address itself, which only a batch already running here could make. So no batch has ever run here (current_nonce is 0) and none can, today or under EIP-8151: the change takes nothing away at this address, which holds no ETH. The recovery forwards all gas to the precompile, so no fixed gas amount breaks either. An account that delegates to this logic is not this row: EIP-8151 still recovers an EIP-7702 delegation, and each such account would be its own row.

Questions:
- Copy hunt for the reader: which accounts hold an EIP-7702 delegation to 0x00000000e964eaf1a8f40d65a09286ce727a4b3d at block 26,438,999? The study's scan of the block (review/data/runs.tsv.gz, run_by_7702 = 0) lists none, and the deployer 0x0000337fc3dbc479b02907f97c1638de5c9cd537 has no code at the block (check deployer). Any account found is its own 7702-own-key-only row; this removal does not depend on the answer.

# The author's checks, as run

- [ok] code: the address holds 6,963 bytes of real code, not an EIP-7702 delegation
    {"code": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "is": "contract", "bytes": 6963}
    found: contract, 6,963 bytes
- [ok] born: the code is there at block 23,462,827
    {"code": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "is": "contract", "bytes": 6963, "at": 23462827}
    found: contract, 6,963 bytes
- [ok] empty: the address had no code one block earlier
    {"code": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "is": "empty", "at": 23462826}
    found: empty, 0 bytes
- [ok] deploy: a successful call to the ImmutableCreate2Factory (safeCreate2) in block 23,462,827 deployed it
    {"tx": "0x780931fee08179ab924971ce35469a387a8e3aba9ac5027c8b663a4511f9d823", "to": "0x0000000000ffe8b47b3e2130213b802212439497", "ok": true}
    found: block 23,462,827, to 0x0000000000ffe8b47b3e2130213b802212439497, succeeded
- [ok] factory: the CREATE2 factory records that it deployed this address, so the address has no private key
    {"call": "0x0000000000ffe8b47b3e2130213b802212439497", "fn": "hasBeenDeployed(address)(bool)", "args": ["0x00000000e964eaf1a8f40d65a09286ce727a4b3d"], "is": true}
    found: True
- [ok] self: exec runs only for a call from the address the code runs at
    {"source": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "file": "project/contracts/EIP7702.sol", "line": 28, "has": "require(msg.sender == address(this), \"Unauthorized\");"}
    found: project/contracts/EIP7702.sol lines 28-28: require(msg.sender == address(this), "Unauthorized");
- [ok] recover: execWithSignature recovers the signer of the EIP-712 batch with ECDSA
    {"source": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "file": "project/contracts/EIP7702.sol", "line": 63, "has": "address signer = hash.recover(signature);"}
    found: project/contracts/EIP7702.sol lines 63-63: address signer = hash.recover(signature);
- [ok] own: the recovered signer must be the address the code runs at; no stored key or ERC-1271 path stands beside it
    {"source": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "file": "project/contracts/EIP7702.sol", "line": 65, "has": "require(signer == address(this), \"Invalid signature\");"}
    found: project/contracts/EIP7702.sol lines 65-65: require(signer == address(this), "Invalid signature");
- [ok] out: the only code that sends value or calls out is the private _executeCalls, reached only from exec and execWithSignature
    {"source": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "file": "project/contracts/EIP7702.sol", "lines": [75, 79], "has": "function _executeCalls(Call[] calldata calls) private {"}
    found: project/contracts/EIP7702.sol lines 75-79: function _executeCalls(Call[] calldata calls) private { for (uint256 i = 0; i < calls.length; i++) { (bool success, byte
- [ok] nonce0: no signed batch has ever been accepted at this address
    {"call": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "fn": "current_nonce()(uint256)", "is": "0"}
    found: 0
- [ok] badsig: an empty batch at nonce 0, correctly signed over this address's EIP-712 digest by another key (private key 1), is refused
    {"call": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "data": "0xb21503200000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414de0f2d4232746eba6485c2e4ece55beeabc5efd8da63f68e2c50eb70e9a3a9e2fcf212e3bb01b5e7d4c0882140c4726bce06d0adbbaa232005ac2827b5c168e1c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] direct: exec with an empty batch from any other caller is refused
    {"call": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "data": "0x5c3e976000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Unauthorized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Unauthorized', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000)
- [ok] bal: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x00000000e964eaf1a8f40d65a09286ce727a4b3d"], "is": "0"}
    found: 0
- [ok] allgas: the recovery is Solidity's ecrecover, which forwards all remaining gas, not a fixed amount
    {"source": "0x00000000e964eaf1a8f40d65a09286ce727a4b3d", "file": "npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] deployer: the deployer has no code at the block, so it does not delegate to this logic
    {"code": "0x0000337fc3dbc479b02907f97c1638de5c9cd537", "is": "empty"}
    found: empty, 0 bytes
