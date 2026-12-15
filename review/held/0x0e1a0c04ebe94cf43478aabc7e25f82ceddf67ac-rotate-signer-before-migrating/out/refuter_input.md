# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sharkz badge whitelist signer must rotate its key before moving to real code

Contract: SharkzSoulBadge 0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac · project sharkz-entertainment
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code)

Why this severity: Breaks only if the signer moves to real code; an admin can replace the signer, and minting is off today.

What happens: Holders mint this Sharkz badge with whitelistMint when the stored signer has signed for them with ECDSA. Minting is off at this block; an admin can turn it on and replace the signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

What the team can do: Replace the signer with setSigner before its account moves to real code, and before minting is turned back on.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) mints only when the signature recovers to the stored signer; minting is off at this block.
- [setSigner](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) lets any admin replace the signer; an admin account without code is listed at this block.

# Sentences of What happens

- what-1: Holders mint this Sharkz badge with whitelistMint when the stored signer has signed for them with ECDSA.  (checks: mint, whitelist, recover, signer)
- what-2: Minting is off at this block; an admin can turn it on and replace the signer.  (checks: mintmode, runmint, setmode, setsigner, admin)
- what-3: If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.  (checks: whitelist, recover, signercode)

# Other parts and their checks

- evidence-1: checks mint, whitelist, recover, mintmode, runmint
- evidence-2: checks setsigner, admin, admincode
- justification: checks whitelist, signercode, setsigner, admin, mintmode, runmint
- action: checks setsigner, admin, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "sharkz-entertainment"}

# The author's checks, as run

- [ok] whitelist: the whitelist check requires the recovered address to equal the stored signer
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/lib/712/EIP712Whitelist.sol", "line": 62, "has": "require(eip712Signer == _recoverSigner(_signature), \"EIP712: Invalid Signature\");"}
    found: contracts/lib/712/EIP712Whitelist.sol lines 62-62: require(eip712Signer == _recoverSigner(_signature), "EIP712: Invalid Signature");
- [ok] recover: the signer is recovered with ECDSA
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/lib/712/EIP712Whitelist.sol", "line": 85, "has": "return digest.recover(_signature);"}
    found: contracts/lib/712/EIP712Whitelist.sol lines 85-85: return digest.recover(_signature);
- [ok] mint: whitelistMint mints after the whitelist signature check
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/sharkz/SharkzSoulBadge.sol", "lines": [211, 217], "has": "checkWhitelist(_signature)"}
    found: contracts/sharkz/SharkzSoulBadge.sol lines 211-217: function whitelistMint(bytes calldata _signature, address soulContract, uint256 soulTokenId) external checkWhitelist(_si
- [ok] runmint: minting requires a mint mode above zero
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/sharkz/SharkzSoulBadge.sol", "line": 166, "has": "require(mintMode > 0, 'Minting disabled');"}
    found: contracts/sharkz/SharkzSoulBadge.sol lines 166-166: require(mintMode > 0, 'Minting disabled');
- [ok] mintmode: minting is disabled at the block
    {"call": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "fn": "mintMode()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] setmode: an admin can change the mint mode
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/sharkz/SharkzSoulBadge.sol", "line": 134, "has": "function setMintMode(uint256 _mode) external virtual onlyAdmin"}
    found: contracts/sharkz/SharkzSoulBadge.sol lines 134-134: function setMintMode(uint256 _mode) external virtual onlyAdmin {
- [ok] setsigner: an admin can replace the stored signer
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/lib/712/EIP712Whitelist.sol", "lines": [55, 56], "has": "function setSigner(address _addr) public onlyAdmin {"}
    found: contracts/lib/712/EIP712Whitelist.sol lines 55-56: function setSigner(address _addr) public onlyAdmin { eip712Signer = _addr;
- [ok] admin: 0x1ddf55d5... is an admin at the block
    {"call": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "fn": "isAdmin(address)(bool)", "args": ["0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b"], "is": "true"}
    found: True
- [ok] admincode: the admin is an account without code
    {"code": "0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer: the stored signer is set at the block
    {"call": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "fn": "eip712Signer()(address)", "args": [], "is": "0x836909ce423fcc0020092fe7050d992fdf45c37e"}
    found: 0x836909ce423fcc0020092fe7050d992fdf45c37e
- [ok] signercode: the signer account has no code at the block
    {"code": "0x836909ce423fcc0020092fe7050d992fdf45c37e", "is": "empty"}
    found: empty, 0 bytes
- [ok] team: the verified source names Sharkz Entertainment as creator
    {"source": "0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac", "file": "contracts/sharkz/SharkzSoulBadge.sol", "line": 15, "has": "Creator: Sharkz Entertainment"}
    found: contracts/sharkz/SharkzSoulBadge.sol lines 15-15: * Creator: Sharkz Entertainment
