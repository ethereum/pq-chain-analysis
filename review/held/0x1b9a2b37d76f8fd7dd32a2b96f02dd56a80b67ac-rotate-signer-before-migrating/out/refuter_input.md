# The author proposes: not-affected

This ArtToken is implementation code that is not used on its own: its token name is empty and it holds no ETH. Its signed mint needs recovered signers holding the GALLERY and AUTHORIZER roles. Its proxy 0x3bbb583be78ccc2897eae00d4ebce952e8b442cb, which has its own card, runs implementation 0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966 at the block.

# The author's checks, as run

- [ok] name-empty: the token name is empty at this address
    {"call": "0x1b9a2b37d76f8fd7dd32a2b96f02dd56a80b67ac", "fn": "name()(string)", "is": ""}
    found: 
- [ok] mint-gallery: mint requires the recovered gallery signer to hold the GALLERY role
    {"source": "0x1b9a2b37d76f8fd7dd32a2b96f02dd56a80b67ac", "file": "contracts/ArtToken.sol", "line": 97, "has": "require(hasRole(GALLERY, ECDSAUpgradeable.recover("}
    found: contracts/ArtToken.sol lines 97-97: require(hasRole(GALLERY, ECDSAUpgradeable.recover(
- [ok] mint-platform: mint requires the recovered platform signer to hold the AUTHORIZER role
    {"source": "0x1b9a2b37d76f8fd7dd32a2b96f02dd56a80b67ac", "file": "contracts/ArtToken.sol", "line": 102, "has": "require(hasRole(AUTHORIZER,"}
    found: contracts/ArtToken.sol lines 102-102: require(hasRole(AUTHORIZER,
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1b9a2b37d76f8fd7dd32a2b96f02dd56a80b67ac"], "is": 0}
    found: 0
- [ok] proxy-now: the proxy's implementation slot at the block
    {"storage": "0x3bbb583be78ccc2897eae00d4ebce952e8b442cb", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000ef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966"}
    found: 0x000000000000000000000000ef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966
