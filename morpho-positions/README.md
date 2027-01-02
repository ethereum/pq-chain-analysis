# Morpho positions of wallets

- `cand.py` finds every Morpho market a wallet was ever named in as the account acted for (`onBehalf`, Etherscan's `getLogs` with topic 3). It reads `cnt.json`, a list of `[card, folder, address, block, …]` (see `cnt.example.json`; fields 7 and 8 are status and `whose`), and writes `cand.json`. It needs `ETHERSCAN_API_KEY`, and prints `CAP` when a wallet has 1,000 rows or more, because Etherscan then leaves some out.
- `pos.py` reads each wallet's position in those markets at its card's block: what it supplied with interest, its collateral and its loan, priced by DefiLlama at the block, net of the loan. It writes `pos.tsv`, and `NOPRICE` where a price is missing.
- `maxw.py` shows how much collateral one Safe can take out while its loan is open.

The events only name candidates. Shares in vaults built on Morpho are not positions of the wallet and are not read here.

`morpho.py` and `morphoadd.py` (parithosh:01a25a43-beea) do the same for a group of Safes and write it onto the cards: what each position holds, the market's totals, and a call made as the Safe that pays a stranger what the market has free. They use helper files of that session and don't run alone.

## Owner-keys cards, counted on 2 January 2027

All 1,223 owner-keys cards of pattern PQ-12 with `basis: held` that were on `main` at about 00:40 UTC, each at its own block (`owner-keys-cards.tsv`; columns: card, folder, address, block, market, lent token, lent, borrowed, collateral token, collateral, two prices, net dollars, missing price, status, `whose`). 46 wallets were ever named in a market as the account acted for; 14 had a position open. Positions with more loan than collateral count as zero: `safe-14bcd9da` owes 39.4 million USDC in a market where it has no collateral left.
