# The author proposes: not-affected

This address is a retired OndoVault implementation, not a vault in use. Proxy 0x4b12a72af6b5dcfe5f20976ba764ce2a4b7c6ade upgraded to it at block 25,446,881 and away from it, to 0x8327a452effc1244e97df09c3dee223fd345c0a7, at block 25,732,399; at block 26,438,999 the proxy runs 0x8327a452, and that proxy has its own card. Here the initializers are disabled (the Initializable slot holds the maximum version), and makerAuthority, gmTokenManager and balancer are zero. So _validateMakerSignature accepts no signature: OpenZeppelin's ECDSA.recover never returns zero. The address holds no ETH. The constructor's owner 0x84a3…a5ba could still call setMakerAuthority and setGMTokenManager on this address directly, but that would set up a new vault of its own, not reopen one in use. A retired copy is not affected.

# The author's checks, as run

- [ok] proxy-was: proxy 0x4b12a72a upgraded to this implementation at block 25,446,881
    {"logs": "0x4b12a72af6b5dcfe5f20976ba764ce2a4b7c6ade", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "topics": ["0x0000000000000000000000001db53439556664b9a3d1a46c69fc5cf995314960"], "from": 25446881, "to": 25446881, "count": 1}
    found: 1 logs in blocks 25,446,881 to 25,446,881, the last in block 25,446,881
- [ok] proxy-left: proxy 0x4b12a72a upgraded away from it, to 0x8327a452, at block 25,732,399
    {"logs": "0x4b12a72af6b5dcfe5f20976ba764ce2a4b7c6ade", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "topics": ["0x0000000000000000000000008327a452effc1244e97df09c3dee223fd345c0a7"], "from": 25732399, "to": 25732399, "count": 1}
    found: 1 logs in blocks 25,732,399 to 25,732,399, the last in block 25,732,399
- [ok] proxy-now: at the block the proxy runs 0x8327a452, not this address
    {"storage": "0x4b12a72af6b5dcfe5f20976ba764ce2a4b7c6ade", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008327a452effc1244e97df09c3dee223fd345c0a7"}
    found: 0x0000000000000000000000008327a452effc1244e97df09c3dee223fd345c0a7
- [ok] init-disabled: the initializers of this address are disabled
    {"storage": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] maker-zero: no signer is set at this address
    {"call": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "fn": "makerAuthority()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] gm-zero: no GM token manager is set at this address
    {"call": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "fn": "gmTokenManager()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] balancer-zero: no balancer is set at this address
    {"call": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "fn": "balancer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] match: the recovered address must equal the stored makerAuthority
    {"source": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "file": "src/OndoVault.sol", "lines": [399, 405], "has": "if (signer != authority) revert InvalidMakerSignature();"}
    found: src/OndoVault.sol lines 399-405: address authority = makerAuthority; if (mmQuote.maker != authority) revert InvalidMakerAuthority(); bytes32 structHash =
- [ok] recover-nonzero: ECDSA.recover flags a zero recovered address as an invalid signature
    {"source": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "has": "if (signer == address(0)) {", "line": 191}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 191-191: if (signer == address(0)) {
- [ok] eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1db53439556664b9a3d1a46c69fc5cf995314960"], "is": "0"}
    found: 0
- [ok] owner: the constructor's owner is still set here
    {"call": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "fn": "owner()(address)", "is": "0x84a39aca0875f9c96fd7e479f34f717bb8a1a5ba"}
    found: 0x84a39aca0875f9c96fd7e479f34f717bb8a1a5ba
- [ok] setter-maker: the owner can set a signer at this address
    {"source": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "file": "src/OndoVault.sol", "lines": [339, 344], "has": "function setMakerAuthority(address newMakerAuthority) external onlyOwner"}
    found: src/OndoVault.sol lines 339-344: function setMakerAuthority(address newMakerAuthority) external onlyOwner { if (newMakerAuthority == address(0)) revert Z
- [ok] setter-gm: the owner can set a GM token manager at this address
    {"source": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "file": "src/OndoVault.sol", "lines": [346, 351], "has": "function setGMTokenManager(address gmTokenManager_) external onlyOwner"}
    found: src/OndoVault.sol lines 346-351: function setGMTokenManager(address gmTokenManager_) external onlyOwner { if (gmTokenManager_ == address(0)) revert ZeroA
- [ok] recover-throw: an invalid signature reverts, so recover never returns the zero address
    {"source": "0x1db53439556664b9a3d1a46c69fc5cf995314960", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 277, "has": "revert ECDSAInvalidSignature();"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 277-277: revert ECDSAInvalidSignature();
