# Contracts that may mint a token worth $1M or more

`minters.tsv` lists 384 pairs of token and contract where the contract could mint the token at block 26,740,000, and a stranger could not. The value came from DefiLlama's prices, which no card may cite.

**How it was made.** Etherscan's log search gave every event that grants a minter right: `RoleGranted` for eleven minter roles, and fifteen events such as `MinterAdded`, `BridgeLimitsSet` and `MintAccessGranted`, from all tokens. For each pair, code placed at the minter's address called the token's mint function (`mint`, `crosschainMint`, `bridgeMint`, or `mint` with data).

**What it misses.** Tokens that DefiLlama doesn't price, tokens that name their minter in code or with another event, and tokens that are their own bridge. The code of each contract was searched for the receiving functions of LayerZero, CCIP, Hyperlane, Wormhole, Axelar and others; a receiver of an unknown kind shows as "no message from another chain found".

## Bridges with an open route (`open-routes.tsv`)

573 contracts that opened a route from another chain, are on no list or card, and carry a token worth $1M or more. They come from the events `PeerSet` (LayerZero v2), `SetTrustedRemote` and `SetTrustedRemoteAddress` (LayerZero v1), and for Hyperlane, whose older routers log no enrolment, `IsmSet`, `HookSet`, `GasSet` and `SentTransferRemote`.

**The test.** At block 26,740,000 a small forged transfer was delivered from the endpoint or the Mailbox over up to four of the contract's lanes, and the token's supply and the receiver's balance were compared before and after. AID, TEL and HYPER, which do mint, served as controls. This run starts after the signature check; the filed cards run the check too.

**What it misses.** Contracts with a message format of their own, lanes after the fourth, limits below the small amount tried, and tokens DefiLlama doesn't price. "Supply grew" for USDS is interest that Sky books when its vault is touched, not a mint. PRISMA's supply grew only because the run skipped the verifier: no verifier serves its one lane.
