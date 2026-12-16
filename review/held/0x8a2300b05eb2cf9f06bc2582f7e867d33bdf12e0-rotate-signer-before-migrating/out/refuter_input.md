# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Whitelist minting stops if the signer moves its account to real code

Contract: RandyTheRugger 0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code)

Why this severity: Nothing breaks unless the whitelist signer's account takes real code, and the owner can replace the key first.

What happens: RandyTheRugger's randyMint requires an ECDSA signature recovering to the stored whitelist key. The key is set and minting is open; the owner can replace it with setWhitelistSigningAddress. If the key's account takes real code, randyMint reverts until a new key is set; a 7702 delegation still works.

What the team can do: Replace the whitelist signing key with setWhitelistSigningAddress before that key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) recovers each randyMint signature with ECDSA and requires the result to equal the stored whitelist key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) replaces the key and only the [owner](https://etherscan.io/address/0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4) can call it; the owner is an account with no code.
- The stored key is [0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3](https://etherscan.io/address/0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3), an account with no code; four tokens exist and none is paused.

# Sentences of What happens

- what-1: RandyTheRugger's randyMint requires an ECDSA signature recovering to the stored whitelist key.  (checks: mint, recover, compare, ecrecover)
- what-2: The key is set and minting is open; the owner can replace it with setWhitelistSigningAddress.  (checks: key, signer-code, tokens-len, token-id-1, token-id-2, token-id-3, token-id-4, token-flags-1, token-flags-2, token-flags-3, token-flags-4, setter, owner, owner-code)
- what-3: If the key's account takes real code, randyMint reverts until a new key is set; a 7702 delegation still works.  (checks: recover, compare, ecrecover, setter, owner, owner-code)

# Other parts and their checks

- evidence-1: checks mint, recover, compare, ecrecover
- evidence-2: checks setter, owner, owner-code, owner-nonce
- evidence-3: checks key, signer-code, tokens-len, token-id-1, token-id-2, token-id-3, token-id-4, token-flags-1, token-flags-2, token-flags-3, token-flags-4
- justification: checks recover, compare, key, setter, owner, owner-code
- action: checks setter, owner, owner-code, key
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each randyMint signature is recovered with the ECDSA library
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 599, "has": "address recoveredAddress = digest.recover(signature);"}
    found: RandyTheRugger.sol lines 599-599: address recoveredAddress = digest.recover(signature);
- [ok] compare: the recovered address must equal the stored whitelist signing key
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 600, "has": "require(recoveredAddress == whitelistSigningKey, \"Invalid Signature\");"}
    found: RandyTheRugger.sol lines 600-600: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
- [ok] mint: randyMint is the public mint and requires the whitelist signature
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 1757, "has": "function randyMint(uint _tokenId, bytes calldata _signature) public payable randyWatch requiresWhitelist(_signature){"}
    found: RandyTheRugger.sol lines 1757-1757: function randyMint(uint _tokenId, bytes calldata _signature) public payable randyWatch requiresWhitelist(_signature){
- [ok] ecrecover: the ECDSA library calls the ecrecover precompile
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 271, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: RandyTheRugger.sol lines 271-271: address signer = ecrecover(hash, v, r, s);
- [ok] setter: only the owner can replace the stored whitelist signing key
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "lines": [579, 580], "has": "function setWhitelistSigningAddress(address newSigningKey) public onlyOwner"}
    found: RandyTheRugger.sol lines 579-580: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner { whitelistSigningKey = newSigningKey;
- [ok] key-decl: the whitelist signing key is kept in contract storage
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 545, "has": "address whitelistSigningKey = address(0);"}
    found: RandyTheRugger.sol lines 545-545: address whitelistSigningKey = address(0);
- [ok] adminmint: the only other mint function is owner-only
    {"source": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "file": "RandyTheRugger.sol", "line": 1748, "has": "function adminMint(address[] calldata _receivers, uint _tokenId) public onlyOwner {"}
    found: RandyTheRugger.sol lines 1748-1748: function adminMint(address[] calldata _receivers, uint _tokenId) public onlyOwner {
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "has": "1626ba7e", "absent": true}
    found: absent in 14,976 bytes
- [ok] owner: the owner at the block is 0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4
    {"call": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "fn": "owner()(address)", "is": "0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4"}
    found: 0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4
- [ok] owner-code: the owner account has no code
    {"code": "0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent 50 transactions
    {"nonce": "0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4", "is": 50}
    found: 50
- [ok] owner-slot: storage slot 3 holds the owner, fixing the layout before slot 4
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0x3", "is": "0x0000000000000000000000002621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4"}
    found: 0x0000000000000000000000002621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4
- [ok] domain: DOMAIN_SEPARATOR returns the value stored at slot 5
    {"call": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8"}
    found: 0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8
- [ok] domain-slot: storage slot 5 holds DOMAIN_SEPARATOR, fixing the layout after slot 4
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0x5", "is": "0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8"}
    found: 0x6215afa9293aa28e1f840ac5d9d2f8e303a34d2497610237ec7cb60053da0ca8
- [ok] key: the stored whitelist signing key at the block is 0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0x4", "is": "0x00000000000000000000000057e288f3d3d4d91bd428b64f9b9917e60f2d2fc3"}
    found: 0x00000000000000000000000057e288f3d3d4d91bd428b64f9b9917e60f2d2fc3
- [ok] signer-code: the whitelist signing key's account has no code
    {"code": "0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3", "is": "empty"}
    found: empty, 0 bytes
- [ok] tokens-len: randyTokens holds four token ids
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xc", "is": 4}
    found: 0x0000000000000000000000000000000000000000000000000000000000000004
- [ok] token-id-1: randyTokens holds token id 1 at index 0
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c7", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] token-id-2: randyTokens holds token id 2 at index 1
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c8", "is": 2}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] token-id-3: randyTokens holds token id 3 at index 2
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c9", "is": 3}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] token-id-4: randyTokens holds token id 4 at index 3
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8ca", "is": 4}
    found: 0x0000000000000000000000000000000000000000000000000000000000000004
- [ok] token-flags-1: token 1 is validated and not paused (low bytes 0x01)
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c7", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] token-flags-2: token 2 is validated and not paused (low bytes 0x01)
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc24b", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] token-flags-3: token 3 is validated and not paused (low bytes 0x01)
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0x26b4a10d0f0b04925c23bd4480ee147c916e5e87a7d68206a533dad160ac81e4", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] token-flags-4: token 4 is validated and not paused (low bytes 0x01)
    {"storage": "0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0", "slot": "0xafafe8948a4ed9d478b1e9a5780b119b5edd00ea7d07bc35bef7c814824eb94d", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
