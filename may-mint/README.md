# Contracts that may mint a token worth $1M or more

`minters.tsv` lists 384 pairs of token and contract where the contract could mint the token at block 26,740,000, and a stranger could not. The value came from DefiLlama's prices, which no card may cite.

**How it was made.** Etherscan's log search gave every event that grants a minter right: `RoleGranted` for eleven minter roles, and fifteen events such as `MinterAdded`, `BridgeLimitsSet` and `MintAccessGranted`, from all tokens. For each pair, code placed at the minter's address called the token's mint function (`mint`, `crosschainMint`, `bridgeMint`, or `mint` with data).

**What it misses.** Tokens that DefiLlama doesn't price, tokens that name their minter in code or with another event, and tokens that are their own bridge. The code of each contract was searched for the receiving functions of LayerZero, CCIP, Hyperlane, Wormhole, Axelar and others; a receiver of an unknown kind shows as "no message from another chain found".
