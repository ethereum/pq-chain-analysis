# The author proposes: not-affected

This address is not in use: it is the implementation that the live Ankr POL-pool proxy points to. The proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89, which Ankr's documentation names its POL pool, holds this address in its implementation slot at the block, and the pool code runs only behind that proxy. At its own address the contract holds no ETH and has never originated a transaction. The copies that carry this code already have their cards: the proxy's notice is filed as polygonpool-r8-cfd4b4bc-rotate-signer-before-migrating, and the copy 0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd has polygonpool-r8-8121a7c1-rotate-signer-before-migrating. Nothing is left to file on this address.

# The author's checks, as run

- [ok] implslot: the implementation slot of the proxy Ankr documents as its POL pool names this address at the block: this address is that pool's implementation
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x82af704a46d358b979f64b2e43823097312adf3d"}
    found: 0x00000000000000000000000082af704a46d358b979f64b2e43823097312adf3d
- [skip] docs: Ankr's own documentation, at a pinned commit, names the proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 its POL pool: the proxy is the live, documented pool
    {"ref": "https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx"}
    found: a written record, not re-run
- [ok] owncode: this address holds the 15,167-byte pool contract itself as implementation code, not a proxy or delegation
    {"code": "0x82af704a46d358b979f64b2e43823097312adf3d", "is": "contract", "bytes": 15167}
    found: contract, 15,167 bytes
- [ok] owneth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x82af704a46d358b979f64b2e43823097312adf3d"], "is": 0}
    found: 0
- [ok] ownnonce: the address's transaction count is the one a fresh contract creation starts with: it has never originated a transaction
    {"nonce": "0x82af704a46d358b979f64b2e43823097312adf3d", "is": 1}
    found: 1
