# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Verifier's only attester must rotate its key before moving to real code

Contract: Verifier 0x4d14355c3fc905446908d70190eadf36f34db711
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code)

Why this severity: Breaks only if the only attester moves its account to real code; replacing it needs a scheduled 86,400-second add.

What happens: Private transfers and merges need an attestation from a key in its attester set. The only attester ever set is one key, so if its account takes real code, transact and merge revert for everyone. The owner can replace it only through a scheduled, day-long operation; rage exit needs no attestation.

What the team can do: Schedule a replacement attester before the key's account takes real code; revoking is immediate, adding one waits 86,400 seconds.

Evidence:
- [_checkAttestation](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) recovers the signer with ECDSA and requires attesters[signer]; transact and merge both call it.
- [The proxy](https://etherscan.io/address/0x4d14355c3fc905446908d70190eadf36f34db711#code) lists 0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2 as the only attester ever set, a key with no code, and is not paused at the block.
- [addAttester and revokeAttester](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) are owner-only; through the owner's AccessManager, Safe 0xF3a6cea2 can revoke at once but add a key only after an 86,400-second scheduled operation.

# Sentences of What happens

- what-1: Private transfers and merges need an attestation from a key in its attester set.  (checks: attest-fn, attest-transact, attest-merge)
- what-2: The only attester ever set is one key, so if its account takes real code, transact and merge revert for everyone.  (checks: eip, recover-reverts, ecrecover-zero, attester-set, isattester, signer-code)
- what-3: The owner can replace it only through a scheduled, day-long operation; rage exit needs no attestation.  (checks: add, revoke, cancall-add, cancall-revoke, rageexit-body)

# Other parts and their checks

- evidence-1: checks attest-fn, attest-transact, attest-merge
- evidence-2: checks attester-set, isattester, attester-slot, signer-code, paused
- evidence-3: checks add, revoke, owner, admin-role, revoke-role, role-add, role-revoke, cancall-add, cancall-revoke
- justification: checks attester-set, eip, add, revoke, cancall-add, cancall-revoke
- action: checks add, revoke, cancall-add, cancall-revoke, admin-role, role-add, role-revoke
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "yes"}

# The author's checks, as run

- [ok] attest-fn: the attestation is recovered with ECDSA and must recover to an allowed attester
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "lines": [588, 590], "has": "function _checkAttestation(bytes32 structHash, bytes calldata signature) private view {\n        address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);\n        require(_verifierStorage.attesters[signer], UnauthorizedAttestation(signer));"}
    found: src/Verifier.sol lines 588-590: function _checkAttestation(bytes32 structHash, bytes calldata signature) private view { address signer = ECDSA.recover(_
- [ok] attest-transact: transact requires the attester's signature over its statement
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "line": 285, "has": "_checkAttestation(keccak256(abi.encode(TRANSACT_TYPEHASH, s)), request.attestation);"}
    found: src/Verifier.sol lines 285-285: _checkAttestation(keccak256(abi.encode(TRANSACT_TYPEHASH, s)), request.attestation);
- [ok] attest-merge: merge requires the attester's signature over its statement
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "line": 318, "has": "_checkAttestation(_mergeStatement(request), request.attestation);"}
    found: src/Verifier.sol lines 318-318: _checkAttestation(_mergeStatement(request), request.attestation);
