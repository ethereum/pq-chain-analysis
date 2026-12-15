# The author proposes: not-affected

PleoSynthGen1's only signature check, in mint, verifies the stored signer 0xdb2eef68080468c1d7dd7d8256ed46505f066753 (also the owner) through OpenZeppelin 4.8's SignatureChecker. When the recovered address does not match, it asks the signer through ERC-1271 with the full signature, so a signer whose account takes real code still authorises mints if its new code answers ERC-1271; EIP-8151 changes nothing here. A call with stub code at the signer that accepts only a 97-byte signature mints (price set to zero in the override); without the stub the same call reverts with Invalid signature.

# The author's checks, as run

- [ok] sig-check: mint's signature check verifies the stored signer through SignatureChecker.isValidSignatureNow
    {"source": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "file": "contracts/PleoSynth/PleoSynthGen1.sol", "line": 53, "has": "require(SignatureChecker.isValidSignatureNow(_signer, message, signature),\"Invalid signature\");"}
    found: contracts/PleoSynth/PleoSynthGen1.sol lines 53-53: require(SignatureChecker.isValidSignatureNow(_signer, message, signature),"Invalid signature");
- [ok] version: the SignatureChecker compiled in is OpenZeppelin 4.8.0
    {"source": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "line": 2, "has": "last updated v4.8.0"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 2-2: // OpenZeppelin Contracts (last updated v4.8.0) (utils/cryptography/SignatureChecker.sol)
- [ok] erc1271: when ECDSA does not match, the signer is asked through ERC-1271 with the full signature
    {"source": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [35, 40], "has": "abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 35-40: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash
- [ok] signer: the stored signer at the block
    {"call": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "fn": "getSigner()(address)", "args": [], "is": "0xdb2eef68080468c1d7dd7d8256ed46505f066753"}
    found: 0xdb2eef68080468c1d7dd7d8256ed46505f066753
- [ok] stub-accepts: with code at the signer that returns the ERC-1271 magic value only for a call carrying a 97-byte signature, and the mint price set to zero, mint succeeds: the full longer signature reaches ERC-1271
    {"call": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "data": "0xdb7fd408000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000061111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000beef", "override": {"0xdb2eef68080468c1d7dd7d8256ed46505f066753": {"code": "0x3660e414601157600060005260206000f35b631626ba7e60e01b60005260206000f3"}, "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f": {"stateDiff": {"0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "is": "0x"}
    found: 0x
- [ok] no-stub-reverts: the same call without the signer stub reverts with Invalid signature
    {"call": "0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f", "data": "0xdb7fd408000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000061111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000beef", "override": {"0xea1d771467c3fda796a0a9b7a35cd3cb72d7631f": {"stateDiff": {"0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
