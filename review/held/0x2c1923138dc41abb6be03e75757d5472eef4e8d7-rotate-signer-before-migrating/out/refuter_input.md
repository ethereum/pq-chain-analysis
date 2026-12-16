# The author proposes: not-affected

The signature check in this contract is in signedMint, which calls OpenZeppelin's SignatureChecker.isValidSignatureNow with the stored mintSigner (Minter.sol lines 176-180). That helper first tries ECDSA recovery and accepts the stored signer address; when the recovery does not return it, it calls the signer account itself with IERC1271.isValidSignature and the full signature bytes (SignatureChecker.sol lines 25-33). Under EIP-8151 a signer whose account takes real code makes ecrecover return nothing, so the check falls through to that ERC-1271 call and asks the signer's account; an EIP-7702 delegation still recovers through ecrecover. The contract therefore does not refuse a signer key whose account takes real code: it asks that account through ERC-1271, so the stored key does not have to be rotated before the signer migrates. At the block the stored signer is 0x70C0Fc823F2D03Ba7200D8b1FBD07b4EC215BA45, an account with no code; the signed mint is switched off (signedMintIsActive() is false) and the token's totalMinted() equals its maxSupply() (10,000).

# The author's checks, as run

- [ok] signedmint: signedMint checks the signature with OpenZeppelin's SignatureChecker against the stored mintSigner
    {"source": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "file": "src/Minter.sol", "lines": [176, 180], "has": "SignatureChecker.isValidSignatureNow( mintSigner, hashTransaction(msg.sender, maxPermitted), signature );"}
    found: src/Minter.sol lines 176-180: bool signatureIsValid = SignatureChecker.isValidSignatureNow( mintSigner, hashTransaction(msg.sender, maxPermitted), sig
- [ok] tryrecover: the helper first tries ECDSA recovery and accepts only the stored signer address
    {"source": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [25, 28], "has": "ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoError && recovered == signer) { return true; }"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 25-28: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoErr
- [ok] erc1271: when ECDSA does not return the signer, the helper calls the signer account through ERC-1271 with the full signature
    {"source": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [30, 33], "has": "signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature) );"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 30-33: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash
- [ok] erc1271-selector: the deployed runtime code holds the ERC-1271 isValidSignature selector
    {"bytecode": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "has": "1626ba7e"}
    found: present in 17,699 bytes
- [ok] mintsigner: the stored signer key at the block
    {"call": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "fn": "mintSigner()(address)", "is": "0x70C0Fc823F2D03Ba7200D8b1FBD07b4EC215BA45"}
    found: 0x70c0fc823f2d03ba7200d8b1fbd07b4ec215ba45
- [ok] signer-code: the stored signer has no code at the block
    {"code": "0x70C0Fc823F2D03Ba7200D8b1FBD07b4EC215BA45", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: the stored signer is replaceable by the admin through setMintSigner
    {"source": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "file": "src/Minter.sol", "lines": [127, 129], "has": "function setMintSigner(address signer) public onlyAdmin { mintSigner = signer; }"}
    found: src/Minter.sol lines 127-129: function setMintSigner(address signer) public onlyAdmin { mintSigner = signer; }
- [ok] token: the token this minter mints at the block
    {"call": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "fn": "tokenContract()(address)", "is": "0x645670Add376F19c3D2C9bdD62dD4190c8FaD988"}
    found: 0x645670add376f19c3d2c9bdd62dd4190c8fad988
- [ok] signedstate: the signed mint is switched off at the block
    {"call": "0x2c1923138dc41abb6be03e75757d5472eef4e8d7", "fn": "signedMintIsActive()(bool)", "is": false}
    found: False
- [ok] totalminted: the token has minted 10,000 tokens at the block
    {"call": "0x645670Add376F19c3D2C9bdD62dD4190c8FaD988", "fn": "totalMinted()(uint256)", "is": 10000}
    found: 10000
- [ok] maxsupply: the token's maximum supply is 10,000 at the block
    {"call": "0x645670Add376F19c3D2C9bdD62dD4190c8FaD988", "fn": "maxSupply()(uint256)", "is": 10000}
    found: 10000
