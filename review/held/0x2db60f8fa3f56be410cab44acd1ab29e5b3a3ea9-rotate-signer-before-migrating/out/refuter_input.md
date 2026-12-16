# The author proposes: not-affected

This clone (vault NFT 324) checks a signature in isValidSignature against the NFT's approved strategy. It runs ecrecover only when that strategy has no code at all (lines 174-176); a strategy with code, real or an EIP-7702 delegation, is asked through ERC-1271 instead (lines 163-173). So a recovery only happens for an account with no code, which EIP-8151 leaves unchanged, and a strategy that moves to real code is asked through ERC-1271. ecrecover is the Solidity builtin with no fixed gas (CommonLibrary line 156). At block 26,438,999 the approved strategy 0xb609…6579 is a contract without the trusted-strategy permission, so the function returns 0xffffffff before any recovery.

# The author's checks, as run

- [ok] sizebranch: a strategy with code is asked through ERC-1271 and never recovered
    {"source": "0x911938dac57d0c0f91aececf4bd534bdc7ba436d", "file": "contracts/vaults/IntegrationVault.sol", "lines": [163, 173], "has": "return IERC1271(strategy).isValidSignature(_hash, _signature);"}
    found: contracts/vaults/IntegrationVault.sol lines 163-173: uint32 size; assembly { size := extcodesize(strategy) } if (size > 0) { if (IERC165(strategy).supportsInterface(type(IER
- [ok] recover: the recovery runs only after the code-size branch, for a strategy without code
    {"source": "0x911938dac57d0c0f91aececf4bd534bdc7ba436d", "file": "contracts/vaults/IntegrationVault.sol", "lines": [174, 176], "has": "if (CommonLibrary.recoverSigner(_hash, _signature) == strategy) {"}
    found: contracts/vaults/IntegrationVault.sol lines 174-176: if (CommonLibrary.recoverSigner(_hash, _signature) == strategy) { return 0x1626ba7e; }
- [ok] builtin: the recovery is the Solidity builtin, with no fixed gas
    {"source": "0x911938dac57d0c0f91aececf4bd534bdc7ba436d", "file": "contracts/libraries/CommonLibrary.sol", "line": 156, "has": "return ecrecover(_ethSignedMessageHash, v, r, s);"}
    found: contracts/libraries/CommonLibrary.sol lines 156-156: return ecrecover(_ethSignedMessageHash, v, r, s);
- [ok] params: the vault's governance names the protocol governance and the vault registry read here
    {"call": "0x0810b657477d1577d7f7070481a4ef67569b8cb6", "fn": "internalParams()((address,address,address))", "is": ["0xdc9c17662133fb865e7ba3198b67c53a617b2153", "0xfd23f971696576331fcf96f80a20b4d3b31ca5b2", "0x911938dac57d0c0f91aececf4bd534bdc7ba436d"]}
    found: ('0xdc9c17662133fb865e7ba3198b67c53a617b2153', '0xfd23f971696576331fcf96f80a20b4d3b31ca5b2', '0x911938dac57d0c0f91aececf4bd534bdc7ba436d')
- [ok] gov: this clone's vault governance
    {"call": "0x2db60f8fa3f56be410cab44acd1ab29e5b3a3ea9", "fn": "vaultGovernance()(address)", "is": "0x0810b657477D1577D7F7070481A4ef67569b8Cb6"}
    found: 0x0810b657477d1577d7f7070481a4ef67569b8cb6
- [ok] nft: this clone is initialized as vault NFT 324
    {"call": "0x2db60f8fa3f56be410cab44acd1ab29e5b3a3ea9", "fn": "nft()(uint256)", "is": "324"}
    found: 324
- [ok] approved: the vault registry's approved address (the strategy) for NFT 324
    {"call": "0xfd23f971696576331fcf96f80a20b4d3b31ca5b2", "fn": "getApproved(uint256)(address)", "args": ["324"], "is": "0xb609e3d1bE7bD6ee25853AaF8B4e3974d76B6579"}
    found: 0xb609e3d1be7bd6ee25853aaf8b4e3974d76b6579
- [ok] strategycode: the approved strategy is a contract, so the code-size branch applies
    {"code": "0xb609e3d1be7bd6ee25853aaf8b4e3974d76b6579", "is": "contract"}
    found: contract, 2,124 bytes
- [ok] noperm: the strategy lacks the trusted-strategy permission (id 6) in protocol governance
    {"call": "0xdc9c17662133fb865e7ba3198b67c53a617b2153", "fn": "hasPermission(address,uint8)(bool)", "args": ["0xb609e3d1bE7bD6ee25853AaF8B4e3974d76B6579", "6"], "is": "false"}
    found: False
- [ok] ivs: the vault rejects a signature at the block
    {"call": "0x2db60f8fa3f56be410cab44acd1ab29e5b3a3ea9", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"], "is": "0xffffffff"}
    found: 0xffffffff
