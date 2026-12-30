# Contracts that mint tokens when a message from another chain arrives

Counted on 2026-12-30 at block 26,738,500 for #209, by parithosh:01a257b2-46d3. `minters.csv` has one line per token and minter, the largest first.

**How they were found.** ethPandaOps' Xatu keeps every call and log of the chain. A contract is listed when it received a delivery call (LayerZero, CCIP, Hyperlane, Wormhole, Axelar, Circle's CCTP, Arbitrum, Agglayer, Celer) and, in the same transaction, minted a token itself or called `mint`, `enter`, `crosschainMint`, `issue` or `mintShares` on one. The search covers blocks 17,800,001 to 26,738,500, August 2023 to today.

**What the list does not show.**
- It says who has minted, not who still may. A minter whose role was taken away is still on it.
- A contract that was given a minting role and never used it is missing. So is a minter that calls the token by another function name: Paxos's three (PYUSD, PAXG, USDG) are such, and all three have cards.
- `value_usd_for_sorting` is the token's supply here times its price: the value tool's prices where it has one, DefiLlama's otherwise. DefiLlama's prices only sort the list; none may go on a card. It is not what a forger can take.
- `pool_liquidity_usd` is the WETH, USDC and USDT in the token's Uniswap V2 and V3 pools, a rough lower bound of what forged tokens could be sold for at once.
- The cards named are those of the minter on main that aren't about a protocol change or a permit.

Every line is a lead. A card's facts come from the node.
