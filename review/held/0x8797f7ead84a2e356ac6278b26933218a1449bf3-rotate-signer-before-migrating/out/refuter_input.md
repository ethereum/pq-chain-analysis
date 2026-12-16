# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hotwallet's withdrawals stop if all three fixed signers take real code

Contract: Hotwallet 0x8797f7ead84a2e356ac6278b26933218a1449bf3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code)

Why this severity: Breaks only if all three fixed main signers move their accounts to real code; no function replaces them.

What happens: Hotwallet is a three-signer multisig: withdrawals and signer-pool changes need a main signer caller and a second main signer's ECDSA signature recovering to another main signer. Its main signers are fixed in the constructor. Once all three have real code, no signature recovers and those calls stop.

What the team can do: Have the main signers move any funds to a new deployment with replaceable signers before the last main signer account takes real code.

Evidence:
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) sets the three main signers in the constructor and no function replaces them.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) recovers the second signer with OpenZeppelin ECDSA and requires another main signer; the library reverts when ecrecover returns no address.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) calls verifyMultiSig in sendMultiSig, sendMultiSigToken, addSubWalletSigner and removeSubWalletSigner before moving funds or changing the signer pool.

# Sentences of What happens

- what-1: Hotwallet is a three-signer multisig: withdrawals and signer-pool changes need a main signer caller and a second main signer's ECDSA signature recovering to another main signer.  (checks: count, onlymain, recover, ecdsa-lib, ismain, different, send-eth, send-token, admin-add, admin-remove, s1-is, s2-is, s3-is)
- what-2: Its main signers are fixed in the constructor.  (checks: decl, ctor, count, s1-is, s2-is, s3-is)
- what-3: Once all three have real code, no signature recovers and those calls stop.  (checks: recover, ismain, different, oz-ecrecover, oz-empty, oz-recover, oz-revert, send-eth, send-token, admin-add, admin-remove)

# Other parts and their checks

- evidence-1: checks decl, ctor, count
- evidence-2: checks recover, ecdsa-lib, ismain, different, oz-ecrecover, oz-empty, oz-recover, oz-revert
- evidence-3: checks send-eth, send-token, admin-add, admin-remove
- justification: checks decl, ctor, count, recover, ismain, different, oz-ecrecover, oz-empty, oz-revert, onlymain
- action: checks send-eth, send-token, recover, ismain, different, ctor, decl
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] decl: the main signer mapping is private and only the contract writes it
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "line": 54, "has": "mapping(address => bool) private isSignerMapping;"}
    found: contracts/Hotwallet.sol lines 54-54: mapping(address => bool) private isSignerMapping;
- [ok] ctor: the constructor writes each of the three main signers into the mapping
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [70, 83], "has": "isSignerMapping[signer] = true;"}
    found: contracts/Hotwallet.sol lines 70-83: constructor ( address[] memory allowedSigners, address[] memory initialSubWalletSigners ) { require( allowedSigners.leng
- [ok] count: the contract's main signer count is three
    {"call": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "ALLOWED_SIGNERS_COUNT()(uint256)", "is": "3"}
    found: 3
- [ok] onlymain: a call must come from a main signer
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [110, 113], "has": "require(isSigner(msg.sender), \"Caller is not a main signer\");"}
    found: contracts/Hotwallet.sol lines 110-113: modifier onlyMainSigner { require(isSigner(msg.sender), "Caller is not a main signer"); _; }
- [ok] recover: the second signer is recovered from the signed hash with ECDSA recover
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [344, 347], "has": ".recover(signature);"}
    found: contracts/Hotwallet.sol lines 344-347: // Recover the signer from the signature address recoveredAddress = operationHash .toEthSignedMessageHash() .recover(sig
- [ok] ecdsa-lib: the contract uses OpenZeppelin ECDSA for signature recovery
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "line": 24, "has": "using ECDSA for bytes32;"}
    found: contracts/Hotwallet.sol lines 24-24: using ECDSA for bytes32;
- [ok] ismain: the recovered address must be a main signer
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "line": 350, "has": "require(isSignerMapping[recoveredAddress], \"Invalid second signer\");"}
    found: contracts/Hotwallet.sol lines 350-350: require(isSignerMapping[recoveredAddress], "Invalid second signer");
