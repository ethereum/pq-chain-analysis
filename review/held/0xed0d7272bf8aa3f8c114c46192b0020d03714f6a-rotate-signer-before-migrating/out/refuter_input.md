# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SandStorm minting stops if its owner's account takes real code

Contract: SandStorm 0xed0d7272bf8aa3f8c114c46192b0020d03714f6a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code)

Why this severity: Minting works until the owner's account takes real code; the owner can hand ownership to another key first.

What happens: SandStorm is an ERC-1155 collection where anyone mints a new token with a signature from the contract's owner, checked with ECDSA. If the owner's account takes real code, every mint fails; an EIP-7702 delegation keeps working. 66 tokens have been minted.

What the team can do: Transfer ownership with transferOwnership to a key that keeps signing before moving the owner's account to real code.

Evidence:
- [verifySign](https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code) requires the ECDSA-recovered address to equal the stored owner; mint calls it with no other path.
- The [owner](https://etherscan.io/address/0x25a40857ceddf982d419a3b15615206d8ebb3bbc) is an account without code and can pass ownership to another address with transferOwnership.

# Sentences of What happens

- what-1: SandStorm is an ERC-1155 collection where anyone mints a new token with a signature from the contract's owner, checked with ECDSA.  (checks: mint, ecdsa)
- what-2: If the owner's account takes real code, every mint fails; an EIP-7702 delegation keeps working.  (checks: ecdsa)
- what-3: 66 tokens have been minted.  (checks: minted)

# Other parts and their checks

- evidence-1: checks ecdsa, mint
- evidence-2: checks owner, ownercode, rotate
- justification: checks ecdsa, rotate, owner
- action: checks rotate, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: verifySign requires the ECDSA-recovered address to equal the stored owner
    {"source": "0xed0d7272bf8aa3f8c114c46192b0020d03714f6a", "file": "SandStorm.sol", "line": 890, "has": "require(owner == ecrecover("}
    found: SandStorm.sol lines 890-890: require(owner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s
- [ok] mint: mint, open to any caller, calls verifySign before minting
    {"source": "0xed0d7272bf8aa3f8c114c46192b0020d03714f6a", "file": "SandStorm.sol", "lines": [893, 899], "has": "verifySign(uri, _msgSender(), sign);"}
    found: SandStorm.sol lines 893-899: function mint(string memory uri, uint256 supply, uint256 fee, Sign memory sign) external { require(!usedNonce[sign.nonce
- [ok] rotate: the owner can replace itself with any non-zero address by a direct call
    {"source": "0xed0d7272bf8aa3f8c114c46192b0020d03714f6a", "file": "SandStorm.sol", "lines": [873, 878], "has": "function transferOwnership(address newOwner) external onlyOwner"}
    found: SandStorm.sol lines 873-878: function transferOwnership(address newOwner) external onlyOwner returns(bool){ require(newOwner != address(0), "Ownable:
- [ok] owner: the owner whose signature mint checks
    {"call": "0xed0d7272bf8aa3f8c114c46192b0020d03714f6a", "fn": "owner()(address)", "is": "0x25a40857ceddf982d419a3b15615206d8ebb3bbc"}
    found: 0x25a40857ceddf982d419a3b15615206d8ebb3bbc
- [ok] ownercode: the owner account has no code at the block
    {"code": "0x25a40857ceddf982d419a3b15615206d8ebb3bbc", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner key has sent 15 transactions, so it is live
    {"nonce": "0x25a40857ceddf982d419a3b15615206d8ebb3bbc", "is": 15}
    found: 15
- [ok] minted: newItemId is 67, so 66 tokens were minted
    {"storage": "0xed0d7272bf8aa3f8c114c46192b0020d03714f6a", "slot": 11, "is": "0x0000000000000000000000000000000000000000000000000000000000000043"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000043
