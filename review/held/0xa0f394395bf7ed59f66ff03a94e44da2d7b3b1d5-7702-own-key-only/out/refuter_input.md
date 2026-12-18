# The author proposes: not-affected

This address is the deployed BizPasskeySession singleton. It already has real code, zero sessions and a zero signed execution nonce. Signed execution compares the recovered signer with the executing account. Under delegation that is the delegating account, whose migration would be separate from this deployment.

# The author's checks, as run

- [ok] runtime: This address already has real contract code.
    {"code": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "bytes": 20803, "is": "contract"}
    found: contract, 20,803 bytes
- [ok] deploy: The constructor records the singleton address.
    {"source": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "file": "src/BizPasskeySession.sol", "lines": [165, 182], "has": "singletonSalt = _addressToBytes32(address(this));"}
    found: src/BizPasskeySession.sol lines 165-182: * @notice Sets immutable configuration to be used by all BizPasskeySession accounts. * * @param _circuitBreaker CircuitB
- [ok] key: The recovered key must match the executing account.
    {"source": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "file": "src/BizPasskeySession.sol", "lines": [701, 703], "has": "address(this) == ECDSA.recover(hash, signature)"}
    found: src/BizPasskeySession.sol lines 701-703: function _validateEOASignature(bytes32 hash, bytes calldata signature) private view returns (bool isValid) { isValid = (
- [ok] execute: Signed execution checks the account signature before making calls.
    {"source": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "file": "src/BizPasskeySession.sol", "lines": [491, 508], "has": "if (!_validateEOASignature(encodedMsgHash, signature))"}
    found: src/BizPasskeySession.sol lines 491-508: function executeWithSignature(Execution[] calldata executions, uint256 validityTimestamp, bytes calldata signature) exte
- [ok] counter: The execution nonce belongs to the executing address.
    {"source": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "file": "src/BizPasskeySession.sol", "lines": [632, 635], "has": "nonce = storageManager.getNonce(address(this));"}
    found: src/BizPasskeySession.sol lines 632-635: function _getAndIncrementNonce() private returns (uint256 nonce) { nonce = storageManager.getNonce(address(this)); bytes
- [ok] sessions: The session count belongs to the executing account.
    {"source": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "file": "src/BizPasskeySession.sol", "lines": [592, 594], "has": "storageManager.getSessionsLength(address(this))"}
    found: src/BizPasskeySession.sol lines 592-594: function getSessionsLength() external view returns (uint256 sessionsLength) { sessionsLength = storageManager.getSession
- [ok] salt: The deployment address matches this address.
    {"call": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "fn": "singletonSalt()(bytes32)", "is": "0x000000000000000000000000a0f394395bf7ed59f66ff03a94e44da2d7b3b1d5"}
    found: 0x000000000000000000000000a0f394395bf7ed59f66ff03a94e44da2d7b3b1d5
- [ok] manager: This is the storage manager.
    {"call": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "fn": "storageManager()(address)", "is": "0x7ab94dca045e68d9020538358b671313a2593f15"}
    found: 0x7ab94dca045e68d9020538358b671313a2593f15
- [ok] nonce: The singleton execution nonce is zero.
    {"call": "0x7ab94dca045e68d9020538358b671313a2593f15", "fn": "getNonce(address)(uint256)", "is": 0, "args": ["0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5"]}
    found: 0
- [ok] length: The singleton has zero sessions.
    {"call": "0xa0f394395bf7ed59f66ff03a94e44da2d7b3b1d5", "fn": "getSessionsLength()(uint256)", "is": 0}
    found: 0
