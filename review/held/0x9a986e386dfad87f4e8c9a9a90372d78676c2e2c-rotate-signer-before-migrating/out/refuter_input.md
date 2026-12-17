# The author proposes: not-affected

Both signature checks in HychainNodeKey pass the stored signing authority to OpenZeppelin's SignatureChecker.isValidSignatureNow. That helper asks any signer that has code through ERC-1271 isValidSignature and runs ECDSA recovery only when the signer has no code, so a signing authority whose account takes real code is checked by its own code and is not refused by EIP-8151; the deployed bytecode holds the ERC-1271 selector. At the block the contract was never initialized: owner() is zero, the OpenZeppelin initializer slot is zero and the signing authority slot is zero. The signing authority is written in initialize; setL2NodeKeyAddress writes the separate L2 ticket target, not the signer.

# The author's checks, as run

- [ok] referral-sig: referral signatures are checked with OpenZeppelin SignatureChecker
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/whitelist/HychainNodeKeyWhitelist.sol", "lines": [60, 66], "has": "SignatureChecker.isValidSignatureNow("}
    found: src/nodekey/whitelist/HychainNodeKeyWhitelist.sol lines 60-66: if ( !SignatureChecker.isValidSignatureNow( _l._signingAuthority, MessageHashUtils.toEthSignedMessageHash(_signatureData
- [ok] whitelist-sig: whitelist signatures are checked with OpenZeppelin SignatureChecker
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/whitelist/HychainNodeKeyWhitelist.sol", "lines": [83, 89], "has": "SignatureChecker.isValidSignatureNow("}
    found: src/nodekey/whitelist/HychainNodeKeyWhitelist.sol lines 83-89: if ( !SignatureChecker.isValidSignatureNow( _l._signingAuthority, MessageHashUtils.toEthSignedMessageHash(_signatureData
- [ok] signer-write: the signing authority is stored in the initializer
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/whitelist/HychainNodeKeyWhitelist.sol", "line": 38, "has": "_l._signingAuthority = _signingAuthority;"}
    found: src/nodekey/whitelist/HychainNodeKeyWhitelist.sol lines 38-38: _l._signingAuthority = _signingAuthority;
- [ok] code-length: ECDSA recovery runs only when the signer has no code
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 29], "has": "if (signer.code.length == 0) {"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 22-29: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { if (si
- [ok] erc1271-branch: a signer with code is checked through ERC-1271
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 29], "has": "else { return isValidERC1271SignatureNow(signer, hash, signature); }"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 22-29: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { if (si
- [ok] erc1271-call: the contract calls isValidSignature on the signer account
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [43, 48], "has": "abi.encodeCall(IERC1271.isValidSignature, (hash, signature))"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 43-48: (bool success, bytes memory result) = signer.staticcall( abi.encodeCall(IERC1271.isValidSignature, (hash, signature)) );
- [ok] erc1271-code: the deployed runtime code holds the ERC-1271 selector
    {"bytecode": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "has": "0x1626ba7e"}
    found: present in 16,524 bytes
- [ok] uninit-slot: OpenZeppelin's initializer slot is zero: initialize was never called
    {"storage": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] uninit-src: that slot is OpenZeppelin Initializable's storage
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] signer-slot: the stored signing authority is the zero address
    {"storage": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "slot": "0xc4dff8305f514e98a9b0cc830869b8ed4af13a6a2ba15ff217ae1aef6a0a9e38", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] storage-base: the whitelist layout starts at that hashed slot
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/whitelist/HychainNodeKeyWhitelistStorage.sol", "lines": [15, 23], "has": "keccak256(\"com.hychain.nodekey.whitelist.storage\")"}
    found: src/nodekey/whitelist/HychainNodeKeyWhitelistStorage.sol lines 15-23: bytes32 private constant STORAGE_SLOT = keccak256("com.hychain.nodekey.whitelist.storage"); struct Layout { mapping(byte
- [ok] layout: the signing authority is the last field of the whitelist layout
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/whitelist/HychainNodeKeyWhitelistStorage.sol", "lines": [17, 23], "has": "uint256 _timePerPhase; address _signingAuthority;"}
    found: src/nodekey/whitelist/HychainNodeKeyWhitelistStorage.sol lines 17-23: struct Layout { mapping(bytes32 signatureHash => bool isUsed) _usedSignatures; mapping(address whitelistUser => uint256 
- [ok] set-slots: an EnumerableSet occupies two storage slots: its array and its mapping
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "@openzeppelin/contracts/utils/structs/EnumerableSet.sol", "lines": [51, 57], "has": "mapping(bytes32 value => uint256) _positions;"}
    found: @openzeppelin/contracts/utils/structs/EnumerableSet.sol lines 51-57: struct Set { // Storage of set values bytes32[] _values; // Position is the index of the value in the `values` array plu
- [ok] owner: owner() returns the zero address: never initialized
    {"call": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] name: the ERC721A name is empty: never initialized
    {"call": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "fn": "name()(string)", "is": ""}
    found: 
- [ok] l2-setter: setL2NodeKeyAddress writes the L2 ticket target, not the signer
    {"source": "0x9a986e386dfad87f4e8c9a9a90372d78676c2e2c", "file": "src/nodekey/HychainNodeKey.sol", "lines": [211, 219], "has": "HychainNodeKeyStorage.layout()._l2NodeKeyAddress = _l2NodeKeyAddress;"}
    found: src/nodekey/HychainNodeKey.sol lines 211-219: function setL2NodeKeyAddress(address _l2NodeKeyAddress) external onlyOwner { if (_l2NodeKeyAddress == address(this)) { r