- [ok] different: the recovered signer must differ from the caller
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "line": 351, "has": "require(recoveredAddress != msg.sender, \"Signatures must be from different signers\");"}
    found: contracts/Hotwallet.sol lines 351-351: require(recoveredAddress != msg.sender, "Signatures must be from different signers");
- [ok] send-eth: sendMultiSig needs a main signer caller and a second signature, then sends ETH
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [256, 275], "has": "verifyMultiSig(toAddress, messageHash, expireTime, nonce, signature);"}
    found: contracts/Hotwallet.sol lines 256-275: function sendMultiSig( address toAddress, uint amount, uint expireTime, uint256 nonce, bytes memory signature ) external
- [ok] send-token: sendMultiSigToken needs a main signer caller and a second signature, then sends tokens
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [288, 310], "has": "verifyMultiSig(toAddress, messageHash, expireTime, nonce, signature);"}
    found: contracts/Hotwallet.sol lines 288-310: function sendMultiSigToken( address toAddress, uint256 amount, address tokenContractAddress, uint expireTime, uint nonce
- [ok] admin-add: addSubWalletSigner needs a main signer caller and a second signature
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [187, 200], "has": "verifyMultiSig(newSigner, messageHash, expireTime, nonce, signature);"}
    found: contracts/Hotwallet.sol lines 187-200: ) external onlyMainSigner nonReentrant { // Construct a message that includes all relevant parameters bytes32 messageHas
- [ok] admin-remove: removeSubWalletSigner needs a main signer caller and a second signature
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [217, 229], "has": "verifyMultiSig(signerToRemove, messageHash, expireTime, nonce, signature);"}
    found: contracts/Hotwallet.sol lines 217-229: ) external onlyMainSigner nonReentrant { bytes32 messageHash = keccak256( abi.encode( msg.sender, "removeSubWalletSigner
- [ok] oz-ecrecover: OpenZeppelin ECDSA recovers the signer with the ecrecover precompile
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] oz-empty: an empty ecrecover result becomes InvalidSignature
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [149, 151], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 149-151: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
- [ok] oz-recover: recover throws the error that tryRecover returns
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [91, 95], "has": "_throwError(error, errorArg);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 91-95: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] oz-revert: recover reverts when ecrecover returns no address
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 173, "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 173-173: revert ECDSAInvalidSignature();
- [ok] s1-is: the first main signer is set at the block
    {"call": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "isSigner(address)(bool)", "args": ["0x844a96bb663af307f3219e433920669b019d550c"], "is": true}
    found: True
- [ok] s2-is: the second main signer is set at the block
    {"call": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "isSigner(address)(bool)", "args": ["0xe7f471f3bc88e020dee1c9b2e9feaab563a7e3c7"], "is": true}
    found: True
- [ok] s3-is: the third main signer is set at the block
    {"call": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "isSigner(address)(bool)", "args": ["0x6ee4b2b6bf89b614d61f01167365bd2519d11f61"], "is": true}
    found: True
- [ok] s1-code: the first main signer account has no code at the block
    {"code": "0x844a96bb663af307f3219e433920669b019d550c", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2-code: the second main signer account has no code at the block
    {"code": "0xe7f471f3bc88e020dee1c9b2e9feaab563a7e3c7", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3-code: the third main signer account has no code at the block
    {"code": "0x6ee4b2b6bf89b614d61f01167365bd2519d11f61", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe-mode: safe mode is off at the block
    {"call": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] eth: the wallet holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8797f7ead84a2e356ac6278b26933218a1449bf3"], "is": "0"}
    found: 0
- [ok] sub-check: sub-wallet signers are checked only as the caller, not by a signature
    {"source": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "file": "contracts/Hotwallet.sol", "lines": [118, 121], "has": "require(isSubWalletSigner[msg.sender], \"Caller is not a subWallet signer\");"}
    found: contracts/Hotwallet.sol lines 118-121: modifier onlySubWalletSigner { require(isSubWalletSigner[msg.sender], "Caller is not a subWallet signer"); _; }
- [ok] no-1271: the code has no ERC-1271 signature-validation selector
    {"selector": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 signature-validation selector
    {"selector": "0x8797f7ead84a2e356ac6278b26933218a1449bf3", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
