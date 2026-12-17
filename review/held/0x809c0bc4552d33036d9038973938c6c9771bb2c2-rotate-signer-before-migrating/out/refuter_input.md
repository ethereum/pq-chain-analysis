# The author proposes: not-affected

The only signature check, in swapExactETHForTokens, uses OpenZeppelin 4.9 SignatureChecker: it tries ECDSA and then asks the signer through ERC-1271 with the full signature, so a signer whose account takes real code still counts (ruling on #1030). No other path recovers the signer with plain ECDSA; setLaunched checks the signer as msg.sender. At the block the check is also switched off (signSwitch false, launched true).

# The author's checks, as run

- [ok] sigcheck: swapExactETHForTokens checks the stored signer through SignatureChecker.isValidSignatureNow, only when signSwitch is on and the token is not launched
    {"source": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "file": "contracts/lib/SlaveTokenProduct.sol", "lines": [256, 259], "has": "require(SignatureChecker.isValidSignatureNow(signer, hash, signature), \"verify error\");"}
    found: contracts/lib/SlaveTokenProduct.sol lines 256-259: if (signSwitch && !launched) { bytes32 hash = getHash("buy", symbol(), msg.value, _msgSender()); require(SignatureChecke
- [ok] oz-version: the checker is OpenZeppelin SignatureChecker 4.9
    {"source": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "line": 2, "has": "last updated v4.9.0"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 2-2: // OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/SignatureChecker.sol)
- [ok] oz-try: if the ECDSA recovery does not return the signer, the signer is asked through ERC-1271
    {"source": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [25, 28], "has": "isValidERC1271SignatureNow(signer, hash, signature);"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 25-28: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.N
- [ok] oz-1271: ERC-1271 receives the full signature bytes, not only (v, r, s)
    {"source": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [43, 45], "has": "abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 43-45: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash
- [ok] setlaunched: the other use of the signer is a direct-call check on msg.sender, not a signature recovery
    {"source": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "file": "contracts/lib/SlaveTokenProduct.sol", "line": 65, "has": "require(signer == _msgSender() || owner() == _msgSender(), \"only signer/owner call\");"}
    found: contracts/lib/SlaveTokenProduct.sol lines 65-65: require(signer == _msgSender() || owner() == _msgSender(), "only signer/owner call");
- [ok] switch: the signature requirement is switched off at the block
    {"call": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "fn": "signSwitch()(bool)", "is": "false"}
    found: False
- [ok] launched: the token is launched at the block, so the signed branch is not taken
    {"call": "0x809c0bc4552d33036d9038973938c6c9771bb2c2", "fn": "launched()(bool)", "is": "true"}
    found: True
