# The author proposes: not-affected

This address is the AvsGovernance implementation contract, not a governance deployment in use on its own. It has never been initialized: the OpenZeppelin initializer slot is zero, avsName() is empty, avsTreasury() and the message handler are the zero address, getNumOfOperatorsLimit() is 0 where initialize sets 100, numOfActiveOperators() is 0, isAllowlisted() is false and the stored allowlistSigner slot is zero. It is not a proxy (its EIP-1967 implementation slot is zero) and it holds no ETH. The only ECDSA recovery in its code compares the recovered address with the stored allowlistSigner and runs only when isAllowlisted is true, so no signer is trusted here. Its initializer is still open: initialize(...) succeeds from any caller, but anyone who initializes this address would only start a fresh contract at an address that holds no ETH and that nothing relies on; the study's table lists no proxy pointing here, so its code is not in use at this address. Copies of the code exist in the row's family (not listed in this dossier) and belong to rows of their own.

# The author's checks, as run

- [ok] code: the address holds the 23,729-byte AvsGovernance implementation code
    {"code": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "is": "contract", "bytes": 23729}
    found: contract, 23,729 bytes
- [ok] init-slot: the OpenZeppelin initializer slot is zero, so initialize has never run at this address
    {"storage": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-slot: the EIP-1967 implementation slot is zero, so this address is not a proxy
    {"storage": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] limit: getNumOfOperatorsLimit() is 0, not the 100 that initialize sets
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "getNumOfOperatorsLimit()(uint256)", "is": 0}
    found: 0
- [ok] name: avsName() is empty, so the name was never set by initialize
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "avsName()(string)", "is": ""}
    found: 
- [ok] treasury: avsTreasury() is the zero address
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "avsTreasury()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] handler: getL1MessageHandler() is the zero address
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "getL1MessageHandler()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] active: numOfActiveOperators() is 0
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "numOfActiveOperators()(uint256)", "is": 0}
    found: 0
- [ok] allowlisted: getIsAllowlisted() is false, so _verifyAuthToken skips the signature check
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "fn": "getIsAllowlisted()(bool)", "is": false}
    found: False
- [ok] signer-slot: the storage word holding isAllowlisted and allowlistSigner is zero, so no allowlist signer is set
    {"storage": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "slot": "0x3e2bfe19d7b287e1320a5adb4ca1cb62f90c30e328e073ba40443179d690e11f", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2d5f9b768e1d5772690ef4e61a210ef10b21e306"], "is": 0}
    found: 0
- [ok] init-open: initialize succeeds from an arbitrary caller on this address at the block
    {"call": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "data": "0xfab57b8f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000047465737400000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] src-init: initialize is public and guarded by the initializer modifier
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol", "lines": [82, 84], "has": "function initialize(InitializationParams calldata _initializationParams) public virtual initializer {"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol lines 82-84: function initialize(InitializationParams calldata _initializationParams) public virtual initializer { _initialize(_initi
- [ok] src-signer: initialize sets the stored allowlist signer
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol", "line": 110, "has": "_sd.allowlistSigner = _initializationParams.allowlistSigner;"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol lines 110-110: _sd.allowlistSigner = _initializationParams.allowlistSigner;
- [ok] src-limit: initialize sets the operator limit to 100
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol", "line": 113, "has": "_sd.numOfOperatorsLimit = 100;"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol lines 113-113: _sd.numOfOperatorsLimit = 100;
- [ok] src-verify: the signature check compares the recovered address with the stored allowlistSigner and runs only inside if (_sd.isAllowlisted)
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol", "lines": [541, 548], "has": "if (!_authToken.verifyAuthTokenForAddress(address(this), msg.sender, _sd.allowlistSigner)) {"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol lines 541-548: function _verifyAuthToken(AvsGovernanceStorageData storage _sd, bytes calldata _authToken) internal view { if (_sd.isAll
- [ok] src-recover: the auth token signer is recovered with ECDSA
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/Common/SignedAuthTokenLibrary.sol", "line": 36, "has": "return hash.toEthSignedMessageHash().recover(token);"}
    found: lib/contracts/src/NetworkManagement/Common/SignedAuthTokenLibrary.sol lines 36-36: return hash.toEthSignedMessageHash().recover(token);
- [ok] src-compare: the recovered address is compared with the stored signer
    {"source": "0x2d5f9b768e1d5772690ef4e61a210ef10b21e306", "file": "lib/contracts/src/NetworkManagement/Common/SignedAuthTokenLibrary.sol", "line": 28, "has": "return getAddress(_avsGovernanceAddress, _address, _authToken) == _signer;"}
    found: lib/contracts/src/NetworkManagement/Common/SignedAuthTokenLibrary.sol lines 28-28: return getAddress(_avsGovernanceAddress, _address, _authToken) == _signer;
