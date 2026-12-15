# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mint signing keys must be replaced before their accounts take real code

Contract: Guardian 0x0fd0e84885558810aa0fd70f41a151df89e9e46f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code)

Why this severity: Signatures are accepted only from two stored keys; an admin-role holder can replace each one.

What happens: Each mint function recovers its signature with ECDSA and requires the stored reserved or whitelist signer. Both signers read as accounts with no code and no sent transactions; the whitelist sale flag reads true. An admin-role holder can replace either key.

What the team can do: Replace each mint signer key with its update function before that key's account takes real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored whitelist signer.
- [reservedMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored reserved signer.

# Sentences of What happens

- what-1: Each mint function recovers its signature with ECDSA and requires the stored reserved or whitelist signer.  (checks: rrec, wrec)
- what-2: Both signers read as accounts with no code and no sent transactions; the whitelist sale flag reads true. An admin-role holder can replace either key.  (checks: rcode, wcode, rnon, wnon, sale, rset, wset)

# Other parts and their checks

- evidence-1: checks wrec
- evidence-2: checks rrec
- justification: checks rrec, wrec, rset, wset
- action: checks rset, wset
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "Guardian"}

# The author's checks, as run

- [ok] name: the contract is named Guardian
    {"source": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "file": "Guardian.sol", "line": 1311, "has": "contract Guardian is AccessControl {"}
    found: Guardian.sol lines 1311-1311: contract Guardian is AccessControl {
- [ok] rrec: reservedMint requires the ECDSA recovery to equal the stored reserved signer
    {"source": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "file": "Guardian.sol", "line": 1399, "has": "_msgHash.recover(_signature) == reservedMintSigner,"}
    found: Guardian.sol lines 1399-1399: _msgHash.recover(_signature) == reservedMintSigner,
- [ok] wrec: whitelistMint requires the ECDSA recovery to equal the stored whitelist signer
    {"source": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "file": "Guardian.sol", "line": 1448, "has": "_msgHash.recover(_signature) == whitelistMintSigner,"}
    found: Guardian.sol lines 1448-1448: _msgHash.recover(_signature) == whitelistMintSigner,
- [ok] rset: updateReservedMintSigner requires the admin role and replaces the reserved signer
    {"source": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "file": "Guardian.sol", "lines": [1472, 1480], "has": "function updateReservedMintSigner(address _signer) public {"}
    found: Guardian.sol lines 1472-1480: function updateReservedMintSigner(address _signer) public { require( hasRole(ADMIN_ROLE, _msgSender()), "Guardian Contra
- [ok] wset: updateWhitelistMintSigner requires the admin role and replaces the whitelist signer
    {"source": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "file": "Guardian.sol", "lines": [1485, 1493], "has": "function updateWhitelistMintSigner(address _signer) public {"}
    found: Guardian.sol lines 1485-1493: function updateWhitelistMintSigner(address _signer) public { require( hasRole(ADMIN_ROLE, _msgSender()), "Guardian Contr
- [ok] rsig: the reserved signer
    {"call": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "fn": "getReservedMintSignerAddress()(address)", "is": "0x43bc83F8dbB2967b2a420541dC61977Ae5C09831"}
    found: 0x43bc83f8dbb2967b2a420541dc61977ae5c09831
- [ok] wsig: the whitelist signer
    {"call": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "fn": "getWhitelistMintSignerAddress()(address)", "is": "0x329B50515c84cf91C60a982C4e6c0495CACc7b90"}
    found: 0x329b50515c84cf91c60a982c4e6c0495cacc7b90
- [ok] rcode: the reserved signer account has no code
    {"code": "0x43bc83f8dbb2967b2a420541dc61977ae5c09831", "is": "empty"}
    found: empty, 0 bytes
- [ok] wcode: the whitelist signer account has no code
    {"code": "0x329b50515c84cf91c60a982c4e6c0495cacc7b90", "is": "empty"}
    found: empty, 0 bytes
- [ok] rnon: the reserved signer account has sent no transaction
    {"nonce": "0x43bc83f8dbb2967b2a420541dc61977ae5c09831", "is": 0}
    found: 0
- [ok] wnon: the whitelist signer account has sent no transaction
    {"nonce": "0x329b50515c84cf91c60a982c4e6c0495cacc7b90", "is": 0}
    found: 0
- [ok] sale: the whitelist sale flag reads true
    {"call": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "fn": "getIsWhitelistSaleActive()(bool)", "is": "true"}
    found: True
- [ok] wmin: the whitelist minted count
    {"call": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "fn": "getWhitelistMintedSupply()(uint256)", "is": "164"}
    found: 164
- [ok] wcap: the whitelist supply cap
    {"call": "0x0fd0e84885558810aa0fd70f41a151df89e9e46f", "fn": "getTotalWhitelistSupply()(uint256)", "is": "989"}
    found: 989
