# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT whitelist mint stops if its signing key's account takes real code

Contract: HannahGrey 0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code)

Why this severity: Breaks only if the signing key's account takes real code; the owner can set a new key first.

What happens: This NFT's whitelist mint is open, with 22 of 500 tokens minted, and accepts a minter only with an ECDSA signature from one stored signing key. If that key's account takes real code, whitelist mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Set a new signing key with setSigningAddress before the current key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code) recovers the whitelist signature with ECDSA and requires it to equal the stored signing key.
- Only the [owner](https://etherscan.io/address/0xb77973fb8fdc505a9099eb5c13590be6144e9c22), an account without code, can replace the key with setSigningAddress.

# Sentences of What happens

- what-1: This NFT's whitelist mint is open, with 22 of 500 tokens minted, and accepts a minter only with an ECDSA signature from one stored signing key.  (checks: wl-active, minted, max, ecdsa, wl-mint, key, key-eoa)
- what-2: If that key's account takes real code, whitelist mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.  (checks: ecdsa, setter, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, wl-mint
- evidence-2: checks setter, owner, owner-eoa
- justification: checks ecdsa, setter, owner, owner-eoa
- action: checks setter, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the whitelist signature is recovered with ECDSA and must equal the stored signing key
    {"source": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "file": "contracts/mason/utils/EIP712Common.sol", "lines": [132, 133], "has": "if(recoveredAddress != signingKey) revert InvalidSignature();"}
    found: contracts/mason/utils/EIP712Common.sol lines 132-133: address recoveredAddress = digest.recover(signature); if(recoveredAddress != signingKey) revert InvalidSignature();
- [ok] wl-mint: whitelistMint requires the signature check and an active whitelist
    {"source": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "file": "contracts/hannah_grey.sol", "line": 47, "has": "function whitelistMint(uint256 _count, bytes calldata _signature) external requiresWhitelist(_signature) noContracts requireActiveWhitelist{"}
    found: contracts/hannah_grey.sol lines 47-47: function whitelistMint(uint256 _count, bytes calldata _signature) external requiresWhitelist(_signature) noContracts req
- [ok] setter: the owner alone replaces the signing key
    {"source": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "file": "contracts/mason/utils/EIP712Common.sol", "lines": [79, 81], "has": "function setSigningAddress(address newSigningKey) public onlyOwner {"}
    found: contracts/mason/utils/EIP712Common.sol lines 79-81: function setSigningAddress(address newSigningKey) public onlyOwner { signingKey = newSigningKey; }
- [ok] owner: the owner that can set the signing key
    {"call": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "fn": "owner()(address)", "is": "0xb77973fb8fdc505a9099eb5c13590be6144e9c22"}
    found: 0xb77973fb8fdc505a9099eb5c13590be6144e9c22
- [ok] owner-eoa: the owner is an account without code
    {"code": "0xb77973fb8fdc505a9099eb5c13590be6144e9c22", "is": "empty"}
    found: empty, 0 bytes
- [ok] key: the stored signing key is set
    {"storage": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "slot": "0x9", "is": "0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4"}
    found: 0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4
- [ok] key-eoa: the signing key's account has no code at the block
    {"code": "0xd05f9d82c76076d0af50d14ad7273984d25fa9e4", "is": "empty"}
    found: empty, 0 bytes
- [ok] wl-active: the whitelist mint is open
    {"call": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "fn": "whitelistIsActive()(bool)", "is": true}
    found: True
- [ok] minted: 22 tokens are minted
    {"call": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "fn": "totalSupply()(uint256)", "is": 22}
    found: 22
- [ok] max: the supply cap is 500
    {"call": "0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c", "fn": "MAX_SUPPLY()(uint256)", "is": 500}
    found: 500
