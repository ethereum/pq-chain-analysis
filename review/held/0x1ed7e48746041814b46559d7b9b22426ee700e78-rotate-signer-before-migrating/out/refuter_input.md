# The author proposes: not-affected

The mint checks the cosigner's signature with OpenZeppelin SignatureChecker.isValidSignatureNow (line 1404): when ECDSA recovery does not return the cosigner (line 1071), it asks the cosigner through ERC-1271 isValidSignature (lines 1072, 1088). A cosigner whose account takes real code still signs through ERC-1271, so EIP-8151 does not lock it out and no rotation is needed first. At the block the cosigner is a plain account (no code) and the sale windows ended in May 2024; the owner can reopen them, but the ERC-1271 fallback holds either way.

# The author's checks, as run

- [ok] match: the signed sales check the stored cosigner with SignatureChecker.isValidSignatureNow
    {"source": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "file": "SpecialTier1ExploringShipMint.sol", "line": 1404, "has": "return SignatureChecker.isValidSignatureNow(cosigner, hash, signature);"}
    found: SpecialTier1ExploringShipMint.sol lines 1404-1404: return SignatureChecker.isValidSignatureNow(cosigner, hash, signature);
- [ok] ecdsa: the ECDSA branch counts only when recovery succeeds and returns the cosigner; otherwise evaluation continues
    {"source": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "file": "SpecialTier1ExploringShipMint.sol", "line": 1071, "has": "(error == ECDSA.RecoverError.NoError && recovered == signer) ||"}
    found: SpecialTier1ExploringShipMint.sol lines 1071-1071: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
- [ok] fallback: when ECDSA does not match, the cosigner is asked through ERC-1271
    {"source": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "file": "SpecialTier1ExploringShipMint.sol", "line": 1072, "has": "isValidERC1271SignatureNow(signer, hash, signature);"}
    found: SpecialTier1ExploringShipMint.sol lines 1072-1072: isValidERC1271SignatureNow(signer, hash, signature);
- [ok] erc1271: the fallback calls isValidSignature(bytes32,bytes) on the cosigner account
    {"source": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "file": "SpecialTier1ExploringShipMint.sol", "line": 1088, "has": "abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)"}
    found: SpecialTier1ExploringShipMint.sol lines 1088-1088: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
- [ok] cosigner: the stored cosigner at the block
    {"call": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "fn": "cosigner()(address)", "args": [], "is": "0xF9f477d9B8E772aE5138d91D7d7B88a05d62E62E"}
    found: 0xf9f477d9b8e772ae5138d91d7d7b88a05d62e62e
- [ok] cosigner-code: the cosigner account has no code at the block
    {"code": "0xf9f477d9b8e772ae5138d91d7d7b88a05d62e62e", "is": "empty"}
    found: empty, 0 bytes
- [ok] times: the GTD, backup and public windows all ended by 2024-05-20 (unix 1716235200)
    {"call": "0x1ed7e48746041814b46559d7b9b22426ee700e78", "fn": "mintTime()(uint64,uint64,uint64,uint64)", "args": [], "is": ["1716213600", "1716220800", "1716228000", "1716235200"]}
    found: 1716213600, 1716220800, 1716228000, 1716235200