- [ok] recover-reverts: ECDSA.recover turns a failed recovery into a revert
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol", "lines": [124, 127], "has": "function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {\n        (address recovered, RecoverError err, bytes32 errorArg) = tryRecover(hash, signature);\n        _throwError(err, errorArg);"}
    found: dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol lines 124-127: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] ecrecover-zero: an ecrecover that returns no address is treated as an invalid signature
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol", "lines": [190, 192], "has": "address signer = ecrecover(hash, v, r, s);\n        if (signer == address(0)) {\n            return (address(0), RecoverError.InvalidSignature, bytes32(0));"}
    found: dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol lines 190-192: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [skip] eip: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] add: addAttester is owner-only and adds a key to the attester set
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "lines": [454, 456], "has": "function addAttester(address attester) external onlyOwner {\n        require(attester != address(0), ZeroAddress());\n        _verifierStorage.attesters[attester] = true;"}
    found: src/Verifier.sol lines 454-456: function addAttester(address attester) external onlyOwner { require(attester != address(0), ZeroAddress()); _verifierSto
- [ok] revoke: revokeAttester is owner-only and removes a key from the attester set
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "lines": [462, 463], "has": "function revokeAttester(address attester) external onlyOwner {\n        _verifierStorage.attesters[attester] = false;"}
    found: src/Verifier.sol lines 462-463: function revokeAttester(address attester) external onlyOwner { _verifierStorage.attesters[attester] = false;
- [ok] owner: the owner is 0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5
    {"call": "0x4d14355c3fc905446908d70190eadf36f34db711", "fn": "owner()(address)", "is": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5"}
    found: 0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5
- [ok] owner-gate: a call to addAttester sent from the owner passes the owner check
    {"call": "0x4d14355c3fc905446908d70190eadf36f34db711", "fn": "addAttester(address)()", "args": ["0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2"], "from": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "is": "0x"}
    found: 
- [ok] stranger-gate: a stranger's call to addAttester reverts with the owner check
    {"call": "0x4d14355c3fc905446908d70190eadf36f34db711", "fn": "addAttester(address)()", "args": ["0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'})
- [ok] paused: the contract is not paused at the block
    {"call": "0x4d14355c3fc905446908d70190eadf36f34db711", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] impl: the proxy's implementation slot holds the Verifier
    {"storage": "0x4d14355c3fc905446908d70190eadf36f34db711", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c"}
    found: 0x0000000000000000000000001b01666a3a026df6168fa7a1dd13a80238cf862c
- [ok] upgrade: only the owner can upgrade the implementation
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "line": 717, "has": "function _authorizeUpgrade(address) internal override onlyOwner {}"}
    found: src/Verifier.sol lines 717-717: function _authorizeUpgrade(address) internal override onlyOwner {}
- [ok] signer-code: the attester key has no code at the block
    {"code": "0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-code: the owner is a contract, not a zero address
    {"code": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "is": "contract"}
    found: contract, 10,458 bytes
- [ok] owner-exec: the owner's code carries an execute(address,bytes) function
    {"selector": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "execute(address,bytes)"}
    found: 0x1cff79cd present
- [ok] isattester: the proxy reports the key as an attester at the block
    {"call": "0x4d14355c3fc905446908d70190eadf36f34db711", "fn": "isAttester(address)(bool)", "args": ["0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2"], "is": true}
    found: True
- [ok] isattester-fn: isAttester reads the attesters mapping
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "lines": [236, 237], "has": "function isAttester(address account) external view returns (bool) {\n        return _verifierStorage.attesters[account];"}
    found: src/Verifier.sol lines 236-237: function isAttester(address account) external view returns (bool) { return _verifierStorage.attesters[account];
- [ok] attester-slot: the attesters mapping in the proxy's storage holds true for that key
    {"storage": "0x4d14355c3fc905446908d70190eadf36f34db711", "slot": "0x7509e90cd626d2cb9093c0518912239bd8f5d2bbe6a37c0d9eeae1290ce30fff", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] rageexit-body: the whole rageExit body is permissionless and has no attestation check
    {"source": "0x1b01666a3a026df6168fa7a1dd13a80238cf862c", "file": "src/Verifier.sol", "lines": [340, 356], "has": "/// @notice Permissionless refund of a burn deposit, provable without the ASP or a proved root.\n    function rageExit(RageExitRequest calldata request) external nonReentrant whenNotPaused {\n        uint64 index =\n            _verifierStorage.ledger.verifySegment(request.checkpointIndex, request.prevHashChain, request.commitments);\n        uint256[4] calldata deposit = request.commitments[0];\n        (uint32 tag, uint32 tokenId) = Protocol.decode(deposit[0]);\n        require(tag == Protocol.TRANSFER_TAG, NotATransfer(index));\n        ZERC20 token = _token(tokenId);\n        _checkField(request.nullifier);\n        _verifyRageExit(request.proof, [request.nullifier, block.chainid, index, deposit[2]]);\n\n        _spend(request.nullifier);\n\n        // A committed transfer always has a real sender and a non-zero value.\n        address recipient = address(uint160(deposit[1]));\n        token.payOut(recipient, deposit[3], false);\n        emit RageExited(msg.sender, tokenId, recipient, deposit[3], request.nullifier);"}
    found: src/Verifier.sol lines 340-356: /// @notice Permissionless refund of a burn deposit, provable without the ASP or a proved root. function rageExit(RageEx
- [ok] attester-set: one AttesterSet at deployment sets this key as allowed
    {"logs": "0x4d14355c3fc905446908d70190eadf36f34db711", "topic": "0xe282e8f39d469f44e202567418af903a001092d0eaa89b1070c44d3f01c0db2a", "from": 26251970, "to": 26252100, "count": 1, "has": "0x0000000000000000000000009b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2"}
    found: 1 logs in blocks 26,251,970 to 26,252,100, the last in block 26,252,016
- [ok] admin-role: role 0 is held by Safe 0xF3a6cea2 with an 86,400 s delay
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "hasRole(uint64,address)(bool,uint32)", "args": [0, "0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D"], "is": [true, 86400]}
    found: True, 86400
- [ok] revoke-role: role 2 is held by Safe 0xF3a6cea2 with no delay
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "hasRole(uint64,address)(bool,uint32)", "args": [2, "0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D"], "is": [true, 0]}
    found: True, 0
- [ok] role-add: addAttester on the proxy resolves to role 0
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "getTargetFunctionRole(address,bytes4)(uint64)", "args": ["0x4d14355c3fc905446908d70190eadf36f34db711", "0x02bef847"], "is": 0}
    found: 0
- [ok] role-revoke: revokeAttester on the proxy resolves to role 2
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "getTargetFunctionRole(address,bytes4)(uint64)", "args": ["0x4d14355c3fc905446908d70190eadf36f34db711", "0x206df509"], "is": 2}
    found: 2
- [ok] role-upgrade: upgradeToAndCall on the proxy resolves to role 0
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "getTargetFunctionRole(address,bytes4)(uint64)", "args": ["0x4d14355c3fc905446908d70190eadf36f34db711", "0x4f1ef286"], "is": 0}
    found: 0
- [ok] cancall-add: the Safe can add an attester only after an 86,400 s scheduled operation
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D", "0x4d14355c3fc905446908d70190eadf36f34db711", "0x02bef847"], "is": [false, 86400]}
    found: False, 86400
- [ok] cancall-revoke: the Safe can revoke an attester immediately
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D", "0x4d14355c3fc905446908d70190eadf36f34db711", "0x206df509"], "is": [true, 0]}
    found: True, 0
- [ok] cancall-upgrade: an upgrade waits the same 86,400 s scheduled operation
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "canCall(address,address,bytes4)(bool,uint32)", "args": ["0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D", "0x4d14355c3fc905446908d70190eadf36f34db711", "0x4f1ef286"], "is": [false, 86400]}
    found: False, 86400
- [ok] admin-role-const: the owner's ADMIN_ROLE constant is 0
    {"call": "0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5", "fn": "ADMIN_ROLE()(uint64)", "is": 0}
    found: 0
