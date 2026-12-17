# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sharkz badge whitelist signer must rotate before moving to real code

Contract: SharkzSoulBadgeV1 0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd · project sharkz-entertainment
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code)

Why this severity: Whitelist mints stop if the signer key's account takes real code; either of two admins can replace the key.

What happens: This soulbound badge lets a Soul token owner mint on a whitelist signature, recovered with ECDSA and compared with one stored signer key. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Minting is turned off at this block.

What the team can do: Replace the whitelist signer with setSigner before that key's account moves to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code) requires that the ECDSA-recovered address equals the stored eip712Signer; setSigner replaces it.

# Sentences of What happens

- what-1: This soulbound badge lets a Soul token owner mint on a whitelist signature, recovered with ECDSA and compared with one stored signer key.  (checks: wl, check, recover, signer)
- what-2: If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Minting is turned off at this block.  (checks: recover, mode, config)

# Other parts and their checks

- evidence-1: checks check, recover, setter
- justification: checks recover, check, setter, admin1, admin2
- action: checks setter, admin1, admin2
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "sharkz-entertainment"}

# The author's checks, as run

- [ok] check: the recovered address must equal the stored signer
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol", "line": 66, "has": "require(eip712Signer == _recoverSigner(_signature), \"EIP712: Invalid Signature\");"}
    found: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol lines 66-66: require(eip712Signer == _recoverSigner(_signature), "EIP712: Invalid Signature");
- [ok] recover: the signature is recovered with ECDSA only
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol", "line": 88, "has": "return digest.recover(_signature);"}
    found: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol lines 88-88: return digest.recover(_signature);
- [ok] setter: an admin replaces the stored signer
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol", "lines": [59, 60], "has": "function setSigner(address _addr) public onlyAdmin {"}
    found: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol lines 59-60: function setSigner(address _addr) public onlyAdmin { eip712Signer = _addr;
- [ok] wl: whitelistMint checks the signature, requires the Soul owner as caller, and mints
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol", "lines": [237, 243], "has": "checkWhitelist(_signature)"}
    found: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol lines 237-243: function whitelistMint(bytes calldata _signature, address soulContract, uint256 soulTokenId) external checkWhitelist(_si
- [ok] mode: minting through whitelistMint needs mintMode above 0
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol", "line": 188, "has": "require(config.mintMode > 0 || skipModeCheck, 'Minting disabled');"}
    found: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol lines 188-188: require(config.mintMode > 0 || skipModeCheck, 'Minting disabled');
- [ok] config: mintMode is 0 (minting disabled); 8 badges minted of 10,000
    {"call": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "fn": "mintConfig()(uint8,uint16,uint40,uint40,uint8,uint128)", "is": [0, 10000, 0, 0, 1, 8]}
    found: 0, 10000, 0, 0, 1, 8
- [ok] signer: the stored whitelist signer at the block
    {"call": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "fn": "eip712Signer()(address)", "is": "0x836909ce423fcc0020092fe7050d992fdf45c37e"}
    found: 0x836909ce423fcc0020092fe7050d992fdf45c37e
- [ok] signer-eoa: the signer account has no code at the block
    {"code": "0x836909ce423fcc0020092fe7050d992fdf45c37e", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-admin: the signer is not an admin
    {"call": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "fn": "isAdmin(address)(bool)", "args": ["0x836909ce423fcc0020092fe7050d992fdf45c37e"], "is": false}
    found: False
- [ok] team: the verified source names Sharkz Entertainment as its creator
    {"source": "0x9064a84548981945da4268547181a1b567bd200b", "file": "contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol", "line": 15, "has": "Creator: Sharkz Entertainment"}
    found: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol lines 15-15: * Creator: Sharkz Entertainment
- [ok] admin1: 0x1ddf55d5... holds the admin role at the block
    {"call": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "fn": "isAdmin(address)(bool)", "args": ["0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b"], "is": true}
    found: True
- [ok] admin2: 0x64f67b9c... holds the admin role at the block
    {"call": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "fn": "isAdmin(address)(bool)", "args": ["0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d"], "is": true}
    found: True
- [ok] admin1-code: the first admin has no code
    {"code": "0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin2-code: the second admin has no code
    {"code": "0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin1-nonce: the first admin has sent 36 transactions
    {"nonce": "0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b", "is": 36}
    found: 36
- [ok] admin2-nonce: the second admin has sent 33 transactions
    {"nonce": "0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d", "is": 33}
    found: 33
- [ok] signer-nonce: the signer account has sent 87 transactions
    {"nonce": "0x836909ce423fcc0020092fe7050d992fdf45c37e", "is": 87}
    found: 87
- [ok] rm-tx: the transaction that removed the deployer as admin succeeded
    {"tx": "0xf1664b03e1580a970317e52783610b933657ac4df2f153f0f18b0bbfb1ab89f3", "to": "0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd", "ok": true}
    found: block 15,911,715, to 0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd, succeeded
