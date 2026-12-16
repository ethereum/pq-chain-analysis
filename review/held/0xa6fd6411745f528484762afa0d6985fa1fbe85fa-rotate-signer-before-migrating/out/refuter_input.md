# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kegari mint signer must rotate its key before its account takes real code

Contract: KegariOnChainV2 0xa6fd6411745f528484762afa0d6985fa1fbe85fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code)

Why this severity: Nothing breaks unless the signer account takes real code; its owner can replace the key first.

What happens: Minting checks an ECDSA signature against the stored key. The signer is the owner, an EIP-7702 account; public mint is closed, but the owner can reopen it and call ownerMint. The owner can replace the key. If it takes real code, recovery returns nothing and minting stops until the key is replaced.

What the team can do: Replace the signer key with setSigner before moving the owner account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) recovers mint signatures with ECDSA and requires the recovered address to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) lets the owner replace the signer key; owner and signer are the same account at the block.
- The signer account holds an [EIP-7702 delegation](https://etherscan.io/address/0xa262d68e71555457227f8e50d110235d71bd6e04) that keeps working; public mint is closed and the owner can reopen it.

# Sentences of What happens

- what-1: Minting checks an ECDSA signature against the stored key.  (checks: mint-verify, ecdsa, compare)
- what-2: The signer is the owner, an EIP-7702 account; public mint is closed, but the owner can reopen it and call ownerMint.  (checks: signer, owner, delegation, mint-open, open-line, reopen, owner-mint, only-owner, owner-nonce)
- what-3: The owner can replace the key.  (checks: set-signer, only-owner, owner, owner-nonce)
- what-4: If it takes real code, recovery returns nothing and minting stops until the key is replaced.  (checks: ecdsa, compare, set-signer)

# Other parts and their checks

- evidence-1: checks ecdsa, compare, mint-verify
- evidence-2: checks set-signer, only-owner, signer, owner
- evidence-3: checks delegation, mint-open, reopen
- justification: checks delegation, ecdsa, compare, set-signer, only-owner, owner, signer
- action: checks set-signer, only-owner, signer, owner, delegation
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint-verify: minting requires the signature check to pass
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 136, "has": "require(_verifySignature(hash, sig), \"!sig\");"}
    found: src/KegariOnChainV2.sol lines 136-136: require(_verifySignature(hash, sig), "!sig");
- [ok] ecdsa: recovery uses ecrecover and the result is compared with signer
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "lines": [165, 178], "has": "address recovered = ecrecover(hash, v, r, s);"}
    found: src/KegariOnChainV2.sol lines 165-178: function _verifySignature(bytes32 hash, bytes memory signature) internal view returns (bool) { require(signature.length 
- [ok] compare: the recovered address must equal the stored signer
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 177, "has": "return recovered == signer;"}
    found: src/KegariOnChainV2.sol lines 177-177: return recovered == signer;
- [ok] set-signer: setSigner lets the owner replace the stored signer
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 182, "has": "function setSigner(address _signer) external onlyOwner { signer = _signer; }"}
    found: src/KegariOnChainV2.sol lines 182-182: function setSigner(address _signer) external onlyOwner { signer = _signer; }
- [ok] only-owner: owner-only functions require msg.sender to be the owner
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 76, "has": "modifier onlyOwner() { require(msg.sender == owner, \"!owner\"); _; }"}
    found: src/KegariOnChainV2.sol lines 76-76: modifier onlyOwner() { require(msg.sender == owner, "!owner"); _; }
- [ok] signer: the stored signer at the block is 0xa262d68e71555457227f8e50d110235d71bd6e04
    {"call": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "fn": "signer()(address)", "is": "0xa262d68e71555457227f8e50d110235d71bd6e04"}
    found: 0xa262d68e71555457227f8e50d110235d71bd6e04
- [ok] owner: the owner at the block is the same address as the signer
    {"call": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "fn": "owner()(address)", "is": "0xa262d68e71555457227f8e50d110235d71bd6e04"}
    found: 0xa262d68e71555457227f8e50d110235d71bd6e04
- [ok] delegation: the signer account holds an EIP-7702 delegation at the block
    {"code": "0xa262d68e71555457227f8e50d110235d71bd6e04", "is": "delegation", "target": "0x3ae1f70cf6da80955936f5599d103fcf62162d10"}
    found: delegation, 23 bytes, delegated to 0x3ae1f70cf6da80955936f5599d103fcf62162d10
- [ok] mint-open: public minting is closed at the block
    {"call": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "fn": "mintOpen()(bool)", "is": false}
    found: False
- [ok] open-line: public mint reverts while mintOpen is false
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 115, "has": "require(mintOpen, \"!open\");"}
    found: src/KegariOnChainV2.sol lines 115-115: require(mintOpen, "!open");
- [ok] reopen: the owner can reopen public minting
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "line": 184, "has": "function openMint() external onlyOwner { mintOpen = true; }"}
    found: src/KegariOnChainV2.sol lines 184-184: function openMint() external onlyOwner { mintOpen = true; }
- [ok] owner-mint: ownerMint is owner-only and mints through the same signature check
    {"source": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "file": "src/KegariOnChainV2.sol", "lines": [89, 104], "has": "_mint(tokenIds[i], to, svgData[i], signatures[i], to);"}
    found: src/KegariOnChainV2.sol lines 89-104: function ownerMint( uint256[] calldata tokenIds, address to, bytes[] calldata svgData, bytes[] calldata signatures ) ext
- [ok] supply: one token is minted at the block
    {"call": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "fn": "totalSupply()(uint256)", "is": 1}
    found: 1
- [ok] token-owner: token 1 is owned by the owner account
    {"call": "0xa6fd6411745f528484762afa0d6985fa1fbe85fa", "fn": "ownerOf(uint256)(address)", "args": [1], "is": "0xa262d68e71555457227f8e50d110235d71bd6e04"}
    found: 0xa262d68e71555457227f8e50d110235d71bd6e04
- [ok] owner-nonce: the owner account has sent transactions and is active
    {"nonce": "0xa262d68e71555457227f8e50d110235d71bd6e04", "is": 70}
    found: 70
