# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CryptoCareMinter minting stops if its minter account takes real code

Contract: CryptoCareMinter 0xa14b7684e69def7005af3a1df99fccb71476cabc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code)

Why this severity: A minter whose account takes real code stops being accepted; the owner can replace the key with updateMinter.

What happens: CryptoCareMinter mints a token when an ECDSA signature recovers the stored minter. The stored minter is unset at the block, so it is dormant; the owner can set one with updateMinter. If the minter's account takes real code, minting stops until it is replaced; an EIP-7702 delegation keeps working.

What the team can do: Use updateMinter to replace any minter key before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code) recovers the signer with ecrecover in mintTo and compares it with the stored minter address.
- The [owner](https://etherscan.io/address/0x9a3a91237b12bac057981f35da514a199502efd2) can call updateMinter to replace the stored minter.
- At the block [minterAddress and tokenContract](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#readContract) both return zero.

# Sentences of What happens

- what-1: CryptoCareMinter mints a token when an ECDSA signature recovers the stored minter.  (checks: mintto, mint-call, ecdsa, compare)
- what-2: The stored minter is unset at the block, so it is dormant; the owner can set one with updateMinter.  (checks: minter, token, paused, rotate, write, owner, owner-code, owner-nonce)
- what-3: If the minter's account takes real code, minting stops until it is replaced; an EIP-7702 delegation keeps working.  (checks: mintto, ecdsa, compare)

# Other parts and their checks

- evidence-1: checks mintto, mint-call, ecdsa, compare
- evidence-2: checks rotate, write, owner, owner-code, owner-nonce
- evidence-3: checks minter, token
- justification: checks ecdsa, compare, rotate, write, owner, owner-code, owner-nonce
- action: checks ecdsa, rotate, write, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: verifyMessage recovers the signer address with ecrecover
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "line": 1072, "has": "address addr = ecrecover(prefixedHash, v, r, s);"}
    found: CryptoCareMinter.sol lines 1072-1072: address addr = ecrecover(prefixedHash, v, r, s);
- [ok] compare: the recovered address is compared with the stored minter
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "line": 1073, "has": "bool verified = (addr == minterAddress);"}
    found: CryptoCareMinter.sol lines 1073-1073: bool verified = (addr == minterAddress);
- [ok] mintto: mintTo requires a signature that verifyMessage accepts
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "line": 972, "has": "require(verifyMessage(keccak256(abi.encodePacked(_to, _tokenURI, _beneficiaryId, _nonce, msg.value)), v, r, s));"}
    found: CryptoCareMinter.sol lines 972-972: require(verifyMessage(keccak256(abi.encodePacked(_to, _tokenURI, _beneficiaryId, _nonce, msg.value)), v, r, s));
- [ok] rotate: updateMinter is onlyOwner and sets the stored minter
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "lines": [1022, 1025], "has": "function updateMinter(address _addr) public onlyOwner {"}
    found: CryptoCareMinter.sol lines 1022-1025: function updateMinter(address _addr) public onlyOwner { require(_addr > 0); minterAddress = _addr; }
- [ok] write: updateMinter writes minterAddress
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "line": 1024, "has": "minterAddress = _addr;"}
    found: CryptoCareMinter.sol lines 1024-1024: minterAddress = _addr;
- [ok] owner: the owner at the block is 0x9a3a91237b12bac057981f35da514a199502efd2
    {"call": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "fn": "owner()(address)", "is": "0x9a3a91237b12bac057981f35da514a199502efd2"}
    found: 0x9a3a91237b12bac057981f35da514a199502efd2
- [ok] owner-code: the owner has no code, so it is an account key
    {"code": "0x9a3a91237b12bac057981f35da514a199502efd2", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 57 transactions, so its key is live
    {"nonce": "0x9a3a91237b12bac057981f35da514a199502efd2", "is": 57}
    found: 57
- [ok] minter: the stored minter is unset at the block
    {"call": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "fn": "minterAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] token: no token contract is set at the block
    {"call": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "fn": "tokenContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] paused: the contract is not paused at the block
    {"call": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "has": "1626ba7e", "absent": true}
    found: absent in 7,660 bytes
- [ok] token-call: a call into the zero token contract reverts
    {"call": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "fn": "tokenOfOwnerByIndex(address,uint256)(uint256)", "args": ["0x9a3a91237b12bac057981f35da514a199502efd2", 0], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] mint-call: mintTo mints the token through tokenContract
    {"source": "0xa14b7684e69def7005af3a1df99fccb71476cabc", "file": "CryptoCareMinter.sol", "line": 975, "has": "CryptoCareToken(tokenContract).mintToken(_to, _tokenURI)"}
    found: CryptoCareMinter.sol lines 975-975: uint256 newTokenId = CryptoCareToken(tokenContract).mintToken(_to, _tokenURI);
