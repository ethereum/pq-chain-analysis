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

## The LayerZero ones, run on a fork

`Minters.t.sol` and `MintersLimited.t.sol` are the tests, `minters-run.txt` their output, on a fork of block 26,738,500. Run them with `RPC=<archive node> FOUNDRY_EVM_VERSION=cancun forge test -vv`. They cover the 43 LayerZero contracts of the list with no card, a supply worth $1 million or more, and an open route.

For each, the test takes the route that needs the fewest verifiers, puts test keys in the place of those verifiers' signers, and has them attest one message that mints to an account of its own. The test keys stand for keys a quantum attacker would recover. It asks for as many tokens as exist, and first tries the same with one verifier missing.

- **33 double the supply** with one message.
- **3 mint up to what they let in** and refuse one step more: FXRP 20,000,000 and USN 3,996,000 (limits on what may arrive), ZKP 73,680,575 (its maximum supply).
- **7 mint nothing.** The minting right was taken away from liquidUSD's `0x3f820576`, nOPAL's `0xa5f8e584` and nALPHA's `0xc9f6a492` and `0x9bb98100` (read from the vaults' authority, or refused in the run). G's `0x7b7fda78` is paused. BRON's `0x2211ce2b` and uniBTC's `0x17c3b688` mint only to accounts on a list, and the test account is not on it.

"signer keys forged" in the output counts only keys set up in that step. A test that has used a verifier before does not count it again, so add up the `quorum` lines instead.

Not run: other routes, a pause by the team, and a sale of the tokens.
