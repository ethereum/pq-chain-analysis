# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
collectibleds minting stops once the owner's account takes real code

Contract: collectibleds 0x2bf3a72ce029412f24145238f8cedfe5d46e0354
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code)

Why this severity: Works until the owner's account takes real code; the owner can transfer ownership to a new key first.

What happens: Minting needs the owner's ECDSA signature over the token URI, caller and nonce. The owner has no code and can transfer ownership to a new key. Once the owner's account takes real code, its signatures stop recovering and minting fails until the key is replaced; an EIP-7702 delegation still works.

What the team can do: Transfer ownership to a new key before moving the owner's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code) recovers the signer with ECDSA and requires it to equal the stored owner before minting to the caller.
- [The owner](https://etherscan.io/address/0xda49994e683cc25b5a7c1f82ac3ede10b74f2798) is an account with no code and can call `transferOwnership` to replace itself.
- [The contract](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354) has minted one collectible; further mints need the owner's signature.

# Sentences of What happens

- what-1: Minting needs the owner's ECDSA signature over the token URI, caller and nonce.  (checks: verify-hash, verify-owner, create)
- what-2: The owner has no code and can transfer ownership to a new key.  (checks: owner, owner-code, owner-nonce, transfer, onlyowner)
- what-3: Once the owner's account takes real code, its signatures stop recovering and minting fails until the key is replaced; an EIP-7702 delegation still works.  (checks: verify-owner, create, transfer, bad-sig)

# Other parts and their checks

- evidence-1: checks verify-owner, create
- evidence-2: checks owner, owner-code, owner-nonce, transfer, onlyowner
- evidence-3: checks supply, create, verify-owner
- justification: checks verify-owner, transfer, owner-code
- action: checks transfer, onlyowner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] owner: the stored owner at the block is 0xda49994e683cc25b5a7c1f82ac3ede10b74f2798
    {"call": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "fn": "owner()(address)", "is": "0xda49994e683cc25b5a7c1f82ac3ede10b74f2798"}
    found: 0xda49994e683cc25b5a7c1f82ac3ede10b74f2798
- [ok] owner-code: the owner account holds no code at the block
    {"code": "0xda49994e683cc25b5a7c1f82ac3ede10b74f2798", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions, so it is an externally owned account
    {"nonce": "0xda49994e683cc25b5a7c1f82ac3ede10b74f2798", "min": 1}
    found: 13
- [ok] verify-hash: the signed hash covers this contract, the caller, the token URI and a nonce
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [889, 890], "has": "bytes32 hash = keccak256(abi.encodePacked(this, caller, tokenURI, sign.nonce));"}
    found: collectibleds.sol lines 889-890: function verifySign(string memory tokenURI, address caller, Sign memory sign) internal view { bytes32 hash = keccak256(a
- [ok] verify-owner: the recovered signer must equal the stored owner, or the call reverts
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "line": 891, "has": "require(owner == ecrecover("}
    found: collectibleds.sol lines 891-891: require(owner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s
- [ok] create: createCollectible verifies the owner's signature with the caller and token URI, then mints to the caller
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [903, 908], "has": "function createCollectible(string memory tokenURI, uint256 fee, Sign memory sign) public returns (uint256) { require(!usedNonce[sign.nonce],\"Nonce : Invalid Nonce\"); usedNonce[sign.nonce] = true; uint256 newItemId = tokenCounter; verifySign(tokenURI, msg.sender, sign); _safeMint(msg.sender, newItemId, fee);"}
    found: collectibleds.sol lines 903-908: function createCollectible(string memory tokenURI, uint256 fee, Sign memory sign) public returns (uint256) { require(!us
- [ok] transfer: transferOwnership replaces the stored owner with a new non-zero address
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [882, 887], "has": "function transferOwnership(address newOwner) public onlyOwner returns(bool){ require(newOwner != address(0), \"Ownable: new owner is the zero address\"); emit OwnershipTransferred(owner,newOwner); owner = newOwner; return true; }"}
    found: collectibleds.sol lines 882-887: function transferOwnership(address newOwner) public onlyOwner returns(bool){ require(newOwner != address(0), "Ownable: n
- [ok] onlyowner: owner-only functions require the caller to be the stored owner
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [877, 880], "has": "require(owner == msg.sender, \"Ownable: caller is not the owner\");"}
    found: collectibleds.sol lines 877-880: modifier onlyOwner() { require(owner == msg.sender, "Ownable: caller is not the owner"); _; }
- [ok] supply: one collectible exists at the block
    {"call": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "fn": "totalSupply()(uint256)", "is": 1}
    found: 1
- [ok] bad-sig: a call with a zero signature reverts with Owner sign verification failed
    {"call": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "fn": "createCollectible(string,uint256,(uint8,bytes32,bytes32,uint256))(uint256)", "args": ["", 0, [27, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", 999999]], "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Owner sign verification failed"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e4f)
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"selector": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] transfer-from: transferFrom requires the caller to be the token's owner or an approved operator
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [701, 705], "has": "require(_isApprovedOrOwner(_msgSender(), tokenId), \"ERC721: transfer caller is not owner nor approved\");"}
    found: collectibleds.sol lines 701-705: function transferFrom(address from, address to, uint256 tokenId) public virtual override { require(_isApprovedOrOwner(_m
- [ok] approved-or-owner: moving a minted collectible needs the token's owner or an approved operator, not the contract owner
    {"source": "0x2bf3a72ce029412f24145238f8cedfe5d46e0354", "file": "collectibleds.sol", "lines": [741, 745], "has": "return (spender == owner || getApproved(tokenId) == spender || ERC721.isApprovedForAll(owner, spender));"}
    found: collectibleds.sol lines 741-745: function _isApprovedOrOwner(address spender, uint256 tokenId) internal view virtual returns (bool) { require(_exists(tok
